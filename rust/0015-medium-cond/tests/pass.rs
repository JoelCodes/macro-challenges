use c0015_medium_cond::cond;

#[test]
fn picks_first_true() {
    let a = 7;
    assert_eq!(cond!(a > 5 => 100, a > 0 => 10, else => 0), 100);
    assert_eq!(cond!(false => 1, true => 2, else => 0), 2);
}

#[test]
fn falls_through_to_default() {
    assert_eq!(cond!(false => 1, false => 2, else => 9), 9);
}
