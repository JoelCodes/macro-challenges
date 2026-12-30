use c0008_easy_newtype::newtype;

newtype!(Meters = f64);

#[test]
fn wraps() {
    let m = Meters(5.0);
    assert_eq!(m.0, 5.0);
}
