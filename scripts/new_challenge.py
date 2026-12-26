#!/usr/bin/env python3
"""Scaffold a new challenge from templates/ and register it in challenges.toml.

    python scripts/new_challenge.py --id 35 --slug my-macro --level medium \
        --lang lean,rust [--title "my_macro!"] [--tags repetition,errors]

Creates lean/ and/or rust/ folders, solution placeholders under solutions/,
and appends a [[challenge]] block. Fill in the TODOs, then run
scripts/gen_readme.py.
"""
import argparse
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TPL = ROOT / "templates"
LEVELS = ["warm", "easy", "medium", "hard", "extreme"]
LEVEL_TITLE = {"warm": "Warm-up", "easy": "Easy", "medium": "Medium",
               "hard": "Hard", "extreme": "Extreme"}


def sub(text, repl):
    for k, v in repl.items():
        text = text.replace(k, v)
    return text


def write(path, text):
    if path.exists():
        sys.exit(f"refusing to overwrite {path}")
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text)
    print(f"  wrote {path.relative_to(ROOT)}")


def main():
    p = argparse.ArgumentParser()
    p.add_argument("--id", type=int, required=True)
    p.add_argument("--slug", required=True)
    p.add_argument("--level", required=True, choices=LEVELS)
    p.add_argument("--lang", required=True, help="comma list: lean,rust")
    p.add_argument("--title", default="")
    p.add_argument("--tags", default="")
    a = p.parse_args()

    langs = [l.strip() for l in a.lang.split(",") if l.strip()]
    for l in langs:
        if l not in ("lean", "rust"):
            sys.exit(f"unknown language {l!r}")
    ident = a.slug.replace("-", "_")
    name = f"{a.id:04d}-{a.level}-{a.slug}"
    crate = f"c{name}"
    lib = crate.replace("-", "_")
    title = a.title or f"{ident}!"
    repl = {
        "@ID@": f"{a.id:04d}", "@TITLE@": title, "@SLUG@": a.slug,
        "@LEVEL_TITLE@": LEVEL_TITLE[a.level], "@SUMMARY@": "TODO: one-line summary.",
        "@CRATE@": crate, "@LIB@": lib, "@IDENT@": ident,
    }

    if "lean" in langs:
        write(ROOT / "lean" / name / "Challenge.lean",
              sub((TPL / "lean" / "Challenge.lean").read_text(), repl))
        write(ROOT / "lean" / name / "README.md",
              sub((TPL / "README.md").read_text(), repl))
        write(ROOT / "solutions" / "lean" / f"{name}.lean",
              sub((TPL / "lean" / "Challenge.lean").read_text(), repl))
    if "rust" in langs:
        base = ROOT / "rust" / name
        write(base / "Cargo.toml", sub((TPL / "rust" / "Cargo.toml").read_text(), repl))
        write(base / "src" / "lib.rs", sub((TPL / "rust" / "src" / "lib.rs").read_text(), repl))
        write(base / "tests" / "pass.rs", sub((TPL / "rust" / "tests" / "pass.rs").read_text(), repl))
        write(ROOT / "rust" / name / "README.md",
              sub((TPL / "README.md").read_text(), repl))
        write(ROOT / "solutions" / "rust" / name / "lib.rs",
              sub((TPL / "rust" / "src" / "lib.rs").read_text(), repl))

    tags = ", ".join(f'"{t.strip()}"' for t in a.tags.split(",") if t.strip())
    lang_list = ", ".join(f'"{l}"' for l in langs)
    block = (
        f'\n[[challenge]]\n'
        f'id = {a.id}\n'
        f'slug = "{a.slug}"\n'
        f'level = "{a.level}"\n'
        f'title = "{title}"\n'
        f'languages = [{lang_list}]\n'
        f'tags = [{tags}]\n'
        f'summary = "TODO"\n'
    )
    with open(ROOT / "challenges.toml", "a") as f:
        f.write(block)
    print(f"  appended [[challenge]] id={a.id} to challenges.toml")
    print("Done. Fill in the TODOs, then run scripts/gen_readme.py.")


if __name__ == "__main__":
    main()
