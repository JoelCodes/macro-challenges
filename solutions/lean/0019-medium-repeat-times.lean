-- Challenge 0019: repeat ... times
-- Write a `doElem` macro so that `repeat n times do ...` runs the body `n`
-- times inside a `do` block. Expand to a `for` loop over `[0:n]`.

syntax "repeat " term " times " doSeq : doElem

macro_rules
  | `(doElem| repeat $n times $body) => `(doElem| for _ in [0:$n] do $body)

/-! ===== Tests: do not edit below this line ===== -/

#guard (Id.run do
  let mut x := 0
  repeat 5 times do
    x := x + 1
  return x) == 5

#guard (Id.run do
  let mut s := 0
  repeat 3 times do
    s := s + 10
  return s) == 30

#guard (Id.run do
  let mut x := 7
  repeat 0 times do
    x := 0
  return x) == 7
