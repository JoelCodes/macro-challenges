//! Challenge 0006: square!
//! Write `square!` so that `square!(e)` squares `e`, evaluating `e` only once
//! by binding it to a local. macro_rules! hygiene keeps that local from
//! clashing with a variable of the same name in `e`.

#[macro_export]
macro_rules! square {
    ($($t:tt)*) => {
        compile_error!("not implemented")
    };
}
