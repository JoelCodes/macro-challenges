//! Challenge 0003: twice!
//! Write `twice!` so that `twice!(e)` expands to `e + e`.

#[macro_export]
macro_rules! twice {
    ($($t:tt)*) => {
        compile_error!("not implemented")
    };
}
