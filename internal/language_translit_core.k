namespace language_translit_core;

import std;

inline fn match3(s: const u8[:], pos: i64, pat: const u8[:]) -> bool {
    let p1 = pos + 1; let p2 = pos + 2; return pos >= 0 && pos < s.len && p1 >= 0 && p1 < s.len && p2 >= 0 && p2 < s.len && pat.len >= 3 && s[pos] == pat[0] && s[p1] == pat[1] && s[p2] == pat[2];
}
