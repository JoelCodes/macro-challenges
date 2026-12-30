//! Challenge 0007: max!
//! Write `max!` with two rules: `max!(a)` is `a`, and `max!(a, b)` is the
//! larger of `a` and `b`.

#[macro_export]
macro_rules! max {
    ($($t:tt)*) => {
        compile_error!("not implemented")
    };
}
