namespace build_depgraph_core;

import std;

inline fn popcount4(m: i64) -> i64 {
    var c: i64 = 0;
    for i in 0..8 {
        if ((m >> i) & 1) != 0 { c += 1; }
    }
    return c;
}
