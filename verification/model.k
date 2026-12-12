import std;
import perf_stats from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var k = 0;
    for n in 11 { for pattern in 32 { for mode in 3 {
        var x: i64[10] = [3; 10]; var small = 0;
        for j in n { if (pattern & (1 << (j % 5))) != 0 { x[j] = 1; small += 1; } }
        if mode == 2 && n > 0 { x[0] = -1; }
        var a = perf_stats::Summary { p50: 91, count: 77, .. };
        let rc = perf_stats::summarize_samples(x[0..n], if mode == 1 { "us" } else { "ns" }, a);
        let want = n >= 6 && mode < 2;
        let scale = if mode == 1 { 1000 } else { 1 };
        let median = if 2 * small >= n { 1 } else { 3 };
        let rank = if n >= 9 { 2 } else { 1 };
        let ok = if want { a.count == n && a.p50 == median * scale && a.p95 == (if small == n { 1 } else { 3 }) * scale && a.rank == rank && a.low == (if small >= rank { 1 } else { 3 }) * scale && a.high == (if small > n - rank { 1 } else { 3 }) * scale && a.mad == 0 } else { a.count == 77 && a.p50 == 91 };
        law(k, want, rc == 0, ok); k += 1;
    } } }
}
