#!/usr/bin/env python3
"""Run one challenge's tests locally.

    python scripts/check.py <lean|rust> <id> [--solution]

Without --solution, runs the committed challenge (the learner's starting point,
which is expected to FAIL). With --solution, runs the reference solution from
solutions/ (expected to PASS). Exits non-zero on failure.
"""
import argparse
import shutil
import subprocess
import sys
import tomllib
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def catalog():
    with open(ROOT / "challenges.toml", "rb") as f:
        return tomllib.load(f)["challenge"]


def find(cid):
    for ch in catalog():
        if ch["id"] == cid:
            return ch
    sys.exit(f"challenge {cid} not found in challenges.toml")


def folder(ch):
    return f"{ch['id']:04d}-{ch['level']}-{ch['slug']}"


def run(cmd, cwd):
    print("+", " ".join(str(c) for c in cmd))
    return subprocess.run(cmd, cwd=cwd).returncode


def check_lean(ch, solution):
    name = folder(ch)
    target = (
        ROOT / "solutions" / "lean" / f"{name}.lean"
        if solution
        else ROOT / "lean" / name / "Challenge.lean"
    )
    if not target.exists():
        sys.exit(f"missing {target}")
    return run(["lake", "env", "lean", str(target)], cwd=ROOT / "lean")


def check_rust(ch, solution):
    name = folder(ch)
    pkg = f"c{name}"
    if not solution:
        return run(["cargo", "test", "-p", pkg], cwd=ROOT / "rust")
    # Overlay the reference lib.rs over the stub, test, then restore.
    # ponytail: in-place backup/restore (CI runs on a throwaway checkout);
    # if a cross-crate scratch build is ever needed, copy the workspace instead.
    stub = ROOT / "rust" / name / "src" / "lib.rs"
    ref = ROOT / "solutions" / "rust" / name / "lib.rs"
    if not ref.exists():
        sys.exit(f"missing {ref}")
    backup = stub.read_text()
    try:
        shutil.copyfile(ref, stub)
        return run(["cargo", "test", "-p", pkg], cwd=ROOT / "rust")
    finally:
        stub.write_text(backup)


def main():
    p = argparse.ArgumentParser()
    p.add_argument("lang", choices=["lean", "rust"])
    p.add_argument("id", type=int)
    p.add_argument("--solution", action="store_true")
    a = p.parse_args()
    ch = find(a.id)
    if a.lang not in ch["languages"]:
        sys.exit(f"challenge {a.id} has no {a.lang} version")
    rc = (check_lean if a.lang == "lean" else check_rust)(ch, a.solution)
    sys.exit(rc)


if __name__ == "__main__":
    main()
