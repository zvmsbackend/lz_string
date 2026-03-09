///|
fn string_from_code_units(units : Array[Int]) -> String {
  let out = StringBuilder::new(size_hint=units.length())
  for u in units {
    out.write_string(u.unsafe_to_char().to_string())
  }
  out.to_string()
}

///|
fn bytes_from_ints(values : Array[Int]) -> Array[Byte] {
  values.map(v => v.to_byte())
}

///|
fn repeat_code_unit(code_unit : Int, count : Int) -> String {
  let out = StringBuilder::new(size_hint=count)
  for _ in 0..<count {
    out.write_string(code_unit.unsafe_to_char().to_string())
  }
  out.to_string()
}

///|
test "golden vectors hello_world" {
  let data = string_from_code_units([18533, 27756, 28448, 30575, 29292, 25600])

  let raw_expected = string_from_code_units([
    43396, 41393, 46084, 63119, 28392, 13902, 32770, 25600,
  ])
  let base64_expected = "qYShsbQE9o9u6DZOgAJkA==="
  let utf16_expected = string_from_code_units([
    21730, 10380, 13984, 20360, 31639, 8441, 7456, 644, 32, 32,
  ])
  let encoded_uri_expected = "qYShsbQE9o9u6DZOgAJkA"
  let uint8_expected = bytes_from_ints([
    169, 132, 161, 177, 180, 4, 246, 143, 110, 232, 54, 78, 128, 2, 100,
  ])

  assert_eq(compress(data), raw_expected)
  assert_eq(decompress(raw_expected), Some(data))

  assert_eq(compress_to_base64(data), base64_expected)
  assert_eq(decompress_from_base64(base64_expected), Some(data))

  assert_eq(compress_to_utf16(data), utf16_expected)
  assert_eq(decompress_from_utf16(utf16_expected), Some(data))

  assert_eq(compress_to_encoded_uri_component(data), encoded_uri_expected)
  assert_eq(
    decompress_from_encoded_uri_component(encoded_uri_expected),
    Some(data),
  )

  assert_eq(convert_to_uint8_array(raw_expected), uint8_expected)
  assert_eq(decompress_from_uint8_array(uint8_expected), Some(data))
}

///|
test "golden vectors all_ascii" {
  let data = string_from_code_units([
    8225, 8739, 9253, 9767, 10281, 10795, 11309, 11823, 12337, 12851, 13365, 13879,
    14393, 14907, 15421, 15935, 16449, 16963, 17477, 17991, 18505, 19019, 19533,
    20047, 20561, 21075, 21589, 22103, 22617, 23131, 23645, 24159, 24673, 25187,
    25701, 26215, 26729, 27243, 27757, 28271, 28785, 29299, 29813, 30327, 30841,
    31355, 31869, 32256,
  ])

  let raw_expected = string_from_code_units([
    41217, 9762, 9380, 9358, 17992, 37908, 36165, 18612, 13447, 41892, 8963, 8600,
    39178, 49864, 30262, 17008, 29211, 35728, 48188, 33777, 61960, 8232, 12432, 41122,
    8835, 35210, 2337, 10292, 38048, 45618, 33737, 51720, 41128, 12946, 41130, 10883,
    43434, 2465, 43062, 38560, 47674, 33268, 62722, 6170, 1586, 13322, 25192, 7372,
    53285, 34208, 27435, 16566, 13953, 60653, 568, 14854, 29300, 2786, 59421, 52688,
    10119, 41071, 12096, 48702, 32768, 64640,
  ])

  let base64_expected = string_from_code_units([
    111, 81, 69, 109, 73, 105, 83, 107, 74, 73, 53, 71, 83, 74, 81, 85, 106, 85,
    86, 73, 116, 68, 83, 72, 111, 54, 81, 106, 65, 121, 71, 89, 109, 81, 114, 67,
    121, 72, 89, 50, 81, 110, 66, 121, 71, 52, 117, 81, 118, 68, 121, 68, 56, 102,
    73, 73, 73, 67, 103, 119, 107, 75, 67, 105, 73, 111, 79, 74, 105, 103, 107, 104,
    75, 68, 83, 85, 111, 76, 73, 121, 103, 56, 110, 75, 67, 75, 67, 111, 77, 112,
    75, 103, 113, 105, 113, 68, 113, 97, 111, 74, 111, 97, 103, 50, 108, 113, 67,
    54, 79, 111, 72, 48, 57, 81, 73, 89, 71, 103, 89, 121, 78, 65, 112, 105, 97,
    66, 122, 77, 48, 67, 87, 70, 111, 71, 115, 114, 81, 76, 89, 50, 103, 101, 122,
    116, 65, 106, 103, 54, 66, 110, 74, 48, 67, 117, 76, 111, 72, 99, 51, 81, 74,
    52, 101, 103, 98, 121, 57, 65, 118, 106, 54, 65, 65, 80, 121, 65,
  ])

  let utf16_expected = string_from_code_units([
    20640, 18856, 17588, 17000, 29266, 8816, 10554, 17768, 23098, 8712, 29860, 12370,
    3300, 25675, 1456, 30294, 8536, 7334, 29074, 3043, 25663, 18408, 4192, 10320,
    18544, 10408, 20625, 6336, 18729, 8434, 10593, 12882, 16900, 29346, 5173, 841,
    5413, 10442, 1907, 10793, 20724, 3525, 21559, 9160, 4039, 21544, 12372, 1618,
    6693, 6330, 953, 19746, 11341, 460, 22177, 13910, 16662, 15200, 18215, 8327,
    5056, 11179, 20571, 19952, 5091, 26683, 26120, 3075, 29728, 1042, 32, 32,
  ])

  let encoded_uri_expected = base64_expected

  assert_eq(compress(data), raw_expected)
  assert_eq(decompress(raw_expected), Some(data))

  assert_eq(compress_to_base64(data), base64_expected)
  assert_eq(decompress_from_base64(base64_expected), Some(data))

  assert_eq(compress_to_utf16(data), utf16_expected)
  assert_eq(decompress_from_utf16(utf16_expected), Some(data))

  assert_eq(compress_to_encoded_uri_component(data), encoded_uri_expected)
  assert_eq(
    decompress_from_encoded_uri_component(encoded_uri_expected),
    Some(data),
  )

  let uint8 = compress_to_uint8_array(data)
  assert_eq(decompress_from_uint8_array(uint8), Some(data))
}

///|
test "golden vectors repeated" {
  let data = repeat_code_unit(24929, 64) +
    repeat_code_unit(25186, 64) +
    repeat_code_unit(25443, 64) +
    repeat_code_unit(25700, 64)

  let raw_expected = string_from_code_units([
    41377, 36220, 25972, 62993, 37251, 5348, 46447, 18392, 25443, 7919, 63536, 41865,
    14528, 19532, 11434, 60013, 44794, 8104, 0,
  ])
  let base64_expected = "oaGNfGV09hGRgxTktW9H2GNjHu/4MKOJOMBMTCyq6m2u+h+oA==="
  let utf16_expected = string_from_code_units([
    20720, 25471, 3278, 20353, 3244, 3187, 18826, 28519, 27729, 22759, 24095, 810,
    7273, 25377, 6328, 11466, 30038, 27614, 17429, 32, 32,
  ])
  let encoded_uri_expected = "oaGNfGV09hGRgxTktW9H2GNjHu-4MKOJOMBMTCyq6m2u+h+oA"

  assert_eq(compress(data), raw_expected)
  assert_eq(decompress(raw_expected), Some(data))

  assert_eq(compress_to_base64(data), base64_expected)
  assert_eq(decompress_from_base64(base64_expected), Some(data))

  assert_eq(compress_to_utf16(data), utf16_expected)
  assert_eq(decompress_from_utf16(utf16_expected), Some(data))

  assert_eq(compress_to_encoded_uri_component(data), encoded_uri_expected)
  assert_eq(
    decompress_from_encoded_uri_component(encoded_uri_expected),
    Some(data),
  )

  let uint8 = compress_to_uint8_array(data)
  assert_eq(decompress_from_uint8_array(uint8), Some(data))
}
