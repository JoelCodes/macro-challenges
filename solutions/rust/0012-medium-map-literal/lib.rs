//! Challenge 0012: map!
//! Write `map!` so that `map!{ k1 => v1, k2 => v2, ... }` builds a
//! `HashMap` with those entries. Use repetition over `key => value` pairs;
//! allow an optional trailing comma.

#[macro_export]
macro_rules! map {
    ($($k:expr => $v:expr),* $(,)?) => {{
        let mut m = ::std::collections::HashMap::new();
        $( m.insert($k, $v); )*
        m
    }};
}
