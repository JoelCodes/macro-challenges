# Contributing a challenge

Scaffold a new challenge from the templates:

```sh
python scripts/new_challenge.py --id 35 --slug my-macro --level medium --lang lean,rust
```

This creates the folders under `lean/` and/or `rust/` and adds an entry to
`challenges.toml` (the single source of truth for numbers, titles, levels,
languages and tags).

Then write, for each language:

- the challenge `README.md` (from `templates/README.md`),
- the starting point (`Challenge.lean` stub / `src/lib.rs` stub) that compiles
  but fails every test,
- the tests below the fixed marker line,
- a reference solution in `solutions/`.

Regenerate the index when done: `python scripts/gen_readme.py`.

## Review checklist

- [ ] Teaches one idea, stated in the README.
- [ ] Medium and up include at least one expected-error test.
- [ ] Reference solution passes; stub fails.
- [ ] Has a paired challenge in the other language, or the README says why not.
- [ ] Level matches the definitions in [PROJECT.md §4](PROJECT.md).
- [ ] Expected error messages are listed in the README.

## Levels

| Level   | Idea |
| ------- | ---- |
| warm    | one macro line / one arm |
| easy    | several rules, fragment specifiers |
| medium  | repetition, recursion, custom syntax categories |
| hard    | code in `MacroM` / token munchers / function-like proc macros |
| extreme | elaborators / derive + attribute macros, spans on every error |
