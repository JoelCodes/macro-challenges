#!/usr/bin/env python3
"""CI driver: every reference solution must pass, every stub must fail.

    python scripts/check_all.py

For each challenge and language in challenges.toml, runs check.py twice:
--solution (must exit 0) and the committed stub (must exit non-zero; a
challenge that passes unsolved is a bug). Exits non-zero if any check violates
its expectation.
"""
import subprocess
import sys
import tomllib
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CHECK = ROOT / "scripts" / "check.py"


def catalog():
    with open(ROOT / "challenges.toml", "rb") as f:
        return tomllib.load(f)["challenge"]


def run(args):
    return subprocess.run([sys.executable, str(CHECK), *args]).returncode


def main():
    failures = []
    for ch in catalog():
        for lang in ch["languages"]:
            cid = str(ch["id"])
            if run([lang, cid, "--solution"]) != 0:
                failures.append(f"{lang} {cid}: reference solution FAILED (should pass)")
            if run([lang, cid]) == 0:
                failures.append(f"{lang} {cid}: stub PASSED (should fail)")
    if failures:
        print("\nCHECK FAILURES:")
        for f in failures:
            print(f"  {f}")
        sys.exit(1)
    print("\nall reference solutions pass, all stubs fail")


if __name__ == "__main__":
    main()
