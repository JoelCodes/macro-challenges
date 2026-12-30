//! Challenge 0011: sum!
//! Write `sum!` so that `sum![a, b, c, ...]` expands to `a + b + c + ...`,
//! with `sum![]` equal to `0`. Use recursion over the comma-separated exprs.

#[macro_export]
macro_rules! sum {
    () => { 0 };
    ($x:expr) => { $x };
    ($x:expr, $($rest:expr),*) => {
        $x + $crate::sum!($($rest),*)
    };
}
