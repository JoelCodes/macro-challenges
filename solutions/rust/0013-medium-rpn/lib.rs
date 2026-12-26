//! Challenge 0013: rpn!
//! Write `rpn!` so that `rpn!(1 2 + 3 *)` expands to `((1 + 2) * 3)`.
//!
//! A token muncher. The accumulator is a stack of parenthesized expressions
//! with the most recent value at the FRONT, so the top two are a fixed prefix
//! the matcher can peel off (macro_rules repetitions do not backtrack, so the
//! `$(..)*` must come last).

#[macro_export]
macro_rules! rpn {
    // Binary operators: pop the top two (b = top, a = below it), push `a op b`.
    (@run [($b:expr) ($a:expr) $($s:tt)*] + $($rest:tt)*) => {
        $crate::rpn!(@run [(($a) + ($b)) $($s)*] $($rest)*)
    };
    (@run [($b:expr) ($a:expr) $($s:tt)*] - $($rest:tt)*) => {
        $crate::rpn!(@run [(($a) - ($b)) $($s)*] $($rest)*)
    };
    (@run [($b:expr) ($a:expr) $($s:tt)*] * $($rest:tt)*) => {
        $crate::rpn!(@run [(($a) * ($b)) $($s)*] $($rest)*)
    };
    (@run [($b:expr) ($a:expr) $($s:tt)*] / $($rest:tt)*) => {
        $crate::rpn!(@run [(($a) / ($b)) $($s)*] $($rest)*)
    };

    // An operator with fewer than two values on the stack is an error.
    (@run [$($s:tt)*] + $($rest:tt)*) => {
        compile_error!("RPN: this operator needs two values on the stack")
    };
    (@run [$($s:tt)*] - $($rest:tt)*) => {
        compile_error!("RPN: this operator needs two values on the stack")
    };
    (@run [$($s:tt)*] * $($rest:tt)*) => {
        compile_error!("RPN: this operator needs two values on the stack")
    };
    (@run [$($s:tt)*] / $($rest:tt)*) => {
        compile_error!("RPN: this operator needs two values on the stack")
    };

    // Any other leading token is a value: push it onto the front.
    (@run [$($s:tt)*] $head:tt $($rest:tt)*) => {
        $crate::rpn!(@run [($head) $($s)*] $($rest)*)
    };

    // End of input: exactly one value must remain.
    (@run [($result:expr)]) => { $result };
    (@run [$($s:tt)*]) => {
        compile_error!("RPN: expected 1 value left on the stack")
    };

    // Public entry point: start with an empty stack.
    ($($tokens:tt)*) => {
        $crate::rpn!(@run [] $($tokens)*)
    };
}
