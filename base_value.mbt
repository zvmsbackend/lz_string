///|
let base_reverse_dic : Map[String, Map[String, Int]] = {}

///|
fn get_base_value(alphabet : String, character : String) -> Int {
  if !base_reverse_dic.contains(alphabet) {
    let dictionary = {}
    for i in 0..<alphabet.length() {
      dictionary[single_code_unit(alphabet, i)] = i
    }
    base_reverse_dic[alphabet] = dictionary
  }
  let dictionary = base_reverse_dic[alphabet]
  if dictionary.contains(character) {
    dictionary[character]
  } else {
    0
  }
}
