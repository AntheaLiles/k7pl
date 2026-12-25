# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CECILL-2.1

"""Dry runs of bump-lean workflow shell steps.

Tests use stub commands and throw-away repositories, without network or token. They cover version
selection, legacy Paperproof metadata, the three-workspace build/check sequence, the untrusted
multi-manifest artifact contract, and the exact eight-file pull-request diff.
"""

from __future__ import annotations

import unittest

from step_script_testing import StepScriptCase

PAPERPROOF = {"PAPERPROOF_WORKSPACE": "tools/paperproof-export"}
BLUEPRINT_REV = "17844f7c0cc57c454a495a83af6988fe0c30c421"


class FindVersionTests(StepScriptCase):
    def setUp(self):
        super().setUp()
        (self.work / "lean-toolchain").write_text("leanprover/lean4:v4.34.0\n")
        workspace = self.work / "tools" / "paperproof-export"
        workspace.mkdir(parents=True)
        (workspace / "lean-toolchain").write_text("leanprover/lean4:v4.29.0\n")
        latest = self.work / "scripts" / "latest-lean-version.sh"
        latest.parent.mkdir()
        latest.write_text('#!/usr/bin/env bash\necho "$LATEST_OUT"\nexit "${LATEST_RC:-0}"\n')
        latest.chmod(0o755)

    def find(self, latest: str, status: str = "0"):
        self.output.write_text("")
        return self.run_script("bump_lean_find_version.sh", LATEST_OUT=latest, LATEST_RC=status, **PAPERPROOF)

    def outputs(self) -> dict[str, str]:
        return dict(line.split("=", 1) for line in self.output.read_text().splitlines())

    def test_only_a_strictly_newer_release_is_a_bump(self):
        for latest, newer in (("v4.35.0", "true"), ("v4.34.0", "false"), ("v4.9.0", "false"), ("v4.100.0", "true")):
            with self.subTest(latest=latest):
                result = self.find(latest)
                self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
                self.assertEqual(self.outputs(), {"current": "v4.34.0", "latest": latest, "newer": newer})

    def test_the_summary_states_both_toolchains(self):
        self.find("v4.35.0")
        summary = self.summary.read_text()
        self.assertIn("latest common release", summary)
        self.assertIn("v4.34.0", summary)
        self.assertIn("v4.35.0", summary)
        self.assertIn("tools/paperproof-export", summary)
        self.assertIn("not bumped", summary)
        self.assertIn("leanprover/lean4:v4.29.0", summary)

    def test_a_failed_lookup_fails_before_any_output(self):
        self.assertNotEqual(self.find("", status="1").returncode, 0)
        self.assertEqual(self.output.read_text(), "")


class BuildAndTestTests(StepScriptCase):
    def build(self, fail_at: str):
        (self.work / "proofs").mkdir(exist_ok=True)
        (self.work / "spec" / "formal-chain").mkdir(parents=True, exist_ok=True)
        self.stub("lake", f'[ "$*" != "{fail_at}" ] || exit 1')
        return self.run_script("bump_lean_build_and_test.sh")

    def test_a_missing_mathlib_cache_is_only_a_warning(self):
        result = self.build("exe cache get")
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertIn("::warning::Root Mathlib cache unavailable", result.stdout)
        self.assertIn("::warning::Proofs Mathlib cache unavailable", result.stdout)
        self.assertIn("::warning::Formal-chain Mathlib cache unavailable", result.stdout)
        self.assertEqual(
            [row[1:] for row in self.calls("lake")],
            [
                ["exe", "cache", "get"], ["build"], ["test"], ["check"],
                ["exe", "cache", "get"], ["build", "K7PLProofs"], ["check"],
                ["exe", "cache", "get"], ["build"], ["check"],
            ],
        )

    def test_a_failed_root_build_stops_before_tests_and_secondary_workspaces(self):
        result = self.build("build")
        self.assertNotEqual(result.returncode, 0)
        self.assertEqual([row[1:] for row in self.calls("lake")], [["exe", "cache", "get"], ["build"]])

    def test_a_failed_secondary_build_stops_before_its_kernel_check(self):
        result = self.build("build K7PLProofs")
        self.assertNotEqual(result.returncode, 0)
        self.assertEqual(
            [row[1:] for row in self.calls("lake")],
            [
                ["exe", "cache", "get"], ["build"], ["test"], ["check"],
                ["exe", "cache", "get"], ["build", "K7PLProofs"],
            ],
        )


class OpenPullRequestTests(StepScriptCase):
    def test_versions_must_be_plain_releases(self):
        ok = self.run_script("bump_lean_validate_versions.sh", LATEST="v4.35.0", CURRENT="v4.34.0")
        self.assertEqual(ok.returncode, 0, ok.stdout + ok.stderr)
        for latest, current in (("v4.35.0-rc1", "v4.34.0"), ("v4.35.0", "4.34.0"), ("v4.35.0\nx", "v4.34.0"),
                                ("v4.35.0bad", "v4.34.0")):
            with self.subTest(latest=latest, current=current):
                result = self.run_script("bump_lean_validate_versions.sh", LATEST=latest, CURRENT=current)
                self.assertEqual(result.returncode, 1)
                self.assertIn("::error::version invalide", result.stdout)

    def test_the_paperproof_toolchain_must_be_a_plain_name(self):
        toolchain = self.work / "tools" / "paperproof-export" / "lean-toolchain"
        toolchain.parent.mkdir(parents=True)
        toolchain.write_text("leanprover/lean4:v4.29.0\n")
        result = self.run_script("bump_lean_paperproof_toolchain.sh", **PAPERPROOF)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertEqual(self.output.read_text(), "toolchain=leanprover/lean4:v4.29.0\n")
        for text in ("leanprover/lean4:v4.29.0-rc1\n", "leanprover/lean4:v4.29.0 bad\n"):
            with self.subTest(text=text):
                self.output.write_text("")
                toolchain.write_text(text)
                result = self.run_script("bump_lean_paperproof_toolchain.sh", **PAPERPROOF)
                self.assertEqual(result.returncode, 1)
                self.assertEqual(self.output.read_text(), "")

    def untrusted(self):
        directory = self.runner_temp / "untrusted"
        (directory / "root").mkdir(parents=True)
        (directory / "proofs").mkdir()
        (directory / "formal-chain").mkdir()
        (directory / "blueprint-rev").write_text(BLUEPRINT_REV + "\n")
        for relative in (
            "root/lake-manifest.json",
            "proofs/lake-manifest.json",
            "formal-chain/lake-manifest.json",
        ):
            (directory / relative).write_text('{"new": 1}\n')

        (self.work / "lake-manifest.json").write_text('{"old": 1}\n')
        (self.work / "proofs").mkdir()
        (self.work / "proofs" / "lake-manifest.json").write_text('{"old": 1}\n')
        (self.work / "spec" / "formal-chain").mkdir(parents=True)
        (self.work / "spec" / "formal-chain" / "lake-manifest.json").write_text('{"old": 1}\n')
        (self.work / "spec" / "formal-chain" / "lakefile.lean").write_text(
            'require VersoBlueprint from git "https://github.com/leanprover/verso-blueprint"@"'
            + BLUEPRINT_REV + '"\n'
        )
        return directory

    def validate(self, status: int = 0):
        self.stub("python3", f"exit {status}")
        return self.run_script("bump_lean_validate_manifest.sh")

    def test_all_manifests_are_checked_before_they_are_installed(self):
        directory = self.untrusted()
        result = self.validate()
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        calls = [row[1:] for row in self.calls("python3")]
        self.assertEqual(
            calls,
            [
                [
                    "scripts/ci/check_manifest.py", "--manifest", str(directory / "root" / "lake-manifest.json"),
                    "--check-tags", "--check-upstream",
                ],
                [
                    "scripts/ci/check_lean_workspaces.py",
                    "--root-manifest", str(directory / "root" / "lake-manifest.json"),
                    "--proofs-manifest", str(directory / "proofs" / "lake-manifest.json"),
                    "--formal-chain-manifest", str(directory / "formal-chain" / "lake-manifest.json"),
                ],
            ],
        )
        self.assertEqual((self.work / "lake-manifest.json").read_text(), '{"new": 1}\n')
        self.assertEqual((self.work / "proofs" / "lake-manifest.json").read_text(), '{"new": 1}\n')
        self.assertEqual((self.work / "spec/formal-chain/lake-manifest.json").read_text(), '{"new": 1}\n')

    def test_a_manifest_rejected_by_the_check_is_not_put_in_place(self):
        self.untrusted()
        self.assertNotEqual(self.validate(status=1).returncode, 0)
        self.assertEqual((self.work / "lake-manifest.json").read_text(), '{"old": 1}\n')
        self.assertEqual((self.work / "proofs" / "lake-manifest.json").read_text(), '{"old": 1}\n')
        self.assertEqual((self.work / "spec/formal-chain/lake-manifest.json").read_text(), '{"old": 1}\n')

    def test_an_unexpected_artifact_is_refused_before_the_check(self):
        layouts = {
            "extra file": lambda d: (d / "unexpected.txt").write_text(""),
            "symlink": lambda d: (d / "root" / "lake-manifest.json").unlink() or
                (d / "root" / "lake-manifest.json").symlink_to(self.work / "lake-manifest.json"),
            "directory": lambda d: (d / "root" / "lake-manifest.json").unlink() or
                (d / "root" / "lake-manifest.json").mkdir(),
            "other name": lambda d: (d / "root" / "lake-manifest.json").rename(d / "root" / "manifest.json"),
            "empty": lambda d: [path.unlink() for path in d.rglob("*") if path.is_file()],
        }
        for name, layout in layouts.items():
            with self.subTest(layout=name):
                self.setUp()
                directory = self.untrusted()
                layout(directory)
                result = self.validate()
                self.assertEqual(result.returncode, 1)
                self.assertIn("::error::", result.stdout)
                self.assertEqual(self.calls("python3"), [])
                self.assertEqual((self.work / "lake-manifest.json").read_text(), '{"old": 1}\n')

    def bumped_repository(self):
        files = (
            "lake-manifest.json",
            "lakefile.lean",
            "lean-toolchain",
            "proofs/lake-manifest.json",
            "proofs/lean-toolchain",
            "spec/formal-chain/lake-manifest.json",
            "spec/formal-chain/lakefile.lean",
            "spec/formal-chain/lean-toolchain",
        )
        for name in (*files, "README.md"):
            target = self.work / name
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_text("old\n")
        self.git("init", "-q", "-b", "main")
        self.git("add", "-A")
        self.git("commit", "-q", "-m", "c")
        for name in files:
            (self.work / name).write_text("new\n")

    def test_exactly_the_eight_bumped_files_may_differ(self):
        self.bumped_repository()
        result = self.run_script("bump_lean_check_diff.sh")
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)

    def test_any_other_difference_is_refused(self):
        changes = {
            "modified": lambda: (self.work / "README.md").write_text("new\n"),
            "staged": lambda: ((self.work / "extra.txt").write_text("x"), self.git("add", "extra.txt")),
            "untracked": lambda: (self.work / "new.txt").write_text("x"),
            "unchanged": lambda: self.git("checkout", "--", "lakefile.lean"),
        }
        for name, change in changes.items():
            with self.subTest(change=name):
                self.setUp()
                self.bumped_repository()
                change()
                result = self.run_script("bump_lean_check_diff.sh")
                self.assertEqual(result.returncode, 1)
                self.assertIn("::error::unexpected files in the Lean bump working tree", result.stdout)


if __name__ == "__main__":
    unittest.main()
