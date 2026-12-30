//! Challenge 0008: newtype
//! Write `newtype!` so that `newtype!(Meters = f64);` generates a tuple-struct
//! wrapper `pub struct Meters(pub f64);`. This macro expands in *item*
//! position.

#[macro_export]
macro_rules! newtype {
    ($($t:tt)*) => {
        compile_error!("not implemented");
    };
}
