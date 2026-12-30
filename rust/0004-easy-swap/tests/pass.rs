use c0004_easy_swap::swap;

#[test]
fn basic() {
    assert_eq!(swap!(1, 2), (2, 1));
    let (x, y) = (3, 4);
    assert_eq!(swap!(x, y), (4, 3));
}
