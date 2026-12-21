namespace time_bucket;
import std;
import .internal.time_bucket_core;

struct Bucket {
    start:    i64 = 0,
    end_excl: i64 = 0,
}

inline fn bucket_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "bucket width must be positive";
}

inline fn bucket_start(ts: i64, width: i64, origin: i64, start: i64&) -> i64 {
    start = 0;
    if width <= 0 {
        return 1;
    }
    start = time_bucket_core::floor_align(ts, width, origin);
    return 0;
}

inline fn bucket_bounds(ts: i64, width: i64, origin: i64, out: Bucket&) -> i64 {
    out = Bucket { .. };
    var s: i64 = 0;
    let rc = bucket_start(ts, width, origin, s);
    if rc != 0 { return rc; }
    out = Bucket { start: s, end_excl: s + width };
    return 0;
}
