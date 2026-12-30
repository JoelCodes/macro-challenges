use c0035_medium_max_variadic::max;

#[test]
fn arities() {
    assert_eq!(max!(5), 5);
    assert_eq!(max!(3, 7), 7);
    assert_eq!(max!(9, 2), 9);
    assert_eq!(max!(1, 9, 4, 2), 9);
}
