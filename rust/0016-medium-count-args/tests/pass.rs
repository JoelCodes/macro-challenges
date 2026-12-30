use c0016_medium_count_args::count;

#[test]
fn counts() {
    assert_eq!(count!(), 0);
    assert_eq!(count!(10), 1);
    assert_eq!(count!(1, 2, 3), 3);
    assert_eq!(count!("a", "b", "c", "d", "e"), 5);
}
