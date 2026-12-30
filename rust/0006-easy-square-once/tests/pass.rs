use c0006_easy_square_once::square;
use std::cell::Cell;

#[test]
fn value() {
    assert_eq!(square!(5), 25);
}

#[test]
fn evaluates_once() {
    let calls = Cell::new(0);
    let r = square!({
        calls.set(calls.get() + 1);
        4
    });
    assert_eq!(r, 16);
    assert_eq!(calls.get(), 1, "argument must be evaluated exactly once");
}

#[test]
fn hygienic() {
    // The macro binds a temporary internally; it must not capture this `x`.
    let x = 3;
    assert_eq!(square!(x + 1), 16);
}
