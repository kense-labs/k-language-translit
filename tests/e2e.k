import std;
import language_translit from "..";

fn main() {
    let r = language_translit::convert_script("国语K", 0);
    assert(r.ok && r.converted == 2 && r.unchanged_bytes == 1 && r.out_bytes == 7);
    let r2 = language_translit::convert_script("國語K", 1);
    assert(r2.ok && r2.converted == 2 && r2.unchanged_bytes == 1);

    let bad = language_translit::convert_script("国", 2);
    assert(!bad.ok && bad.rc == 1);
    assert(language_translit::translit_diagnostic(bad.rc) == "invalid script direction (0=s2t, 1=t2s)");
    print("E2E OK");
}
