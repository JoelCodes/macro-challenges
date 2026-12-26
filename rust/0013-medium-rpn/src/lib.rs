//! Challenge 0013: rpn!
//! Write `rpn!` so that `rpn!(1 2 + 3 *)` expands to `((1 + 2) * 3)`.
//!
//! Operators pop two values off the stack. Too few values must fail to
//! compile with: `RPN: this operator needs two values on the stack`.

#[macro_export]
macro_rules! rpn {
    ($($t:tt)*) => {
        compile_error!("not implemented")
    };
}
