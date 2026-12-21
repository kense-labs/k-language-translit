namespace language_translit;

import std;
import .internal.language_translit_core;

struct TranslitResult {
    ok:              bool = false,
    rc:              i64  = 0,
    converted:       i64  = 0,
    unchanged_bytes: i64  = 0,
    out_bytes:       i64  = 0,
}

inline fn translit_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid script direction (0=s2t, 1=t2s)";
}

// dir: 0=Simplified->Traditional, 1=Traditional->Simplified
inline fn convert_script(text: const u8[:], dir: i64) -> TranslitResult {
    if dir != 0 && dir != 1 {
        return TranslitResult { ok: false, rc: 1, .. };
    }
    var conv: i64 = 0;
    var unch: i64 = 0;
    var i:    i64 = 0;
    while i < text.len {
        if dir == 0 && (language_translit_core::match3(text, i, "国") || language_translit_core::match3(text, i, "学") || language_translit_core::match3(text, i, "语")) {
            conv += 1;
            i += 3;
        } else if dir == 1 && (language_translit_core::match3(text, i, "國") || language_translit_core::match3(text, i, "學") || language_translit_core::match3(text, i, "語")) {
            conv += 1;
            i += 3;
        } else {
            unch += 1;
            i += 1;
        }
    }
    return TranslitResult { ok: true, rc: 0, converted: conv, unchanged_bytes: unch, out_bytes: text.len };
}
