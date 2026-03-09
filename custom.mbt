///|
fn pow_int(base : Int, exp : Int) -> Int {
  let mut result = 1
  for _ in 0..<exp {
    result *= base
  }
  result
}

///|
fn chars_per_unicode_char(dict_length : Int) -> Int {
  let mut digits = 0
  let mut cap = 1
  while cap < 65536 {
    cap *= dict_length
    digits += 1
  }
  digits
}

///|
fn dict_index_of(dict : String, ch : String) -> Int? {
  for i in 0..<dict.length() {
    if single_code_unit(dict, i) == ch {
      return Some(i)
    }
  }
  None
}

///|
pub fn compress_to_custom(uncompressed : String, dict : String) -> String {
  if dict.length() < 2 {
    ""
  } else {
    let compressed = compress(uncompressed)
    let chars_per = chars_per_unicode_char(dict.length())
    let out = StringBuilder::new(size_hint=compressed.length() * chars_per)
    for i in 0..<compressed.length() {
      let mut current = compressed.code_unit_at(i).to_int()
      for j in 0..<chars_per {
        let pow = pow_int(dict.length(), chars_per - 1 - j)
        let selector = current / pow
        current = current % pow
        out.write_string(single_code_unit(dict, selector))
      }
    }
    out.to_string()
  }
}

///|
pub fn decompress_from_custom(compressed : String, dict : String) -> String? {
  if compressed == "" {
    None
  } else if dict.length() < 2 {
    None
  } else {
    let chars_per = chars_per_unicode_char(dict.length())
    if compressed.length() % chars_per != 0 {
      None
    } else {
      let out = StringBuilder::new(size_hint=compressed.length() / chars_per)
      for i in 0..<(compressed.length() / chars_per) {
        let mut current = 0
        for j in 0..<chars_per {
          let idx = dict_index_of(
            dict,
            single_code_unit(compressed, i * chars_per + j),
          )
          let index = match idx {
            Some(v) => v
            None => return None
          }
          current += index * pow_int(dict.length(), chars_per - 1 - j)
        }
        out.write_string(char_from_code_unit(current))
      }
      decompress(out.to_string())
    }
  }
}
