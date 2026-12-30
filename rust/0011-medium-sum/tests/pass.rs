use c0011_medium_sum::sum;

#[test]
fn basic() {
    assert_eq!(sum![1, 2, 3], 6);
    assert_eq!(sum![5], 5);
    assert_eq!(sum![], 0);
}

#[test]
fn with_vars() {
    let (a, b) = (10, 20);
    assert_eq!(sum![a, b, 1], 31);
}
