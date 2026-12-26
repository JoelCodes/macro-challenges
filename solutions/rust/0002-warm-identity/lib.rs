//! Challenge 0002: id!
//! Write `id!` so that `id!(e)` expands to `e`.

#[macro_export]
macro_rules! id {
    ($e:expr) => {
        $e
    };
}
