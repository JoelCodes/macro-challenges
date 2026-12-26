#!/usr/bin/env python3
"""Verify that the protected test region is identical between each committed
challenge and its reference solution.

    python scripts/verify_tests_unchanged.py

Lean: everything from the marker line down must match byte-for-byte.
Rust: tests live only in the challenge's tests/ dir (the solution is just
lib.rs), so there is nothing to drift; this is a no-op for Rust.
Exits non-zero if any Lean solution's tests differ from the challenge.
"""
import sys
import tomllib
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MARKER = "/-! ===== Tests: do not edit below this line ===== -/"


def catalog():
    with open(ROOT / "challenges.toml", "rb") as f:
        return tomllib.load(f)["challenge"]


def folder(ch):
    return f"{ch['id']:04d}-{ch['level']}-{ch['slug']}"


def tests_region(path):
    text = path.read_text()
    if MARKER not in text:
        sys.exit(f"{path}: missing test marker line")
    return text.split(MARKER, 1)[1]


def main():
    bad = []
    for ch in catalog():
        if "lean" not in ch["languages"]:
            continue
        name = folder(ch)
        challenge = ROOT / "lean" / name / "Challenge.lean"
        solution = ROOT / "solutions" / "lean" / f"{name}.lean"
        if tests_region(challenge) != tests_region(solution):
            bad.append(name)
    if bad:
        print("test region differs between challenge and solution:")
        for n in bad:
            print(f"  {n}")
        sys.exit(1)
    print("all protected test regions match")


if __name__ == "__main__":
    main()
