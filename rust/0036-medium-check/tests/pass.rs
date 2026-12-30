use c0036_medium_check::check;

#[test]
fn holds() {
    check!(1 + 1 == 2);
}

#[test]
#[should_panic(expected = "check failed: 2 + 2 == 5")]
fn fails_with_source_text() {
    check!(2 + 2 == 5);
}
