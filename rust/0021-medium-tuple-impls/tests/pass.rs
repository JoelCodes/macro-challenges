use c0021_medium_tuple_impls::TupleLen;

#[test]
fn arities() {
    assert_eq!((1,).tuple_len(), 1);
    assert_eq!((1, 2).tuple_len(), 2);
    assert_eq!((1, 2, 3).tuple_len(), 3);
    assert_eq!(('a', 'b', 'c', 'd').tuple_len(), 4);
    assert_eq!((1, 2, 3, 4, 5, 6).tuple_len(), 6);
}
