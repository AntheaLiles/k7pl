#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CECILL-2.1

"""Validate the three maintained Lean workspaces and their Lake lockfile graph.

The root manifest is checked in more depth by check_manifest.py. This checker
adds the cross-workspace invariants that a root-only manifest check cannot see:
all three toolchains agree, proofs/ inherits exactly the root Git graph, and
spec/formal-chain/ inherits the union of the root graph and the immutable
VersoBlueprint dependency graph at the commit pinned in its lakefile.
"""

from __future__ import annotations

import argparse
import json
import re
import sys
import urllib.error
import urllib.request
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parents[2]
BLUEPRINT_URL = "https://github.com/leanprover/verso-blueprint"
RAW_BLUEPRINT = "https://raw.githubusercontent.com/leanprover/verso-blueprint"
SHA_RE = re.compile(r"[0-9a-f]{40}\Z")
NAME_RE = re.compile(r"[^\s/\\]+\Z")
INPUT_REV_RE = re.compile(r"[A-Za-z0-9][A-Za-z0-9._/-]*\Z")
PATH_RE = re.compile(r"[A-Za-z0-9._/-]*\Z")
TOOLCHAIN_RE = re.compile(r"leanprover/lean4:v[0-9]+\.[0-9]+\.[0-9]+\Z")
REPO_RE = re.compile(r"https://github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+\Z")
BLUEPRINT_REQUIRE_RE = re.compile(
    r'require\s+VersoBlueprint\s+from\s+git\s+"'
    + re.escape(BLUEPRINT_URL)
    + r'"@"([0-9a-f]{40})"'
)

TOP_KEYS = {"version", "packagesDir", "packages", "name", "lakeDir", "fixedToolchain"}
GIT_KEYS = {
    "url", "type", "subDir", "scope", "rev", "name", "manifestFile",
    "inputRev", "inherited", "configFile",
}
PATH_KEYS = {"type", "scope", "name", "manifestFile", "inherited", "dir", "configFile"}


class CheckError(Exception):
    pass


def reject_duplicate_keys(pairs: list[tuple[str, Any]]) -> dict[str, Any]:
    result: dict[str, Any] = {}
    for key, value in pairs:
        if key in result:
            raise CheckError(f"duplicate JSON key: {key!r}")
        result[key] = value
    return result


def read_json(path: Path) -> dict[str, Any]:
    if path.is_symlink() or not path.is_file():
        raise CheckError(f"{path}: not a regular file")
    if path.stat().st_size > 1 << 20:
        raise CheckError(f"{path}: exceeds 1 MiB")
    try:
        value = json.loads(path.read_text(encoding="utf-8"), object_pairs_hook=reject_duplicate_keys)
    except (UnicodeDecodeError, json.JSONDecodeError, RecursionError) as error:
        raise CheckError(f"{path}: invalid JSON: {error}") from error
    if not isinstance(value, dict):
        raise CheckError(f"{path}: expected a JSON object")
    return value


def validate_manifest_shape(manifest: dict[str, Any], label: str, expected_name: str) -> dict[str, dict[str, Any]]:
    unknown = set(manifest) - TOP_KEYS
    if unknown:
        raise CheckError(f"{label}: unknown top-level keys: {sorted(unknown)}")
    if manifest.get("name") != expected_name:
        raise CheckError(f"{label}: package name {manifest.get('name')!r} != {expected_name!r}")
    if manifest.get("packagesDir") != ".lake/packages" or manifest.get("lakeDir") != ".lake":
        raise CheckError(f"{label}: unexpected Lake directories")
    packages = manifest.get("packages")
    if not isinstance(packages, list) or not packages:
        raise CheckError(f"{label}: packages must be a non-empty array")

    by_name: dict[str, dict[str, Any]] = {}
    for index, package in enumerate(packages):
        if not isinstance(package, dict):
            raise CheckError(f"{label}: packages[{index}] is not an object")
        name = package.get("name")
        if not isinstance(name, str) or not NAME_RE.fullmatch(name) or name in by_name:
            raise CheckError(f"{label}: invalid or duplicate package name {name!r}")
        kind = package.get("type")
        if kind == "git":
            if set(package) - GIT_KEYS:
                raise CheckError(f"{label}/{name}: unknown Git package keys")
            if not isinstance(package.get("url"), str) or not REPO_RE.fullmatch(package["url"]):
                raise CheckError(f"{label}/{name}: invalid GitHub URL")
            if not isinstance(package.get("rev"), str) or not SHA_RE.fullmatch(package["rev"]):
                raise CheckError(f"{label}/{name}: rev is not a full lowercase commit SHA")
            input_rev = package.get("inputRev")
            if (
                not isinstance(input_rev, str)
                or not INPUT_REV_RE.fullmatch(input_rev)
                or input_rev.startswith("refs/")
                or ".." in input_rev
            ):
                raise CheckError(f"{label}/{name}: invalid inputRev")
            scope = package.get("scope")
            if not isinstance(scope, str) or not PATH_RE.fullmatch(scope) or ".." in scope:
                raise CheckError(f"{label}/{name}: invalid scope")
            sub_dir = package.get("subDir")
            if sub_dir is not None and (
                not isinstance(sub_dir, str)
                or not PATH_RE.fullmatch(sub_dir)
                or sub_dir.startswith("/")
                or ".." in sub_dir
            ):
                raise CheckError(f"{label}/{name}: invalid subDir")
            if package.get("configFile") not in {"lakefile.lean", "lakefile.toml"}:
                raise CheckError(f"{label}/{name}: invalid configFile")
            if package.get("manifestFile") != "lake-manifest.json":
                raise CheckError(f"{label}/{name}: invalid manifestFile")
            if not isinstance(package.get("inherited"), bool):
                raise CheckError(f"{label}/{name}: inherited must be boolean")
        elif kind == "path":
            if set(package) - PATH_KEYS:
                raise CheckError(f"{label}/{name}: unknown path package keys")
            if not isinstance(package.get("dir"), str) or not package["dir"]:
                raise CheckError(f"{label}/{name}: path dependency has no directory")
            if package.get("configFile") not in {"lakefile.lean", "lakefile.toml"}:
                raise CheckError(f"{label}/{name}: invalid configFile")
            if package.get("manifestFile") != "lake-manifest.json":
                raise CheckError(f"{label}/{name}: invalid manifestFile")
            if not isinstance(package.get("inherited"), bool):
                raise CheckError(f"{label}/{name}: inherited must be boolean")
        else:
            raise CheckError(f"{label}/{name}: unsupported dependency type {kind!r}")
        by_name[name] = package
    return by_name


def git_graph(packages: dict[str, dict[str, Any]], label: str) -> dict[str, tuple[str, str]]:
    return {
        name: (package["url"], package["rev"])
        for name, package in packages.items()
        if package["type"] == "git"
    }


def check_path_graph(
    packages: dict[str, dict[str, Any]], expected: dict[str, tuple[str, bool]], label: str
) -> None:
    actual = {
        name: (package.get("dir"), package.get("inherited"))
        for name, package in packages.items()
        if package["type"] == "path"
    }
    if actual != expected:
        raise CheckError(f"{label}: path dependencies differ: {actual!r} != {expected!r}")


def fetch_blueprint_manifest(revision: str) -> dict[str, Any]:
    url = f"{RAW_BLUEPRINT}/{revision}/lake-manifest.json"
    request = urllib.request.Request(url, headers={"User-Agent": "k7pl-lean-workspace-check"})
    try:
        with urllib.request.urlopen(request, timeout=30) as response:
            data = response.read((1 << 20) + 1)
    except (OSError, urllib.error.URLError) as error:
        raise CheckError(f"cannot fetch pinned VersoBlueprint manifest: {error}") from error
    if len(data) > 1 << 20:
        raise CheckError("pinned VersoBlueprint manifest exceeds 1 MiB")
    try:
        manifest = json.loads(data.decode("utf-8"), object_pairs_hook=reject_duplicate_keys)
    except (UnicodeDecodeError, json.JSONDecodeError, RecursionError) as error:
        raise CheckError(f"pinned VersoBlueprint manifest is invalid: {error}") from error
    if not isinstance(manifest, dict):
        raise CheckError("pinned VersoBlueprint manifest is not an object")
    return manifest


def run(root: Path, root_manifest_path: Path, proofs_manifest_path: Path, formal_manifest_path: Path) -> None:
    toolchains = {
        relative: (root / relative).read_text(encoding="utf-8").strip()
        for relative in ("lean-toolchain", "proofs/lean-toolchain", "spec/formal-chain/lean-toolchain")
    }
    if any(not TOOLCHAIN_RE.fullmatch(value) for value in toolchains.values()):
        raise CheckError(f"unrecognised Lean toolchain declaration(s): {toolchains!r}")
    if len(set(toolchains.values())) != 1:
        raise CheckError(f"maintained workspace toolchains diverge: {toolchains!r}")

    root_manifest = read_json(root_manifest_path)
    root_packages = validate_manifest_shape(root_manifest, "root", "k7pl")
    root_git = git_graph(root_packages, "root")

    proofs_manifest = read_json(proofs_manifest_path)
    proofs_packages = validate_manifest_shape(proofs_manifest, "proofs", "K7PLProofs")
    check_path_graph(proofs_packages, {"k7pl": ("..", False)}, "proofs")
    proofs_git = git_graph(proofs_packages, "proofs")
    if proofs_git != root_git:
        raise CheckError("proofs Lake Git graph does not exactly match the root workspace")
    if any(package.get("inherited") is False for package in proofs_packages.values() if package["type"] == "git"):
        raise CheckError("proofs must inherit all Git dependencies from the root workspace")

    formal_manifest = read_json(formal_manifest_path)
    formal_packages = validate_manifest_shape(formal_manifest, "spec/formal-chain", "BlueprintK7PL")
    check_path_graph(
        formal_packages,
        {"K7PLProofs": ("../../proofs", False), "k7pl": ("../../proofs/..", True)},
        "spec/formal-chain",
    )
    blueprint_require = BLUEPRINT_REQUIRE_RE.search(
        (root / "spec/formal-chain/lakefile.lean").read_text(encoding="utf-8")
    )
    if blueprint_require is None:
        raise CheckError("formal-chain lakefile must pin VersoBlueprint to an immutable commit")
    blueprint_revision = blueprint_require.group(1)
    blueprint_package = formal_packages.get("VersoBlueprint")
    if blueprint_package is None or blueprint_package.get("type") != "git":
        raise CheckError("formal-chain manifest has no Git VersoBlueprint dependency")
    if (
        blueprint_package.get("url") != BLUEPRINT_URL
        or blueprint_package.get("rev") != blueprint_revision
        or blueprint_package.get("inputRev") != blueprint_revision
        or blueprint_package.get("inherited") is not False
    ):
        raise CheckError("formal-chain VersoBlueprint manifest entry does not match the pinned lakefile commit")

    direct_formal_git = {
        name for name, package in formal_packages.items()
        if package["type"] == "git" and package.get("inherited") is False
    }
    if direct_formal_git != {"VersoBlueprint"}:
        raise CheckError(f"formal-chain direct Git dependencies differ from the pinned Blueprint: {sorted(direct_formal_git)}")

    blueprint_manifest = fetch_blueprint_manifest(blueprint_revision)
    blueprint_packages = validate_manifest_shape(blueprint_manifest, "VersoBlueprint upstream", "VersoBlueprint")
    expected_formal_git = dict(root_git)
    for name, pair in git_graph(blueprint_packages, "VersoBlueprint").items():
        if name in expected_formal_git and expected_formal_git[name] != pair:
            raise CheckError(f"root and VersoBlueprint disagree on dependency {name!r}")
        expected_formal_git[name] = pair
    expected_formal_git["VersoBlueprint"] = (BLUEPRINT_URL, blueprint_revision)
    formal_git = git_graph(formal_packages, "spec/formal-chain")
    if formal_git != expected_formal_git:
        missing = sorted(set(expected_formal_git) - set(formal_git))
        extra = sorted(set(formal_git) - set(expected_formal_git))
        changed = sorted(
            name for name in set(formal_git) & set(expected_formal_git)
            if formal_git[name] != expected_formal_git[name]
        )
        raise CheckError(
            "formal-chain Lake Git graph differs from root + pinned VersoBlueprint "
            f"(missing={missing}, extra={extra}, changed={changed})"
        )

    print("Lean workspace manifests and toolchains are consistent:")
    for name, value in toolchains.items():
        print(f"- {name}: {value}")
    print(f"- root Git dependencies: {len(root_git)}")
    print(f"- proofs Git dependencies: {len(proofs_git)}")
    print(f"- formal-chain Git dependencies: {len(formal_git)}")
    print(f"- VersoBlueprint commit: {blueprint_revision}")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    parser.add_argument("--root", type=Path, default=ROOT)
    parser.add_argument("--root-manifest", type=Path)
    parser.add_argument("--proofs-manifest", type=Path)
    parser.add_argument("--formal-chain-manifest", type=Path)
    args = parser.parse_args()
    root = args.root.resolve()
    try:
        run(
            root,
            (args.root_manifest or root / "lake-manifest.json").resolve(),
            (args.proofs_manifest or root / "proofs/lake-manifest.json").resolve(),
            (args.formal_chain_manifest or root / "spec/formal-chain/lake-manifest.json").resolve(),
        )
    except (OSError, CheckError) as error:
        print(f"error: {error}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
