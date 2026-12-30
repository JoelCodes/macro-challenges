use c0017_medium_enum_strings::enum_strings;

enum_strings!(Color { Red, Green, Blue });

#[test]
fn variant_names() {
    assert_eq!(Color::Red.to_str(), "Red");
    assert_eq!(Color::Green.to_str(), "Green");
    assert_eq!(Color::Blue.to_str(), "Blue");
}
