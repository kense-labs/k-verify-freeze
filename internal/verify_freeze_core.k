namespace verify_freeze_core;

import std;

fn fnv1a_32(data: const u8[:]) -> i64 {
    var h: i64 = 2166136261;
    for i in 0..data.len {
        h = (h ^ (data[i] as i64)) & 4294967295;
        h = (h * 16777619) & 4294967295;
    }
    if h == 0 { return 1; }
    return h;
}
