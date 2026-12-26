# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CECILL-2.1

import unittest

from check_lean_workspaces import (
    CheckError,
    check_path_graph,
    reject_duplicate_keys,
    validate_manifest_shape,
)


class LeanWorkspaceManifestTests(unittest.TestCase):
    def test_duplicate_json_keys_are_rejected(self) -> None:
        with self.assertRaises(CheckError):
            reject_duplicate_keys([("name", "first"), ("name", "second")])

    def test_exact_local_path_dependency_is_accepted(self) -> None:
        manifest = {
            "name": "K7PLProofs",
            "packagesDir": ".lake/packages",
            "lakeDir": ".lake",
            "packages": [
                {
                    "type": "path",
                    "scope": "",
                    "name": "k7pl",
                    "manifestFile": "lake-manifest.json",
                    "inherited": False,
                    "dir": "..",
                    "configFile": "lakefile.lean",
                }
            ],
        }
        packages = validate_manifest_shape(manifest, "proofs", "K7PLProofs")
        check_path_graph(packages, {"k7pl": ("..", False)}, "proofs")

    def test_unexpected_path_dependency_is_rejected_by_graph_check(self) -> None:
        manifest = {
            "name": "K7PLProofs",
            "packagesDir": ".lake/packages",
            "lakeDir": ".lake",
            "packages": [
                {
                    "type": "path",
                    "scope": "",
                    "name": "k7pl",
                    "manifestFile": "lake-manifest.json",
                    "inherited": False,
                    "dir": "../outside",
                    "configFile": "lakefile.lean",
                }
            ],
        }
        packages = validate_manifest_shape(manifest, "proofs", "K7PLProofs")
        with self.assertRaises(CheckError):
            check_path_graph(packages, {"k7pl": ("..", False)}, "proofs")

    def test_git_dependency_requires_full_sha_and_github_url(self) -> None:
        manifest = {
            "name": "K7PLProofs",
            "packagesDir": ".lake/packages",
            "lakeDir": ".lake",
            "packages": [
                {
                    "type": "git",
                    "scope": "",
                    "name": "mathlib",
                    "manifestFile": "lake-manifest.json",
                    "inherited": True,
                    "url": "https://example.com/mathlib",
                    "rev": "not-a-commit",
                    "inputRev": "main",
                    "configFile": "lakefile.lean",
                }
            ],
        }
        with self.assertRaises(CheckError):
            validate_manifest_shape(manifest, "proofs", "K7PLProofs")


if __name__ == "__main__":
    unittest.main()
