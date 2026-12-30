//! Challenge 0005: when_not!
//! Write `when_not!` so that `when_not!(c, e)` is `Some(e)` when `c` is false
//! and `None` when `c` is true. (A value-returning model of `unless`.)

#[macro_export]
macro_rules! when_not {
    ($c:expr, $e:expr) => {
        if $c { None } else { Some($e) }
    };
}
