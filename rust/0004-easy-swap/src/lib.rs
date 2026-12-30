//! Challenge 0004: swap!
//! Write `swap!` so that `swap!(a, b)` expands to `(b, a)`.

#[macro_export]
macro_rules! swap {
    ($($t:tt)*) => {
        compile_error!("not implemented")
    };
}
