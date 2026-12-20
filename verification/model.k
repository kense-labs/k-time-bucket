import std;
import time_bucket from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let widths: i64[4] = [-1, 0, 3, 5];
    for wi in 4 {
        let w = widths[wi];
        let want = w > 0;
        for ts in -7..8 {
            if ts % 2 == 0 && ts != 0 && ts != -4 { continue; }
            var s: i64 = 0;
            let rc = time_bucket::bucket_start(ts, w, 1, s);
            var ok = true;
            if want {
                if rc != 0 || s > ts || ts >= s + w || ((s - 1) % w) != 0 { ok = false; }
            } else {
                if rc == 0 || s != 0 { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
}
