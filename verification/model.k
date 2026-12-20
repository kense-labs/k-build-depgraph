import std;
import build_depgraph from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    // 3 nodes: 0 -> e0, 1 -> e1, 2 -> 0
    for e0 in 0..4 {
        for e1 in 0..4 {
            for root in 0..2 {
                // e0 in {0, 1(self), 2(->1), 6(->1,2)}
                let a0 = if e0 == 0 { 0 } else if e0 == 1 { 1 } else if e0 == 2 { 2 } else { 6 };
                let a1 = if e1 == 0 { 0 } else if e1 == 1 { 1 } else if e1 == 2 { 2 } else { 4 };
                let adj: i64[3] = [a0, a1, 0];
                // Compute reachability oracle from root
                var reach = adj[root];
                for _ in 0..3 {
                    var nr = reach;
                    for u in 0..3 { if ((reach >> u) & 1) != 0 { nr = nr | adj[u]; } }
                    reach = nr;
                }
                let cyc = ((reach >> root) & 1) != 0;
                let exp = !cyc;
                var cnt: i64 = 0;
                for b in 0..3 { if ((reach >> b) & 1) != 0 { cnt += 1; } }
                let r = build_depgraph::list_deps(3, adj[..], root);
                let post = if exp { r.rc == 0 && r.reach_mask == reach && r.dep_count == cnt } else { r.rc == 2 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
