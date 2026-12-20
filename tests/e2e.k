import std;
import time_bucket from "..";

fn main() {
    var s: i64 = 0;
    // 01: positive and negative timestamps aligned by Euclidean floor
    assert(time_bucket::bucket_start(17, 5, 0, s) == 0 && s == 15);
    assert(time_bucket::bucket_start(-1, 5, 0, s) == 0 && s == -5);
    assert(time_bucket::bucket_start(-5, 5, 0, s) == 0 && s == -5);

    // 02: non-positive width rejected
    let rc_bad = time_bucket::bucket_start(10, 0, 0, s);
    assert(rc_bad == 1 && time_bucket::bucket_diagnostic(rc_bad) == "bucket width must be positive");

    // 03: non-zero origin bounds
    var b = time_bucket::Bucket { .. };
    assert(time_bucket::bucket_bounds(12, 10, 3, b) == 0 && b.start == 3 && b.end_excl == 13);
    print("E2E OK");
}
