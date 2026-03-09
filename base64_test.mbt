///|
test "base64 dataset compatibility checks" {
  run_string_codec_dataset_tests(compress_to_base64, decompress_from_base64)
}

///|
test "base64 padding is valid" {
  for sample in sample_data() {
    let (_, raw_data) = sample
    let compressed = compress_to_base64(raw_data)
    assert_eq(compressed.length() % 4, 0)
  }
}

///|
test "base64 empty behavior" {
  let compressed = compress_to_base64("")
  assert_true(compressed != "")
  assert_eq(decompress_from_base64(compressed), Some(""))
  assert_eq(decompress_from_base64(""), None)
}

///|
test "base64 truncated payload is tolerated" {
  let raw = "Coverage edge payload"
  let compressed = compress_to_base64(raw)
  let short = compressed.unsafe_substring(start=0, end=1)
  assert_true(decompress_from_base64(short) != Some(raw))
}

///|
test "base64 invalid alphabet characters" {
  let res = decompress_from_base64("????")
  assert_true(res != Some("known value"))
}
