///|
test "_decompress covers read_new_entry fallback" {
  let res = _decompress(1, 32768, _ => 49152)
  assert_eq(res, Some(""))
}

///|
test "_decompress covers invalid c_idx path" {
  let tape : Array[Int] = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1]
  let res = _decompress(20, 1, idx => {
    if idx < tape.length() {
      tape[idx]
    } else {
      0
    }
  })
  assert_eq(res, None)
}
