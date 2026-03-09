///|
fn sample_data() -> Array[(String, String)] {
  let ascii_builder = StringBuilder::new(size_hint=95)
  for i in 32..<=126 {
    ascii_builder.write_char(i.unsafe_to_char())
  }
  let all_ascii = ascii_builder.to_string()
  let all_utf16 = "你好，MoonBit。こんにちは世界。안녕하세요 세계. ★☆✓ — LZ String UTF16 coverage."
  let lorem_ipsum = "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua."
  let hello_world = "Hello World!"
  let pi = "3.14159265358979323846264338327950288419716939937510" +
    "58209749445923078164062862089986280348253421170679" +
    "82148086513282306647093844609550582231725359408128"
  let repeated = "abc123".repeat(256)
  let tattoo = "No one can make you feel inferior without your consent. No one can make you feel inferior without your consent."
  [
    ("all_ascii", all_ascii),
    ("all_utf16", all_utf16),
    ("lorem_ipsum", lorem_ipsum),
    ("hello_world", hello_world),
    ("pi", pi),
    ("repeated", repeated),
    ("tattoo", tattoo),
  ]
}

///|
fn run_string_codec_dataset_tests(
  compress_func : (String) -> String,
  decompress_func : (String) -> String?,
) -> Unit raise {
  for sample in sample_data() {
    let (_, raw_data) = sample
    let compressed = compress_func(raw_data)
    assert_eq(compressed, compress_func(raw_data))
    assert_eq(decompress_func(compressed), Some(raw_data))
    if raw_data != "" {
      assert_true(compressed != raw_data)
    }
  }
}
