namespace build_depgraph;

import std;
import .internal.build_depgraph_core;

struct DepClosure {
    ok:         bool = false,
    rc:         i64  = 0,
    reach_mask: i64  = 0,
    dep_count:  i64  = 0,
}

inline fn depgraph_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_graph_bounds"; }
    if rc == 2 { return "cyclic_dependency_detected"; }
    return "unknown_error";
}

// adj[i] is bitmask of direct dependencies of node i
inline fn list_deps(n: i64, adj: const i64[:], root: i64) -> DepClosure {
    if n <= 0 || n > 8 || adj.len < n || root < 0 || root >= n {
        return DepClosure { ok: false, rc: 1, .. };
    }
    var reach: i64 = adj[root];
    for _ in 0..n {
        var next_r = reach;
        for u in 0..n {
            if ((reach >> u) & 1) != 0 {
                next_r = next_r | adj[u];
            }
        }
        reach = next_r;
        if ((reach >> root) & 1) != 0 {
            return DepClosure { ok: false, rc: 2, reach_mask: reach, dep_count: 0 };
        }
    }
    return DepClosure { ok: true, rc: 0, reach_mask: reach, dep_count: build_depgraph_core::popcount4(reach) };
}
