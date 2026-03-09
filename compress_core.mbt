///|
priv struct CompressionTracker {
  mut val : Int
  mut position : Int
  output : StringBuilder
  get_char_from_int : (Int) -> String
}

///|
fn CompressionTracker::get_char_from_int(
  self : CompressionTracker,
  code : Int,
) -> String {
  (self.get_char_from_int)(code)
}

///|
fn CompressionTracker::write_bit(
  self : CompressionTracker,
  bits_per_char : Int,
  value : Int,
) -> Unit {
  self.val = (self.val << 1) | (value & 1)
  if self.position == bits_per_char - 1 {
    self.position = 0
    self.output.write_string(self.get_char_from_int(self.val))
    self.val = 0
  } else {
    self.position += 1
  }
}

///|
fn CompressionTracker::write_bits_lsb(
  self : CompressionTracker,
  bits_per_char : Int,
  bit_count : Int,
  value : Int,
) -> Unit {
  let mut current = value
  for _ in 0..<bit_count {
    self.write_bit(bits_per_char, current)
    current = current >> 1
  }
}

///|
fn CompressionTracker::write_literal(
  self : CompressionTracker,
  bits_per_char : Int,
  code_unit : Int,
  num_bits : Int,
) -> Unit {
  if code_unit < 256 {
    for _ in 0..<num_bits {
      self.write_bit(bits_per_char, 0)
    }
    self.write_bits_lsb(bits_per_char, 8, code_unit)
  } else {
    self.write_bit(bits_per_char, 1)
    for _ in 1..<num_bits {
      self.write_bit(bits_per_char, 0)
    }
    self.write_bits_lsb(bits_per_char, 16, code_unit)
  }
}

///|
fn _compress(
  uncompressed : String,
  bits_per_char : Int,
  get_char_from_int : (Int) -> String,
) -> String {
  let dictionary = {}
  let set_to_create = Set::new()
  let mut w = ""
  let mut enlarge_in = 2
  let mut dict_size = 3
  let mut num_bits = 2
  let data = {
    val: 0,
    position: 0,
    output: StringBuilder::new(),
    get_char_from_int,
  }

  fn decr_enlarge_in() {
    enlarge_in = enlarge_in - 1
    if enlarge_in == 0 {
      enlarge_in = 1 << num_bits
      num_bits = num_bits + 1
    }
  }

  for idx in 0..<uncompressed.length() {
    let c = single_code_unit(uncompressed, idx)
    if !dictionary.contains(c) {
      dictionary[c] = dict_size
      dict_size = dict_size + 1
      set_to_create.add(c)
    }
    let wc = w + c
    if dictionary.contains(wc) {
      w = wc
    } else {
      if set_to_create.contains(w) {
        data.write_literal(bits_per_char, w.code_unit_at(0).to_int(), num_bits)
        decr_enlarge_in()
        set_to_create.remove(w)
      } else {
        data.write_bits_lsb(bits_per_char, num_bits, dictionary[w])
      }
      decr_enlarge_in()
      dictionary[wc] = dict_size
      dict_size = dict_size + 1
      w = c
    }
  }

  if w != "" {
    if set_to_create.contains(w) {
      data.write_literal(bits_per_char, w.code_unit_at(0).to_int(), num_bits)
      decr_enlarge_in()
      set_to_create.remove(w)
    } else {
      data.write_bits_lsb(bits_per_char, num_bits, dictionary[w])
    }
    decr_enlarge_in()
  }

  data.write_bits_lsb(bits_per_char, num_bits, 2)
  for {
    data.val = data.val << 1
    if data.position == bits_per_char - 1 {
      data.output.write_string(data.get_char_from_int(data.val))
      break
    } else {
      data.position += 1
    }
  }
  data.output.to_string()
}
