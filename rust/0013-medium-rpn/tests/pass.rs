use c0013_medium_rpn::rpn;

#[test]
fn basic() {
    assert_eq!(rpn!(1 2 + 3 *), 9);
    assert_eq!(rpn!(10 2 3 * -), 4);
}

#[test]
fn variables() {
    let (x, y) = (3, 4);
    assert_eq!(rpn!(x y + 2 *), (x + y) * 2);
}
