//! Challenge 0021: impl_tuple_len!
//! Write `impl_tuple_len!` so that one invocation generates the `TupleLen`
//! impl for a tuple of the given type parameters. It is then invoked for
//! arities 1 to 6 below. The point: generate an `impl` (item + repetition)
//! that is generic over N type parameters.

pub trait TupleLen {
    fn tuple_len(&self) -> usize;
}

// --- write your macro here (the trait above and the invocations below are given) ---
#[macro_export]
macro_rules! impl_tuple_len {
    ($($name:ident),+) => {
        impl<$($name),+> $crate::TupleLen for ($($name,)+) {
            fn tuple_len(&self) -> usize {
                // One array element per type parameter; its length is the arity.
                [$(stringify!($name)),+].len()
            }
        }
    };
}
// --- end of your macro ---

impl_tuple_len!(A);
impl_tuple_len!(A, B);
impl_tuple_len!(A, B, C);
impl_tuple_len!(A, B, C, D);
impl_tuple_len!(A, B, C, D, E);
impl_tuple_len!(A, B, C, D, E, F);
