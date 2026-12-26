use c0001_warm_hello::hello;

#[test]
fn basic() {
    assert_eq!(hello!(), "Hello, world!");
}
