//! Challenge 0001: hello!
//! Write `hello!` so that `hello!()` expands to the string "Hello, world!".

#[macro_export]
macro_rules! hello {
    () => {
        "Hello, world!"
    };
}
