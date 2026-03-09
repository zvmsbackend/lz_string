///|
test "uint8array dataset compatibility checks" {
  run_string_codec_dataset_tests(
    s => compress_to_uint8_array(s) |> convert_from_uint8_array,
    s => convert_to_uint8_array(s) |> decompress_from_uint8_array,
  )
}

///|
test "uint8array odd length compatibility" {
  let data = (256).unsafe_to_char().to_string()
  let odd = convert_to_uint8_array(data)
  assert_eq(odd.length(), 1)
  assert_eq(convert_from_uint8_array(odd), data)

  let even = convert_to_uint8_array(data, force_even=true)
  assert_eq(even.length(), 2)
  assert_eq(convert_from_uint8_array(even), data)
}

///|
test "uint8array empty behavior" {
  assert_eq(convert_to_uint8_array("").length(), 0)
  let compressed = compress_to_uint8_array("")
  assert_true(compressed.length() != 0)
  assert_eq(decompress_from_uint8_array(compressed), Some(""))
}
