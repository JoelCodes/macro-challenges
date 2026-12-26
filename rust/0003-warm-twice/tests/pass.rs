use c0003_warm_twice::twice;

#[test]
fn basic() {
    assert_eq!(twice!(21), 42);
    assert_eq!(twice!(2 + 3), 10);
}
