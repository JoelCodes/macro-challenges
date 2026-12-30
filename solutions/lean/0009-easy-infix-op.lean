-- Challenge 0009: +++
-- Define an infix operator `+++` on `Int` meaning subtraction (`a +++ b = a - b`).
-- Subtraction is non-associative, so the tests pin down BOTH its associativity
-- (left) and its precedence (looser than `*`, same as `+`/`-`, i.e. 65).

infixl:65 " +++ " => fun (a b : Int) => a - b

/-! ===== Tests: do not edit below this line ===== -/

-- Left-associative: (10 - 3) - 2 = 5, not 10 - (3 - 2) = 9.
example : (10 +++ 3 +++ 2 : Int) = 5 := rfl
-- Precedence below `*`: 2 - (3 * 4) = -10, not (2 - 3) * 4 = -4.
example : (2 +++ 3 * 4 : Int) = -10 := rfl
