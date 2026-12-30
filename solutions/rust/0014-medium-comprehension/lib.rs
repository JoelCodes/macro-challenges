//! Challenge 0014: comp!
//! Write `comp!` so that `comp![e; for x in xs; if g1; if g2; ...]` collects
//! `e` for each `x` in `xs` that satisfies every guard, as a `Vec`. With no
//! guards, keep every element.

#[macro_export]
macro_rules! comp {
    ($e:expr; for $x:ident in $xs:expr $(; if $cond:expr)*) => {{
        let mut out = ::std::vec::Vec::new();
        for $x in $xs {
            if true $(&& $cond)* {
                out.push($e);
            }
        }
        out
    }};
}
