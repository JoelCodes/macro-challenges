//! Challenge 0016: count!
//! Write a macro so that `count!(a, b, c)` expands to the number of arguments
//! (`3` here), with `count!()` equal to `0`. Recurse over the args.

#[macro_export]
macro_rules! count {
    ($($t:tt)*) => {
        compile_error!("not implemented")
    };
}
