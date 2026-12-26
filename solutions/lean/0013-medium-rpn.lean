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

open Lean

macro_rules
  | `(rpn! [ $toks:rpnTok* ]) => do
    let mut stack : Array (TSyntax `term) := #[]
    for tok in toks do
      let binop (mk : TSyntax `term → TSyntax `term → MacroM (TSyntax `term)) :
          MacroM (Array (TSyntax `term)) := do
        if stack.size < 2 then
          Macro.throwErrorAt tok "RPN: this operator needs two values on the stack"
        let a := stack[stack.size - 2]!
        let b := stack[stack.size - 1]!
        return stack.pop.pop |>.push (← mk a b)
      match tok with
      | `(rpnTok| $n:num)   => stack := stack.push (← `($n))
      | `(rpnTok| $i:ident) => stack := stack.push (← `($i))
      | `(rpnTok| +)        => stack ← binop fun a b => `($a + $b)
      | `(rpnTok| -)        => stack ← binop fun a b => `($a - $b)
      | `(rpnTok| *)        => stack ← binop fun a b => `($a * $b)
      | `(rpnTok| /)        => stack ← binop fun a b => `($a / $b)
      | _                   => Macro.throwErrorAt tok "RPN: unexpected token"
    if stack.size == 1 then
      return stack[0]!
    else
      Macro.throwError s!"RPN: expected 1 value left on the stack, found {stack.size}"

/-! ===== Tests: do not edit below this line ===== -/

example : rpn! [1 2 + 3 *] = 9 := rfl
example (x y : Nat) : rpn! [x y + 2 *] = (x + y) * 2 := rfl

/-- info: 1 + 2 : Nat -/
#guard_msgs in
#check rpn! [1 2 +]

/-- error: RPN: this operator needs two values on the stack -/
#guard_msgs in
#check rpn! [1 +]
