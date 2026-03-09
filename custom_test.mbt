///|
test "custom dataset compatibility checks (hex)" {
  let dict = "0123456789ABCDEF"
  run_string_codec_dataset_tests(s => compress_to_custom(s, dict), s => {
    decompress_from_custom(s, dict)
  })
}

///|
test "custom dataset compatibility checks (heterogram)" {
  let dict = "BlockyDwarfZingsTheJump"
  run_string_codec_dataset_tests(s => compress_to_custom(s, dict), s => {
    decompress_from_custom(s, dict)
  })
}

///|
test "custom dataset compatibility checks (base62)" {
  let dict = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
  run_string_codec_dataset_tests(s => compress_to_custom(s, dict), s => {
    decompress_from_custom(s, dict)
  })
}

///|
test "custom short dictionary returns none" {
  assert_eq(compress_to_custom("abc", "a"), "")
  assert_eq(decompress_from_custom("any string", "a"), None)
}

///|
test "custom invalid length returns none" {
  let dict = "0123456789ABCDEF"
  assert_eq(decompress_from_custom("ABC", dict), None)
}

///|
test "custom empty and invalid alphabet input" {
  assert_eq(decompress_from_custom("", "0123456789ABCDEF"), None)
  assert_eq(decompress_from_custom("GGGG", "0123456789ABCDEF"), None)
}
