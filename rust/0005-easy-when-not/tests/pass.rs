use c0005_easy_when_not::when_not;

#[test]
fn basic() {
    assert_eq!(when_not!(false, 5), Some(5));
    assert_eq!(when_not!(true, 5), None::<i32>);
    let cond = 2 > 1;
    assert_eq!(when_not!(cond, "run"), None);
}
