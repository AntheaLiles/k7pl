# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CECILL-2.1

"""Fail-closed differential check for the TLA-03 TLC and Veil evidence bundles."""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import subprocess
from pathlib import Path
from typing import Any


def fail(message: str) -> None:
    raise SystemExit(f"evidence comparison failed: {message}")


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def read_json(path: Path) -> dict[str, Any]:
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as error:
        fail(f"cannot read {path}: {error}")


def required_file(directory: Path, name: str) -> Path:
    path = directory / name
    if not path.is_file():
        fail(f"missing evidence file: {path}")
    return path


def require_contains(text: str, fragment: str, label: str) -> None:
    if fragment not in text:
        fail(f"{label} does not contain expected marker {fragment!r}")


def parse_state_counts(log: str, label: str) -> dict[str, int | None]:
    match = re.search(
        r"([0-9,]+) states generated, ([0-9,]+) distinct states found",
        log,
    )
    if match is None:
        fail(f"{label}: TLC state counts are absent from the log")
    return {
        "generated": int(match.group(1).replace(",", "")),
        "distinct": int(match.group(2).replace(",", "")),
    }


def parse_tlc_liveness_completion(log: str, label: str) -> int:
    """Require TLC to start and finish checking at least one temporal branch."""
    match = re.search(
        r"Checking\\s+([0-9,]+)\\s+branches of temporal properties",
        log,
    )
    if match is None:
        fail(f"{label}: TLC temporal-property checking marker is absent")
    branches = int(match.group(1).replace(",", ""))
    if branches < 1:
        fail(f"{label}: TLC reported no temporal-property branches")
    start = match.start()
    finish = log.find("Finished checking temporal properties", match.end())
    if finish < 0:
        fail(f"{label}: TLC did not finish temporal-property checking")
    if finish < start:
        fail(f"{label}: temporal-property completion precedes its start marker")
    return branches


def parse_tlc_positive(path: Path) -> dict[str, Any]:
    log = path.read_text(encoding="utf-8", errors="replace")
    require_contains(
        log,
        "Model checking completed. No error has been found.",
        path.name,
    )
    return {
        "verdict": "pass",
        "liveness_branches": parse_tlc_liveness_completion(log, path.name),
        **parse_state_counts(log, path.name),
        "log_sha256": sha256(path),
    }


def parse_tlc_negative(path: Path, invariant: str) -> dict[str, Any]:
    log = path.read_text(encoding="utf-8", errors="replace")
    require_contains(log, f"Error: Invariant {invariant} is violated.", path.name)
    require_contains(log, "Error: The behavior up to this point is:", path.name)
    trace_states = len(re.findall(r"^State [0-9]+:", log, flags=re.MULTILINE))
    if trace_states < 2:
        fail(f"{path.name}: expected a counterexample trace with at least two states")
    return {
        "verdict": "expected_violation",
        "violated_invariant": invariant,
        "trace_states": trace_states,
        **parse_state_counts(log, path.name),
        "log_sha256": sha256(path),
    }


def require_config_constant(config: str, name: str, value: str, label: str) -> None:
    pattern = rf"^\s*{re.escape(name)}\s*=\s*{re.escape(value)}\s*$"
    if re.search(pattern, config, flags=re.MULTILINE) is None:
        fail(f"{label}: expected {name} = {value}")


def load_veil_profiles(metadata: dict[str, Any]) -> tuple[dict[str, Any], dict[str, Any]]:
    """Return both named profiles or fail before any profile fields are accessed."""
    profiles = {profile["id"]: profile for profile in metadata["profiles"]}
    positive = profiles.get("TLA03-FairScheduler")
    negative = profiles.get("TLA03-StarvationControl")
    if positive is None or negative is None:
        fail("Veil metadata does not contain both TLA-03 profiles")
    return positive, negative


def compare(tlc_dir: Path, veil_dir: Path) -> dict[str, Any]:
    required_file(tlc_dir, "SHA256SUMS")
    subprocess.run(
        ["sha256sum", "-c", "SHA256SUMS"],
        cwd=tlc_dir,
        check=True,
        capture_output=True,
        text=True,
    )
    profile_manifest_path = required_file(tlc_dir, "TLC-PROFILES.json")
    profile_manifest = read_json(profile_manifest_path)
    tlc_profiles = {profile["label"]: profile for profile in profile_manifest["profiles"]}

    positive_profile = tlc_profiles.get("tla03-fair-scheduler")
    negative_profile = tlc_profiles.get("tla03-starvation-control")
    if positive_profile is None or negative_profile is None:
        fail("TLC profile manifest does not contain both TLA-03 profiles")
    if positive_profile.get("kind") != "positive":
        fail("TLA03-FairScheduler is not declared as a positive TLC profile")
    if negative_profile.get("kind") != "negative":
        fail("TLA03-StarvationControl is not declared as a negative TLC profile")
    if negative_profile.get("expectedInvariant") != "NoStall":
        fail("TLC starvation control does not expect NoStall")

    positive_cfg_path = required_file(tlc_dir, positive_profile["config"])
    negative_cfg_path = required_file(tlc_dir, negative_profile["config"])
    tla_source_path = required_file(tlc_dir, "K7PLScheduler.tla")
    positive_cfg = positive_cfg_path.read_text(encoding="utf-8")
    negative_cfg = negative_cfg_path.read_text(encoding="utf-8")
    tla_source = tla_source_path.read_text(encoding="utf-8")

    require_contains(positive_cfg, "Fibres = {FibreA, FibreB}", positive_cfg_path.name)
    require_contains(negative_cfg, "Fibres = {FibreA, FibreB}", negative_cfg_path.name)
    require_contains(tla_source, 'pc = [f \\in Fibres |-> 0]', tla_source_path.name)
    require_contains(tla_source, 'pc \\in [Fibres -> {0, 1}]', tla_source_path.name)

    for name, value in (
        ("FairPerFibre", "TRUE"),
        ("AllowStarvation", "FALSE"),
        ("AllowSuspend", "FALSE"),
        ("AllowTerminate", "FALSE"),
    ):
        require_config_constant(positive_cfg, name, value, positive_cfg_path.name)
    for name, value in (
        ("FairPerFibre", "FALSE"),
        ("AllowStarvation", "TRUE"),
        ("AllowSuspend", "FALSE"),
        ("AllowTerminate", "FALSE"),
    ):
        require_config_constant(negative_cfg, name, value, negative_cfg_path.name)

    for invariant in ("TypeOK", "NoStall", "NoTerminatedFibreExecutes"):
        require_contains(positive_cfg, f"INVARIANT {invariant}", positive_cfg_path.name)
    require_contains(positive_cfg, "PROPERTY EventuallyEachServed", positive_cfg_path.name)
    require_contains(negative_cfg, "INVARIANT TypeOK", negative_cfg_path.name)
    require_contains(negative_cfg, "INVARIANT NoStall", negative_cfg_path.name)
    if "PROPERTY EventuallyEachServed" in negative_cfg:
        fail("negative TLC profile unexpectedly enables the liveness property")

    tlc_positive = parse_tlc_positive(required_file(tlc_dir, "tla03-fair-scheduler.log"))
    tlc_negative = parse_tlc_negative(
        required_file(tlc_dir, "tla03-starvation-control.log"),
        "NoStall",
    )

    veil_metadata_path = required_file(veil_dir, "metadata.json")
    veil_metadata = read_json(veil_metadata_path)
    veil_log_path = required_file(veil_dir, "TLA03Scheduler.log")
    veil_log = veil_log_path.read_text(encoding="utf-8", errors="replace")
    native_hashes_path = required_file(veil_dir, "native-cvc5-artifacts.sha256")
    checksums_path = required_file(veil_dir, "SHA256SUMS")
    checksums = checksums_path.read_text(encoding="utf-8")
    require_contains(checksums, "native-cvc5-artifacts.sha256", "Veil SHA256SUMS")
    subprocess.run(
        ["sha256sum", "-c", "SHA256SUMS"],
        cwd=veil_dir,
        check=True,
        capture_output=True,
        text=True,
    )
    require_contains(native_hashes_path.read_text(encoding="utf-8"), "libcvc5", "native CVC5 hashes")

    model = veil_metadata["model"]
    veil_revision = veil_metadata["veil"]["commit"]
    veil_manifest_path = required_file(veil_dir, "lake-manifest.json")
    veil_manifest = read_json(veil_manifest_path)
    manifest_veil = next(
        package for package in veil_manifest["packages"]
        if package["name"] == "veil"
    )
    if manifest_veil["rev"] != veil_revision:
        fail("Veil metadata revision does not match the copied Lake manifest")

    copied_veil_source = required_file(veil_dir, "TLA03Scheduler.lean")
    copied_tla_source = required_file(veil_dir, "K7PLScheduler.tla")
    veil_source = copied_veil_source.read_text(encoding="utf-8")
    require_contains(veil_source, "TLA+ TypeOK invariant is enforced by Veil's typed state fields", copied_veil_source.name)
    if model["type_invariant_encoding"] != "TLA TypeOK is enforced by Veil's typed state fields":
        fail("Veil TypeOK encoding is not documented in evidence metadata")
    require_contains(veil_source, "fibre := Fin 2", copied_veil_source.name)
    require_contains(veil_source, "enum ProgramCounter = {PC0, PC1}", copied_veil_source.name)
    require_contains(
        veil_source,
        "enum FibreStatus = {Ready, Waiting, Terminated}",
        copied_veil_source.name,
    )
    copied_positive_cfg = required_file(veil_dir, "TLA03-FairScheduler.cfg")
    copied_negative_cfg = required_file(veil_dir, "TLA03-StarvationControl.cfg")

    veil_positive, veil_negative = load_veil_profiles(veil_metadata)

    hash_pairs = (
        (sha256(tla_source_path), model["tla_source_sha256"], "TLA source"),
        (sha256(copied_tla_source), model["tla_source_sha256"], "copied TLA source"),
        (sha256(copied_veil_source), model["veil_source_sha256"], "Veil source"),
        (sha256(veil_manifest_path), model["lake_manifest_sha256"], "Lake manifest"),
        (sha256(positive_cfg_path), veil_positive["config_sha256"], "positive config"),
        (sha256(negative_cfg_path), veil_negative["config_sha256"], "negative config"),
        (sha256(copied_positive_cfg), veil_positive["config_sha256"], "copied positive config"),
        (sha256(copied_negative_cfg), veil_negative["config_sha256"], "copied negative config"),
    )
    for actual, expected, label in hash_pairs:
        if actual != expected:
            fail(f"{label} SHA-256 does not match the Veil evidence metadata")

    expected_run_id = os.environ.get("GITHUB_RUN_ID")
    expected_source = os.environ.get("K7PL_HEAD_SHA")
    expected_verification = os.environ.get("GITHUB_SHA")
    expected_base = os.environ.get("K7PL_BASE_SHA")
    run = veil_metadata["run"]
    if expected_run_id and run["id"] != expected_run_id:
        fail("TLC and Veil artifacts do not belong to the same GitHub run")
    if expected_source and run["source_commit"] != expected_source:
        fail("Veil evidence source commit does not match the checked-out PR head")
    if expected_verification and run["verification_merge_commit"] != expected_verification:
        fail("Veil evidence merge commit does not match the current CI run")
    if expected_base and expected_base != "unknown" and run["base_commit"] != expected_base:
        fail("Veil evidence base commit does not match the current PR base")

    if veil_positive["observed"]["safety"] != "pass":
        fail("Veil positive safety profile did not pass")
    if veil_positive["observed"]["liveness"] != "pass":
        fail("Veil positive liveness profile did not pass")
    if veil_negative["observed"]["invariant_violation"] != "NoStall":
        fail("Veil starvation control did not reproduce NoStall")

    require_contains(veil_log, "No violation (explored ", "Veil log")
    require_contains(veil_log, "No liveness violation (checked 1 properties", "Veil log")
    require_contains(
        veil_log,
        "Violation: safety_failure (violates: NoStall)",
        "Veil log",
    )

    repo_root = Path(__file__).resolve().parents[2]
    repository_inputs = (
        (repo_root / "models/K7PLScheduler.tla", model["tla_source_sha256"], "checkout TLA source"),
        (repo_root / "models/veil/TLA03Scheduler.lean", model["veil_source_sha256"], "checkout Veil source"),
        (repo_root / "models/TLA03-FairScheduler.cfg", veil_positive["config_sha256"], "checkout positive config"),
        (repo_root / "models/TLA03-StarvationControl.cfg", veil_negative["config_sha256"], "checkout negative config"),
        (repo_root / "lake-manifest.json", model["lake_manifest_sha256"], "checkout Lake manifest"),
        (repo_root / "models/TLC-PROFILES.json", sha256(profile_manifest_path), "checkout TLC profile manifest"),
    )
    for path, expected, label in repository_inputs:
        if sha256(path) != expected:
            fail(f"{label} differs from the evidence artifacts")

    root_manifest = read_json(repo_root / "lake-manifest.json")
    root_packages = {package["name"]: package for package in root_manifest["packages"]}
    if root_packages["veil"]["rev"] != veil_revision:
        fail("checked-out Veil revision does not match the evidence")
    if root_packages["cvc5"]["rev"] != veil_metadata["native_solver"]["wrapper_commit"]:
        fail("checked-out CVC5 wrapper revision does not match the evidence")

    state_mapping = model["state_mapping"]
    if state_mapping["fibre"] != {"FibreA": 0, "FibreB": 1}:
        fail("TLA-to-Veil fibre mapping changed without updating the comparison")
    if state_mapping["program_counter"] != {"0": "PC0", "1": "PC1"}:
        fail("TLA-to-Veil program-counter mapping changed without updating the comparison")
    if state_mapping["fibre_status"] != {
        "Ready": "Ready",
        "Waiting": "Waiting",
        "Terminated": "Terminated",
    }:
        fail("TLA-to-Veil fibre-status mapping changed without updating the comparison")

    for profile, expected in (
        (veil_positive, {
            "fairPerFibre": True,
            "allowStarvation": False,
            "allowSuspend": False,
            "allowTerminate": False,
        }),
        (veil_negative, {
            "fairPerFibre": False,
            "allowStarvation": True,
            "allowSuspend": False,
            "allowTerminate": False,
        }),
    ):
        if profile["constants"] != expected:
            fail(f"{profile['id']}: Veil constants differ from the TLC configuration")

    return {
        "schema_version": 1,
        "run": run,
        "veil_revision": veil_revision,
        "tlc_profiles_manifest_sha256": sha256(profile_manifest_path),
        "tlc_tool_sha256": (
            required_file(tlc_dir, "tla2tools.jar.sha256").read_text(encoding="utf-8").strip()
            if (tlc_dir / "tla2tools.jar.sha256").is_file()
            else None
        ),
        "source_hashes": {
            "tla": sha256(tla_source_path),
            "veil": sha256(copied_veil_source),
            "positive_config": sha256(positive_cfg_path),
            "negative_config": sha256(negative_cfg_path),
            "lake_manifest": sha256(veil_manifest_path),
        },
        "profiles": [
            {
                "id": "TLA03-FairScheduler",
                "tlc": tlc_positive,
                "veil": {
                    "safety": veil_positive["observed"]["safety"],
                    "safety_explored_states": veil_positive["observed"]["safety_explored_states"],
                    "liveness": veil_positive["observed"]["liveness"],
                    "liveness_explored_product_states": veil_positive["observed"]["liveness_explored_product_states"],
                    "transition_count": veil_positive["observed"]["transition_count"],
                },
                "verdicts_match": True,
            },
            {
                "id": "TLA03-StarvationControl",
                "tlc": tlc_negative,
                "veil": {
                    "invariant_violation": veil_negative["observed"]["invariant_violation"],
                    "counterexample_trace": veil_negative["observed"]["counterexample_trace"],
                    "explored_state_count": veil_negative["observed"]["explored_state_count"],
                    "transition_count": veil_negative["observed"]["transition_count"],
                },
                "verdicts_match": True,
            },
        ],
        "overall_match": True,
        "interpretation": [
            "TLC and Veil agree on the positive safety/liveness verdicts.",
            "TLC and Veil reproduce the same NoStall invariant violation in the starvation control.",
            "State counts are recorded, not required to be numerically equal across distinct state encodings.",
            "Raw TLC and Veil traces are retained, but trace equivalence/bisimulation is not established by this verdict comparison.",
            "Veil's CLI does not expose transition counts; null is preserved rather than inferred.",
        ],
    }


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--tlc", type=Path, required=True)
    parser.add_argument("--veil", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()

    result = compare(args.tlc, args.veil)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(
        json.dumps(result, indent=2, sort_keys=True) + "\n",
        encoding="utf-8",
    )
    print("TLA-03 TLC/Veil differential verification: PASS")
    print(f"Comparison evidence: {args.output}")


if __name__ == "__main__":
    main()
