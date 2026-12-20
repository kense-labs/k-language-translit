namespace language_translit_core;

import std;

fn match3(s: const u8[:], pos: i64, pat: const u8[:]) -> bool {
    return pos + 3 <= s.len && s[pos] == pat[0] && s[pos + 1] == pat[1] && s[pos + 2] == pat[2];
}
