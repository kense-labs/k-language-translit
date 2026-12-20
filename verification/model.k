import std;
import language_translit from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for dir in -1..3 {
        for ti in 0..3 {
            let txt = if ti == 0 { "国学" } else if ti == 1 { "國學" } else { "abc" };
            let res = language_translit::convert_script(txt, dir);
            let expected = dir == 0 || dir == 1;
            let post = if expected {
                res.rc == 0 && res.out_bytes == txt.len && (res.converted * 3 + res.unchanged_bytes) == txt.len
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
