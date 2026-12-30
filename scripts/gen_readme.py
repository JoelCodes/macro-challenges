#!/usr/bin/env python3
"""Regenerate the README index and per-challenge link blocks from the catalog.

    python scripts/gen_readme.py           # write
    python scripts/gen_readme.py --check    # fail if anything is stale (CI)

Validates challenges.toml first (unique ids, known levels/tags, folders exist
for each listed language). Only the regions between the generated markers are
touched; hand-written text is preserved.

Browser "take the challenge" and "share your solution" links are deferred to
later milestones (they need a public repo slug and the issue workflow); see
PROJECT.md §8, §10.
"""
import argparse
import sys
import tomllib
import urllib.parse
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from lzstring import compress_to_base64

ROOT = Path(__file__).resolve().parent.parent
START = "<!-- generated:start -->"
END = "<!-- generated:end -->"

LEVELS = ["warm", "easy", "medium", "hard", "extreme"]
LEVEL_TITLE = {
    "warm": "Warm-up",
    "easy": "Easy",
    "medium": "Medium",
    "hard": "Hard",
    "extreme": "Extreme",
}
ALLOWED_TAGS = {
    "basics", "patterns", "hygiene", "stringify", "commands", "items",
    "precedence", "repetition", "recursion", "syntax-category", "errors",
    "strings", "stack", "types", "identifiers", "derive", "attributes",
    "do-notation", "tactics",
}
LANG_TITLE = {"lean": "Lean", "rust": "Rust"}


def catalog():
    with open(ROOT / "challenges.toml", "rb") as f:
        return tomllib.load(f)["challenge"]


def folder(ch):
    return f"{ch['id']:04d}-{ch['level']}-{ch['slug']}"


def validate(chs):
    errors = []
    seen = set()
    for ch in chs:
        name = folder(ch)
        if ch["id"] in seen:
            errors.append(f"duplicate id {ch['id']}")
        seen.add(ch["id"])
        if ch["level"] not in LEVELS:
            errors.append(f"{name}: unknown level {ch['level']!r}")
        for tag in ch["tags"]:
            if tag not in ALLOWED_TAGS:
                errors.append(f"{name}: unknown tag {tag!r}")
        if not ch["languages"]:
            errors.append(f"{name}: no languages")
        for lang in ch["languages"]:
            if lang not in LANG_TITLE:
                errors.append(f"{name}: unknown language {lang!r}")
                continue
            if not (ROOT / lang / name).is_dir():
                errors.append(f"{name}: missing {lang}/{name}/ folder")
    if errors:
        print("challenges.toml validation failed:")
        for e in errors:
            print(f"  {e}")
        sys.exit(1)


def lang_links(ch):
    return " · ".join(
        f"[{LANG_TITLE[l]}]({l}/{folder(ch)}/README.md)" for l in ch["languages"]
    )


def root_body(chs):
    out = ["## Challenges", ""]
    by_level = {lvl: [c for c in chs if c["level"] == lvl] for lvl in LEVELS}
    for lvl in LEVELS:
        rows = sorted(by_level[lvl], key=lambda c: c["id"])
        if not rows:
            continue
        out += [f"### {LEVEL_TITLE[lvl]}", ""]
        out += ["| # | Challenge | Languages | Tags |",
                "| --- | --- | --- | --- |"]
        for ch in rows:
            out.append(
                f"| {ch['id']:04d} | {ch['title']} — {ch['summary']} "
                f"| {lang_links(ch)} | {', '.join(ch['tags'])} |"
            )
        out.append("")
    # Tag index
    out += ["### By tag", ""]
    for tag in sorted({t for c in chs for t in c["tags"]}):
        ids = ", ".join(
            f"{c['id']:04d}" for c in sorted(chs, key=lambda c: c["id"])
            if tag in c["tags"]
        )
        out.append(f"- **{tag}**: {ids}")
    out.append("")
    return "\n".join(out)


def lean_playground_url(ch):
    # The web editor loads self-contained code from the URL fragment (never
    # hits a server, so no public repo slug is needed). Use `codez` — the
    # lz-string form the editor's own Share button emits; its plain `code=`
    # path is unreliable. Percent-encode so `+`/`$` survive in the URL.
    src = (ROOT / "lean" / folder(ch) / "Challenge.lean").read_text()
    codez = compress_to_base64(src)
    return "https://live.lean-lang.org/#codez=" + urllib.parse.quote(codez, safe="")


def challenge_body(ch, lang):
    other = [l for l in ch["languages"] if l != lang]
    lines = []
    if lang == "lean":
        lines += [
            f"[**Take the challenge**]({lean_playground_url(ch)}) — opens this "
            f"file in the Lean 4 web playground.",
            "",
        ]
    lines += [
        f"Run locally: `python scripts/check.py {lang} {ch['id']}`",
        "",
    ]
    if other:
        o = other[0]
        lines.append(
            f"Paired challenge: "
            f"[same challenge in {LANG_TITLE[o]}](../../{o}/{folder(ch)}/README.md)"
        )
    else:
        lines.append(f"_No {('Rust' if lang == 'lean' else 'Lean')} version._")
    return "\n".join(lines)


def splice(text, body):
    pre, _, rest = text.partition(START)
    _, _, post = rest.partition(END)
    return f"{pre}{START}\n{body}\n{END}{post}"


def scaffold_challenge_readme(ch, lang):
    return (
        f"# {ch['id']:04d} · {ch['title']} · {LEVEL_TITLE[ch['level']]}\n\n"
        f"{ch['summary']}\n\n"
        f"See `Challenge.{'lean' if lang == 'lean' else 'rs'}` / the crate's "
        f"`tests/` for the exact tests this challenge must pass.\n\n"
        f"{START}\n{END}\n"
    )


def write_or_check(path, new_text, check, stale):
    if check:
        if not path.exists() or path.read_text() != new_text:
            stale.append(path.relative_to(ROOT))
        return
    path.write_text(new_text)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true")
    args = ap.parse_args()
    chs = catalog()
    validate(chs)
    stale = []

    # Root README
    readme = ROOT / "README.md"
    text = readme.read_text()
    if START not in text:
        sys.exit("README.md is missing the generated markers")
    write_or_check(readme, splice(text, root_body(chs)), args.check, stale)

    # Per-challenge READMEs
    for ch in chs:
        for lang in ch["languages"]:
            path = ROOT / lang / folder(ch) / "README.md"
            base = path.read_text() if path.exists() else scaffold_challenge_readme(ch, lang)
            if START not in base:
                sys.exit(f"{path}: missing generated markers")
            write_or_check(path, splice(base, challenge_body(ch, lang)), args.check, stale)

    if args.check and stale:
        print("stale generated files (run scripts/gen_readme.py):")
        for p in stale:
            print(f"  {p}")
        sys.exit(1)
    print("checked, up to date" if args.check else "README index regenerated")


if __name__ == "__main__":
    main()
