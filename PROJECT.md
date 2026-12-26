# Macro Challenges: project spec

Short, test-driven macro puzzles in **Lean 4** and **Rust**, modeled on
[Type Challenges](https://github.com/type-challenges/type-challenges). Each
challenge gives a syntax and its tests; the learner writes the macro that makes
the tests pass.

This file is the blueprint for the repository: what goes where, the format of
every file, how checking works, and the order to build it in. It can live at
the repo root as `PROJECT.md` and be retired once the README covers it.

---

## 1. Goals and scope

**v1.0 target:** about 60 challenges (33 Lean, 30 Rust), each solvable in
5 to 60 minutes, with automated tests and a place to share solutions.

Goals:

- Teach macro systems through small puzzles, **one idea per challenge**.
- **Pair the languages:** most challenges exist in both Lean and Rust under the
  same number and slug, so learners can compare approaches.
- **Check errors, not just results:** from Medium up, every challenge has at
  least one expected-error test.
- **Cheap to maintain:** plain repo, CI, generated README index. No server.

Out of scope for v1: a custom website, accounts or leaderboards, other host
languages, and the larger language-building curriculum. The format is designed
so each can be added later without changing existing challenges.

---

## 2. Repository layout

```text
macro-challenges/
├── README.md                    # generated index (see §7); hand-written intro at top
├── PROJECT.md                   # this file
├── CONTRIBUTING.md
├── LICENSE
├── lean/
│   ├── lean-toolchain           # pinned Lean version
│   ├── lakefile.toml            # minimal Lake package so `lake env lean` works
│   └── 0013-medium-rpn/
│       ├── README.md
│       └── Challenge.lean
├── rust/
│   ├── rust-toolchain.toml      # pinned Rust version
│   ├── Cargo.toml               # workspace: members = ["0*"]
│   └── 0013-medium-rpn/
│       ├── README.md
│       ├── Cargo.toml
│       ├── src/lib.rs
│       └── tests/
│           ├── pass.rs
│           ├── ui.rs
│           └── ui/
│               ├── fail_too_few.rs
│               └── fail_too_few.stderr
├── solutions/                   # maintainers' reference solutions (see §6)
│   ├── lean/0013-medium-rpn.lean
│   └── rust/0013-medium-rpn/lib.rs
├── challenges.toml              # catalog metadata: the single source of truth (see §5)
├── scripts/
│   ├── check.py                 # run one challenge's tests locally
│   ├── new_challenge.py         # scaffold a challenge from templates
│   ├── gen_readme.py            # regenerate README index and per-challenge links
│   └── verify_tests_unchanged.py
├── templates/                   # used by new_challenge.py
└── .github/
    ├── ISSUE_TEMPLATE/
    │   └── solution.yml
    ├── PULL_REQUEST_TEMPLATE.md
    └── workflows/
        ├── ci.yml               # reference solutions + repo checks
        └── check-solution.yml   # runs shared solutions from issues
```

Naming: `NNNN-level-slug`, where `NNNN` is a zero-padded number shared by both
languages, `level` is one of `warm`, `easy`, `medium`, `hard`, `extreme`, and
`slug` is kebab-case.

Scripts are Python 3 standard library only, so contributors need no extra
setup beyond the two toolchains.

---

## 3. Challenge format

### 3.1 Lean: one file per challenge

One file, so it can be pasted straight into the Lean web editor. The tests sit
below a fixed marker line that learners must not edit.

`lean/0013-medium-rpn/Challenge.lean`:

```lean
-- Challenge 0013: rpn!
-- Write macro_rules so that `rpn! [ ... ]` evaluates Reverse Polish Notation
-- at compile time. Report errors at the offending token.

declare_syntax_cat rpnTok
syntax num   : rpnTok
syntax ident : rpnTok
syntax "+"   : rpnTok
syntax "-"   : rpnTok
syntax "*"   : rpnTok
syntax "/"   : rpnTok
syntax "rpn! " "[" rpnTok* "]" : term

-- your solution here

/-! ===== Tests: do not edit below this line ===== -/

example : rpn! [1 2 + 3 *] = 9 := rfl
example (x y : Nat) : rpn! [x y + 2 *] = (x + y) * 2 := rfl

/-- info: 1 + 2 : Nat -/
#guard_msgs in
#check rpn! [1 2 +]

/-- error: RPN: this operator needs two values on the stack -/
#guard_msgs in
#check rpn! [1 +]
```

Notes:

- `example … := rfl` tests results; `#guard_msgs` tests expansions (via
  `#check` output) and expected errors (exact message text).
- The marker line is exactly `/-! ===== Tests: do not edit below this line ===== -/`.
  `verify_tests_unchanged.py` compares everything from that line down with the
  canonical file.
- Error messages a solution must produce are stated in the README, since the
  tests match them exactly.

### 3.2 Rust: one crate per challenge

A crate per challenge because compile-fail tests need `trybuild`, and
procedural-macro challenges need `proc-macro = true`.

`rust/0013-medium-rpn/Cargo.toml`:

```toml
[package]
name = "c0013-medium-rpn"
version = "0.1.0"
edition = "2024"
publish = false

# For procedural-macro challenges only:
# [lib]
# proc-macro = true

[dev-dependencies]
trybuild = "1"
```

`src/lib.rs`: a stub that compiles but fails every test, so `cargo test` works
from the start:

```rust
//! Challenge 0013: rpn!
//! Write `rpn!` so that `rpn!(1 2 + 3 *)` expands to `((1 + 2) * 3)`.

#[macro_export]
macro_rules! rpn {
    ($($t:tt)*) => { compile_error!("not implemented") };
}
```

`tests/pass.rs`:

```rust
use c0013_medium_rpn::rpn;

#[test]
fn basic() {
    assert_eq!(rpn!(1 2 + 3 *), 9);
    assert_eq!(rpn!(10 2 3 * -), 4);
}

#[test]
fn variables() {
    let (x, y) = (3, 4);
    assert_eq!(rpn!(x y + 2 *), (x + y) * 2);
}
```

`tests/ui.rs`:

```rust
#[test]
fn ui() {
    let t = trybuild::TestCases::new();
    t.compile_fail("tests/ui/fail_*.rs");
}
```

`tests/ui/fail_too_few.rs` plus `fail_too_few.stderr` (generated once with
`TRYBUILD=overwrite cargo test`, reviewed by hand, then committed).

Notes:

- For `macro_rules!` challenges, a `compile_error!` inside the macro reports
  at the macro definition, not the call site. Expected-error tests for those
  challenges check the message; challenges whose point is precise error
  locations are procedural-macro challenges.
- `verify_tests_unchanged.py` checks that `tests/` matches the canonical copy.

### 3.3 Challenge README

Every challenge README follows the same template (`templates/README.md`):

```markdown
# 0013 · rpn! · Medium

<!-- badges: level, languages, tags (generated) -->

Write `rpn!`, which evaluates Reverse Polish Notation at compile time.

## Examples

| Input                 | Expands to        |
| --------------------- | ----------------- |
| `rpn! [1 2 +]`        | `1 + 2`           |
| `rpn! [1 2 + 3 *]`    | `(1 + 2) * 3`     |
| `rpn! [1 +]`          | error: `RPN: this operator needs two values on the stack` |

## Errors your solution must produce

- `RPN: this operator needs two values on the stack`, at the operator
- `RPN: expected 1 value left on the stack, found N`

<details><summary>Hint 1</summary>...</details>
<details><summary>Hint 2</summary>...</details>

[Take the challenge](...) · [Share your solution](...) · [See solutions](...)
· [Same challenge in Rust](../../rust/0013-medium-rpn/README.md)
```

The three links at the bottom are generated by `gen_readme.py` (§7).

---

## 4. Levels

Levels are defined by which parts of the macro system a solution needs, so a
learner always knows what to learn next.

| Level   | Lean 4 needs | Rust needs | Time |
| ------- | ------------ | ---------- | ---- |
| Warm-up | One `macro` line | One `macro_rules!` arm | < 5 min |
| Easy    | `syntax` + `macro_rules`, several rules | Several arms; fragment specifiers (`expr`, `ident`, `tt`) | 5–15 min |
| Medium  | Repetition, recursion, custom syntax categories, precedence | Repetition `$(...)*`, recursion, internal `@rules` | 15–30 min |
| Hard    | Code in `MacroM` (loops, helpers, `throwErrorAt`); new commands | Token munchers with accumulators, or a function-like procedural macro | 30–60 min |
| Extreme | Elaborators (`TermElabM`); prefix-free syntax with `scoped syntax` | Derive and attribute macros; `syn` parsing; spans on every error | 1 h+ |

---

## 5. Challenge catalog

`challenges.toml` is the single source of truth for numbers, titles, levels,
languages and tags. Scripts and CI read it; nothing else lists challenges.

```toml
[[challenge]]
id = 13
slug = "rpn"
level = "medium"
title = "rpn!"
languages = ["lean", "rust"]
tags = ["syntax-category", "errors"]
summary = "The RPN calculator, with errors at the bad token"
```

Starter catalog (34 challenges: 28 in both languages, 4 Lean-only, 2 Rust-only):

| #    | Slug            | Level   | Languages | Task | Tags |
| ---- | --------------- | ------- | --------- | ---- | ---- |
| 0001 | hello           | warm    | both | `hello!` expands to `"Hello, world!"` | basics |
| 0002 | identity        | warm    | both | `id! e` expands to `e` | basics |
| 0003 | twice           | warm    | both | `twice! e` expands to `e + e` | basics |
| 0004 | swap            | easy    | both | `swap!(a, b)` expands to `(b, a)` | patterns |
| 0005 | when-not        | easy    | both | Run a branch only when a condition is false | patterns |
| 0006 | square-once     | easy    | both | `square! e` evaluates `e` only once | hygiene |
| 0007 | max             | easy    | both | `max!(a)` and `max!(a, b)` as two rules | patterns |
| 0008 | check           | easy    | both | `check! a == b` fails with the source text in the message | stringify |
| 0009 | newtype         | easy    | both | `newtype Meters := Float` generates a wrapper type | commands, items |
| 0010 | infix-op        | easy    | Lean | Define `+++` with precedence and associativity | precedence |
| 0011 | sum             | medium  | both | `sum! [1, 2, 3]` expands to `1 + 2 + 3` | repetition, recursion |
| 0012 | map-literal     | medium  | both | `map!{ "a" => 1, "b" => 2 }` builds a map | repetition |
| 0013 | rpn             | medium  | both | RPN calculator with errors at the bad token | syntax-category, errors |
| 0014 | comprehension   | medium  | both | `[x * 2 \| x <- xs, x > 3]` (Rust: `comp![x * 2; for x in xs; if x > 3]`) | syntax-category |
| 0015 | cond            | medium  | both | Multi-way conditional with a required default | recursion |
| 0016 | count-args      | medium  | both | `count!(a, b, c)` expands to `3` | recursion |
| 0017 | enum-strings    | medium  | both | Enum plus to-string function from a list of names | commands, repetition |
| 0018 | calc            | medium  | Lean | Arithmetic syntax using precedence levels | precedence, syntax-category |
| 0019 | repeat-times    | medium  | Lean | `repeat 3 times do ...` inside `do` notation | do-notation |
| 0020 | tactic-macro    | medium  | Lean | A tactic that tries several tactics in order | tactics |
| 0021 | tuple-impls     | medium  | Rust | Implement a trait for tuples of size 1 to 6 | items, repetition |
| 0022 | json            | hard    | both | JSON literal with embedded expressions | recursion, syntax-category |
| 0023 | printf          | hard    | both | Placeholders checked against arguments; errors at the bad argument (Rust: procedural macro) | errors, strings |
| 0024 | state-machine   | hard    | both | States and transitions generate a type and a transition function | commands, items |
| 0025 | forth           | hard    | both | Forth with user-defined words, expanded at compile time | stack |
| 0026 | units           | hard    | both | Adding meters to seconds fails to compile | types |
| 0027 | hygiene         | hard    | both | A binding `tmp` must not capture the user's `tmp`; then a deliberate `it` | hygiene |
| 0028 | accessors       | hard    | both | Generate `get_x` / `set_x` from field names | identifiers |
| 0029 | test-table      | hard    | both | One row per test case generates one test per row | commands, items |
| 0030 | jsx             | extreme | both | JSX with matching tags and `{expr}` holes; prefix-free in Lean | recursion, errors |
| 0031 | regex           | extreme | both | Regex literal compiled to a matcher at compile time | strings |
| 0032 | stlc            | extreme | Lean | Embedded typed lambda calculus, type errors at the subterm | elaborators, types |
| 0033 | derive-describe | extreme | both | A derive that describes any structure | derive |
| 0034 | trace           | extreme | Rust | An attribute that logs every call to a function | attributes |

Totals: Lean 33, Rust 30.

---

## 6. Checking solutions

### 6.1 Locally

| | Lean | Rust |
| --- | --- | --- |
| One challenge | `python scripts/check.py lean 13` (runs `lake env lean lean/0013-medium-rpn/Challenge.lean`) | `python scripts/check.py rust 13` (runs `cargo test -p c0013-medium-rpn`) |

`check.py` exits non-zero on failure and prints which tests failed.

### 6.2 In the browser

- **Lean:** "Take the challenge" opens `Challenge.lean` in the Lean web editor.
  All tests run there.
- **Rust:** "Take the challenge" opens `src/lib.rs` + `tests/pass.rs` combined
  into one file in the Rust Playground, for `macro_rules!` challenges only.
  The Playground can't run `trybuild` or build a user-written procedural-macro
  crate, so expected-error tests and procedural-macro challenges are local only.
  Each affected README says so.

### 6.3 Reference solutions and CI (`ci.yml`)

`solutions/` holds one known-good solution per challenge. On every push and
pull request, CI:

1. Validates `challenges.toml` (unique ids, folders exist for each listed
   language, levels and tags from the allowed sets).
2. For each challenge, copies the reference solution into a scratch copy and
   runs its tests. Every challenge must pass.
3. Runs every **stub** and confirms it **fails** (a challenge that passes
   unsolved is a bug).
4. Runs `gen_readme.py --check` to confirm the README index is current.

### 6.4 Pinned toolchains

Both test styles compare exact compiler output (`#guard_msgs` message text;
`trybuild` `.stderr` including positions), so versions are pinned in
`lean/lean-toolchain` and `rust/rust-toolchain.toml`.

Update process (for example, quarterly):

1. Bump both pins on a branch.
2. Regenerate expected output: `TRYBUILD=overwrite cargo test` for Rust;
   update the `#guard_msgs` doc comments that report a difference in Lean.
3. Review every changed expected error by hand.
4. CI runs all reference solutions; merge when green.

---

## 7. Generated README

`gen_readme.py` reads `challenges.toml` and writes:

- The root README index: one table per level, with badges for languages and
  tags, linking to each challenge folder. Tag indexes below (as in Type
  Challenges).
- In each challenge README, the generated links:
  - **Take the challenge** (web editor / Playground link with the file loaded)
  - **Share your solution**: a prefilled new-issue URL using the `solution.yml`
    template, title `0013 rpn (Lean)`, labels `0013`, `lean`, `medium`
  - **See solutions**: the issue search for labels `0013`, `lean`, `passes`
  - A link to the paired challenge in the other language, if any

Generated sections are fenced with `<!-- generated:start -->` /
`<!-- generated:end -->` so hand-written text is never overwritten.

---

## 8. Shared solutions (GitHub issues)

Solutions are GitHub issues, so the repo itself stays spoiler-free.

### 8.1 Issue template: `.github/ISSUE_TEMPLATE/solution.yml`

Fields: challenge number, language (dropdown), solution (code block, required),
approach notes (optional). Labels applied from the title by the workflow.

### 8.2 Workflow: `check-solution.yml`

Triggered on `issues: [opened, edited]` with the `solution` label.

**Security: this runs untrusted code.** Rust procedural macros, `build.rs` and
Lean elaborators all execute arbitrary code at compile time. The workflow is
split into two jobs so the code never runs with a write-capable token:

1. **`run` job:** `permissions: {}` (no token scopes), no secrets, a time
   limit (for example 10 minutes), network off where the runner allows it.
   Extracts the first code block from the issue body, drops it into a fresh
   copy of the challenge, runs the tests, and uploads the result (pass/fail +
   truncated output) as a workflow artifact.
2. **`report` job:** `needs: run`, `permissions: { issues: write }`. Never
   checks out or runs submitted code; only downloads the result artifact,
   comments the output on the issue, and sets the `passes` or `fails` label.

Decide and test this setup before v0.2 ships.

### 8.3 Hints and discussion

Each README has two or three collapsed hints, from a nudge to the key idea.
GitHub Discussions hosts open-ended questions.

---

## 9. Contributing a challenge

`python scripts/new_challenge.py --id 35 --slug my-macro --level medium --lang lean,rust`
creates the folders from `templates/` and adds an entry to `challenges.toml`.

The pull request template asks for: README, starting point, tests, and a
reference solution in `solutions/`. Review checklist:

- [ ] Teaches one idea, stated in the README.
- [ ] Medium and up include at least one expected-error test.
- [ ] Reference solution passes; stub fails.
- [ ] Has a paired challenge in the other language, or the README says why not.
- [ ] Level matches the definitions in §4.
- [ ] Expected error messages are listed in the README.

---

## 10. Roadmap

Each release is usable on its own and has a gate before the next.

1. **v0.1 Pilot:** 0001–0010 in both languages; `check.py`, `new_challenge.py`,
   `gen_readme.py`; `ci.yml`.
   *Gate:* five people outside the project each solve at least five challenges,
   and the level labels match their experience.
2. **v0.2 Medium:** 0011–0021; issue template and `check-solution.yml` with the
   two-job security setup.
   *Gate:* the workflow's verdicts match running the tests by hand.
3. **v0.3 Hard:** 0022–0029.
   *Gate:* each Hard challenge has at least two passing community solutions.
4. **v1.0:** Extreme 0030–0034; browser links on every eligible challenge; one
   completed toolchain update using §6.4. Then announce.

After v1.0, the challenges feed the larger language-building curriculum:
the DSL comparison pages reuse 0013 (RPN), 0022 (JSON), 0023 (printf),
0024 (state machine) and 0030 (JSX), and new host languages (Racket, Elixir)
can be added as folders next to `lean/` and `rust/`.

---

## 11. First steps

A concrete checklist for the first working session:

- [ ] `git init macro-challenges`; add `LICENSE`, this file, a stub `README.md`.
- [ ] Create `lean/` with `lean-toolchain` and a minimal `lakefile.toml`;
      confirm `lake env lean` runs on an empty file.
- [ ] Create `rust/` with `rust-toolchain.toml` and a workspace `Cargo.toml`.
- [ ] Write `challenges.toml` with 0001–0003.
- [ ] Build 0001–0003 in both languages, with reference solutions.
- [ ] Write `scripts/check.py` and confirm stubs fail and solutions pass.
- [ ] Add `ci.yml` running §6.3 steps 1–3.
- [ ] Build 0013 (rpn) in both languages as the format's stress test: custom
      syntax category, expected errors, `trybuild` snapshots.
- [ ] Write `gen_readme.py`, then fill out 0004–0010 for v0.1.

---

## 12. Open questions

- [ ] **Name:** "Macro Challenges", or something that leaves room for the
      larger curriculum?
- [ ] **One repository or two:** together keeps pairs aligned; separate gives
      each community its own space.
- [ ] **Lean libraries:** core Lean only, or allow Batteries?
- [ ] **License** for challenge text, tests and solutions (Type Challenges
      uses MIT).
- [ ] **Reviewers:** who approves new challenges in each language.
- [ ] **Rust edition and MSRV:** pin edition 2024 and the toolchain in
      `rust-toolchain.toml`, or support a range?

---

## Appendix: verification status

- The Rust `rpn!` examples (both `macro_rules!` and procedural-macro versions)
  and the `trybuild` setup were compiled and run with rustc 1.97.
- The Lean examples were written by hand and have **not** been compiled yet.
  Check them against the pinned toolchain while building 0013, and adjust
  `#guard_msgs` expectations to the exact output.