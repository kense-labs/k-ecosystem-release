import std;
import ecosystem_release from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let clns: const bool[2] = [false, true];
    let tvs:  const i64[2]  = [10, 11];
    let dgs:  const i64[2]  = [0, 777];
    let tlcs: const bool[2] = [false, true];
    for ci in 0..2 {
        for ti in 0..2 {
            for di in 0..2 {
                for vi in 0..2 {
                    let exp = clns[ci] && tvs[ti] == 10 && dgs[di] > 0 && tlcs[vi];
                    let r = ecosystem_release::check_manifest(clns[ci], tvs[ti], 10, dgs[di], tlcs[vi]);
                    let post = if exp { r.rc == 0 && r.ready_to_publish } else { r.rc > 0 && !r.ready_to_publish };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
