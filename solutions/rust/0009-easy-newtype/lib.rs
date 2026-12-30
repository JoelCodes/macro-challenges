//! Challenge 0009: newtype
//! Write `newtype!` so that `newtype!(Meters = f64);` generates a tuple-struct
//! wrapper `pub struct Meters(pub f64);`. This macro expands in *item*
//! position.

#[macro_export]
macro_rules! newtype {
    ($name:ident = $ty:ty) => {
        pub struct $name(pub $ty);
    };
}
