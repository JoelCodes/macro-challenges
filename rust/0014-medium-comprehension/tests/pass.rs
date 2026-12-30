use c0014_medium_comprehension::comp;

#[test]
fn map_and_filter() {
    assert_eq!(comp![x * 2; for x in [1, 2, 3, 4, 5]; if x > 3], vec![8, 10]);
}

#[test]
fn no_guard() {
    assert_eq!(comp![x + 1; for x in vec![1, 2, 3]], vec![2, 3, 4]);
}

#[test]
fn multiple_guards() {
    assert_eq!(comp![x; for x in 0..10; if x % 2 == 0; if x > 4], vec![6, 8]);
}
