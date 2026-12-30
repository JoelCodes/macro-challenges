//! Challenge 0017: enum_strings!
//! Write a macro so that `enum_strings!(Color { Red, Green, Blue });`
//! generates `enum Color { Red, Green, Blue }` AND an inherent method
//! `to_str(&self) -> &'static str` mapping each variant to its own name.
//! (`enum` is a keyword, so the macro is named `enum_strings`.) This macro
//! expands in *item* position.

#[macro_export]
macro_rules! enum_strings {
    ($name:ident { $($variant:ident),* $(,)? }) => {
        pub enum $name {
            $($variant),*
        }

        impl $name {
            pub fn to_str(&self) -> &'static str {
                match self {
                    $( $name::$variant => stringify!($variant) ),*
                }
            }
        }
    };
}
