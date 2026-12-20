import std;
import office_pivot from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64    = 0;
    var k:   i64[4] = [1, 2, 1, 2];
    var v:   i64[4] = [10, 30, 20, 50];
    for tk_i in 0..4 {
        for mode in 0..4 {
            let tk = tk_i - 1;
            let exp = tk >= 0 && mode <= 2 && (tk == 1 || tk == 2);
            let r = office_pivot::group_cells(k, v, tk, mode);
            let sm = if tk == 1 { 30 } else { 80 };
            let ev = if mode == 0 { sm } else if mode == 1 { 2 } else { sm / 2 };
            let post = if exp {
                r.rc == 0 && r.count == 2 && r.value == ev
            } else {
                r.rc > 0 && r.count == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
    for m in 0..8 {
        let mode = m % 3;
        let r = office_pivot::group_cells(k, v, 1, mode);
        law(idx, true, r.ok, r.count == 2);
        idx += 1;
    }
}
