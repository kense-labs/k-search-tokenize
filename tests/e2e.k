import std;
import search_tokenize from "..";

fn main() {
    var a: search_tokenize::Token[8] = [search_tokenize::Token { .. }; 8]; var b: u8[>..] = [];
    assert(search_tokenize::tokenize("K2 中文", a, b) == 3 && a[1].start == 3 && a[2].end == 9 && b[..2] == "k2");
    print("E2E OK");
}
