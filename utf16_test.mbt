///|
test "utf16 dataset compatibility checks" {
  run_string_codec_dataset_tests(compress_to_utf16, decompress_from_utf16)
}

///|
test "utf16 output uses printable range" {
  for sample in sample_data() {
    let (_, raw_data) = sample
    let compressed = compress_to_utf16(raw_data)
    for i in 0..<(compressed.length() - 1) {
      assert_true(compressed.code_unit_at(i).to_int() >= 32)
    }
    assert_eq(
      compressed.unsafe_substring(
        start=compressed.length() - 1,
        end=compressed.length(),
      ),
      " ",
    )
  }
}

///|
test "utf16 empty behavior" {
  let compressed = compress_to_utf16("")
  assert_true(compressed != "")
  assert_eq(decompress_from_utf16(compressed), Some(""))
  assert_eq(decompress_from_utf16(""), None)
}

///|
test "utf16 truncated payload is tolerated" {
  let raw = "Coverage edge payload"
  let compressed = compress_to_utf16(raw)
  let short = compressed.unsafe_substring(start=0, end=1)
  assert_true(decompress_from_utf16(short) != Some(raw))
}
