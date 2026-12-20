import std;
import integration_matrix from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let nexts = [9, 10, 11];
    let evs = [0, 2];
    let sts = [200, 429];
    for ni in 3 {
        for ei in 2 {
            for si in 2 {
                let r = integration_matrix::sync_room("!r1:s", 10, nexts[ni], evs[ei], sts[si], 500);
                let batch_ok = if evs[ei] > 0 { nexts[ni] > 10 } else { nexts[ni] >= 10 };
                let exp = sts[si] == 200 && batch_ok;
                let post = if exp {
                    r.rc == 0 && r.next_batch == nexts[ni] && r.new_events == evs[ei]
                } else if sts[si] == 429 {
                    r.rc == 3 && r.retry_after_ms == 500
                } else {
                    r.rc == 2
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
