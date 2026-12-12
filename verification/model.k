import std;
import search_tokenize from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 256 { let s: u8[1] = [i as u8]; var a: search_tokenize::Token[1] = [search_tokenize::Token { .. }; 1]; var b: u8[>..] = [];
        let n = search_tokenize::tokenize(s, a, b); let expected = (i >= 48 && i <= 57) || (i >= 65 && i <= 90) || (i >= 97 && i <= 122);
        law(i, i < 128, n >= 0, if expected { n == 1 && b.len == 2 } else { b.len == 0 }); }
}
