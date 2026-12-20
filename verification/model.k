import std;
import education_doctest from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let comps: const bool[2] = [false, true];
    let excs:  const i64[4]  = [0, 1, 2, 0];
    let eerrs: const bool[2] = [false, true];
    for ci in 0..2 {
        for xi in 0..4 {
            for ei in 0..2 {
                let match_ok = if eerrs[ei] { excs[xi] != 0 } else { excs[xi] == 0 };
                let exp = comps[ci] && match_ok;
                let r = education_doctest::test_snippet(comps[ci], excs[xi], eerrs[ei]);
                let post = if exp { r.rc == 0 && r.passed } else { r.rc > 0 && !r.passed };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
