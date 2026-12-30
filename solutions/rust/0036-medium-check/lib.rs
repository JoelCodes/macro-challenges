//! Challenge 0036: check!
//! Write `check!` so that `check!(a == b)` panics when the condition is false,
//! with the *source text* of the condition in the message:
//! `check failed: <source text>`. Use `stringify!`.

#[macro_export]
macro_rules! check {
    ($cond:expr) => {
        if !($cond) {
            panic!("check failed: {}", stringify!($cond));
        }
    };
}
