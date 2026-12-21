namespace time_bucket_core;
import std;

inline fn floor_align(ts: i64, width: i64, origin: i64) -> i64 {
    let diff = ts - origin;
    var rem = diff % width;
    if rem < 0 { rem += width; }
    return ts - rem;
}
