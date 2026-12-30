//! Challenge 0035: max! (n-ary)
//! The medium generalization of challenge 0007: `max!` over ANY number of
//! arguments (one or more), by recursion. `max!(x)` is `x`;
//! `max!(x, rest...)` is `max(x, max!(rest...))`.

#[macro_export]
macro_rules! max {
    ($x:expr) => { $x };
    ($x:expr, $($rest:expr),+) => {
        ::std::cmp::max($x, $crate::max!($($rest),+))
    };
}
