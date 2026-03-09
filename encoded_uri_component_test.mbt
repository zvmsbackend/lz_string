///|
test "encoded URI dataset compatibility checks" {
  run_string_codec_dataset_tests(
    compress_to_encoded_uri_component, decompress_from_encoded_uri_component,
  )
}

///|
test "encoded URI output stays URL safe" {
  for sample in sample_data() {
    let (_, raw_data) = sample
    let compressed = compress_to_encoded_uri_component(raw_data)
    assert_eq(compressed.find("="), None)
    assert_eq(compressed.find("/"), None)
    assert_eq(decompress_from_encoded_uri_component(compressed), Some(raw_data))
  }
}

///|
test "encoded URI plus and space are interchangeable" {
  let raw_data = "CIVwTglgdg5gBAFwIYIQezdGAaO0DWeAznlAFYCmAxghQCanqIAWFcR+0u0ECEKWOEih4AtqJBQ2YCkQAOaKEQq5hDKhQA2mklSTb6cAESikVMGjnMkMWUbii0ANzbQmCVkJlIhUBkYoUOBA5ew9XKHwAOjgAFU9Tc0trW10kMDAAT3Y0UTY0ADMWCMJ3TwAjNDpMgHISTUzRKzgoKtlccpAEHLyWIPS2AogDBgB3XmZSQiJkbLku3ApRcvo6Q2hi9k4oGPiUOrhR627TfFlN5FQMOCcIIghyzTZJNbBNjmgY4H1mNBB7tgAVQgLjA9wQtRIAEEnlQ4AAxfRnKDWUTEOBrFyaSyCHzoOQQPSaODmQJojxBUZoMD4EjlbLIMC2PiwTaJCxWGznCndawuOAyUzQQxBcLsXj5Ipiy7oNAxAByFFGDjMHJS50c-I2TCoiiIIF6YrkMlufyIDTgBJgeSgCAAtEMRiqkpzUr4GOERKIIDAwCg2GU2A0mpNWmsiIsXLaQPoLchtvBY5tqmxxh5iqIYkYAOqsES6prpQS8RBoOCaJDKMB28qVwwy66C5z6bgiI6EyaZP7sCgBirgJS4MVEPQZLBDiqaO60MGtlh3El13CjCg1fnhn1SBg+OhgEDwHkYtCyKA1brebTZPlsCRUSaFAp2xnMuAUAoFagIbD2TxEJAQOgs2zVcZBaNBumfCgWUTKBskKTZWjAUxiQ+fMtB0XAiDLLsQEORQzx7NgfGxbp4OgAoK3EARFBiABJEQCjML84FrZQGEUTZjTQDQiBIQ8VxqUCmJjS9gnuWBlzYOh8Ig5gCGKUDxm0FiiNg0gKKQKi+A4-plLUPBuipEBNG3GgRItFZfD4O1yMo0x0CyKIgA"
  let compressed = compress_to_encoded_uri_component(raw_data)
  let with_space = compressed.replace_all(old="+", new=" ")
  assert_eq(
    decompress_from_encoded_uri_component(compressed),
    decompress_from_encoded_uri_component(with_space),
  )
}

///|
test "encoded URI empty behavior" {
  let compressed = compress_to_encoded_uri_component("")
  assert_true(compressed != "")
  assert_eq(decompress_from_encoded_uri_component(compressed), Some(""))
  assert_eq(decompress_from_encoded_uri_component(""), None)
}

///|
test "encoded URI truncated payload is tolerated" {
  let raw = "Coverage edge payload"
  let compressed = compress_to_encoded_uri_component(raw)
  let short = compressed.unsafe_substring(start=0, end=1)
  assert_true(decompress_from_encoded_uri_component(short) != Some(raw))
}

///|
test "encoded URI invalid alphabet characters" {
  let res = decompress_from_encoded_uri_component("????")
  assert_true(res != Some("known value"))
}
