import std;
import build_depgraph from "..";

fn main() {
    // 0 -> {1,2}, 1 -> {3}, 2 -> {3}, 3 -> {}
    let dag: i64[4] = [6, 8, 8, 0];
    let r = build_depgraph::list_deps(4, dag[..], 0);
    assert(r.ok && r.reach_mask == 14 && r.dep_count == 3);

    // 0 -> {1}, 1 -> {0}
    let cyc: i64[4] = [2, 1, 0, 0];
    let e = build_depgraph::list_deps(4, cyc[..], 0);
    assert(!e.ok && e.rc == 2);
    assert(build_depgraph::depgraph_diagnostic(e.rc) == "cyclic_dependency_detected");
    assert(build_depgraph::depgraph_diagnostic(99) == "unknown_error");
    let e1 = build_depgraph::list_deps(0, dag[..], 0);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
