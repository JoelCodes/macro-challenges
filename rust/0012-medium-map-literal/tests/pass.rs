use c0012_medium_map_literal::map;

#[test]
fn builds_map() {
    let m = map!{ "a" => 1, "b" => 2 };
    assert_eq!(m["a"], 1);
    assert_eq!(m["b"], 2);
    assert_eq!(m.len(), 2);
}

#[test]
fn trailing_comma_and_empty() {
    let m = map!{ "x" => 10, };
    assert_eq!(m["x"], 10);
    let empty: std::collections::HashMap<&str, i32> = map!{};
    assert_eq!(empty.len(), 0);
}
