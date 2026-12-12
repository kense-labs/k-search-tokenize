namespace search_tokenize;

import std;

struct Decoder { seen: i64 = 0, start: i64 = 0, left: i64 = 0, low: u8 = 128, high: u8 = 191, failed: bool = false }
fn offset(d: Decoder&) -> i64 { return if d.failed || d.left > 0 { d.start } else { d.seen }; }
fn feed(d: Decoder&, s: const u8[:]) -> bool {
    if d.failed { return false; }
    for c in s {
        if d.left == 0 {
            d.start = d.seen;
            if c <= 127 {}
            else if c >= 194 && c <= 223 { d.left = 1; }
            else if c >= 224 && c <= 239 { d.left = 2; if c == 224 { d.low = 160; } if c == 237 { d.high = 159; } }
            else if c >= 240 && c <= 244 { d.left = 3; if c == 240 { d.low = 144; } if c == 244 { d.high = 143; } }
            else { d.failed = true; return false; }
        } else {
            if c < d.low || c > d.high { d.failed = true; return false; }
            d.left -= 1; d.low = 128; d.high = 191;
        }
        d.seen += 1;
    }
    return true;
}
fn finish(d: Decoder&) -> bool { if d.left != 0 { d.failed = true; } return !d.failed; }
fn valid(s: const u8[:]) -> bool { var d = Decoder { .. }; return feed(d, s) && finish(d); }

struct Token { start: i64 = 0, end: i64 = 0 }
fn word(c: u8) -> bool { return (c >= 48 && c <= 57) || (c >= 65 && c <= 90) || (c >= 97 && c <= 122); }
fn tokenize(text: const u8[:], tokens: Token[:], out: u8[>..]&) -> i64 {
    if !valid(text) { return -1; }
    var i = 0; var n = 0; var b = str(""); var tmp: Token[256] = [Token { .. }; 256];
    while i < text.len { let c = text[i]; if c < 128 && !word(c) { i += 1; continue; }
        if n >= tokens.len || n >= 256 { return -1; }
        let start = i;
        if c >= 128 { i += 1; while i < text.len && (text[i] & 192) == 128 { i += 1; } b.append(text[start..i]); }
        else { while i < text.len && word(text[i]) { let x = text[i]; b.push(if x >= 65 && x <= 90 { x + 32 } else { x }); i += 1; } }
        b.push(0); tmp[n] = Token { start, i }; n += 1; }
    for j in n { tokens[j] = tmp[j]; } out.append(b); return n;
}
