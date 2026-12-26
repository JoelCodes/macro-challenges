use c0002_warm_identity::id;

#[test]
fn basic() {
    assert_eq!(id!(5), 5);
    assert_eq!(id!(2 + 3), 5);
}
