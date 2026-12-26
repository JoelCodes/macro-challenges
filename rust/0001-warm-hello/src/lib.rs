//! Challenge 0001: hello!
//! Write `hello!` so that `hello!()` expands to the string "Hello, world!".

#[macro_export]
macro_rules! hello {
    ($($t:tt)*) => {
        compile_error!("not implemented")
    };
}
