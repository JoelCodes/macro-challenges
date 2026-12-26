use c0013_medium_rpn::rpn;

fn main() {
    // `+` needs two values on the stack, but only one is present.
    let _ = rpn!(1 +);
}
