//! Challenge 0015: cond!
//! Write a multi-way conditional with a required default:
//! `cond!(c1 => e1, c2 => e2, ..., else => d)` takes the first branch whose
//! condition is true, or `d` if none are. Recurse over the arms.

#[macro_export]
macro_rules! cond {
    (else => $d:expr $(,)?) => { $d };
    ($c:expr => $e:expr, $($rest:tt)*) => {
        if $c { $e } else { $crate::cond!($($rest)*) }
    };
}
