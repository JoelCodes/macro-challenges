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
