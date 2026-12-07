use submission::QUANTIZE_UNDER_TEST;

#[test]
fn returns_the_code_specified_for_each_reading() {
    let cases = [
        (0, Some(0)),
        (30, Some(3)),
        (-1, None),
        (31, None),
        (i32::MIN, None),
        (i32::MAX, None),
        (9, Some(1)),
        // 每组依次检查中点左侧、中点和中点右侧。
        (4, Some(0)),
        (5, Some(1)),
        (6, Some(1)),
        (14, Some(1)),
        (15, Some(2)),
        (16, Some(2)),
        (24, Some(2)),
        (25, Some(3)),
        (26, Some(3)),
    ];

    for (reading, expected_code) in cases {
        assert_eq!(
            QUANTIZE_UNDER_TEST(reading),
            expected_code,
            "输入 {reading} °C"
        );
    }
}
