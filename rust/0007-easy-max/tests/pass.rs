use c0007_easy_max::max;

#[test]
fn one_arg() {
    assert_eq!(max!(5), 5);
}

#[test]
fn two_args() {
    assert_eq!(max!(3, 7), 7);
    assert_eq!(max!(9, 2), 9);
}
