///|
test "raw dataset compatibility checks" {
  run_string_codec_dataset_tests(compress, decompress)
}

///|
test "raw empty behavior" {
  let compressed = compress("")
  assert_true(compressed != "")
  assert_eq(decompress(compressed), Some(""))
  assert_eq(decompress(""), None)
}

///|
test "raw truncated input does not round trip" {
  let original = "Hello MoonBit"
  let compressed = compress(original)
  let truncated = compressed.unsafe_substring(
    start=0,
    end=compressed.length() - 1,
  )
  assert_true(decompress(truncated) != Some(original))
}
