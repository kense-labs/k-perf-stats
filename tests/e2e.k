import std;
import perf_stats from "..";
import os;
fn main() {
    var a = perf_stats::Summary { .. }; var b = perf_stats::Summary { .. };
    var x: i64[20] = [7; 20]; assert(perf_stats::summarize_samples(x[..], "us", a) == 0);
    assert(a.p50 == 7000 && a.p95 == 7000 && a.mad == 0 && a.low == a.high && a.rank == 6);
    x[0] = 100000; assert(perf_stats::summarize_samples(x[..], "ms", b) == 0 && b.p95 == 7000000 && b.high == b.low && x[0] == 100000);
    assert(perf_stats::stats_diagnostic(perf_stats::summarize_samples(x[0..5], "ms", a)) == "need 6 to 50 samples" && a.count == 20);
    assert(perf_stats::summarize_samples(x[..], "ticks", a) == 2 && a.p50 == 7000);
    x[1] = 9223372036854775807; assert(perf_stats::summarize_samples(x[..], "us", a) == 3 && a.p95 == 7000);
    var seq: i64[50] = [0; 50]; for i in 50 { seq[i] = 50 - i; }
    assert(perf_stats::summarize_samples(seq[..], "ns", b) == 0 && b.p50 == 25 && b.p95 == 48 && b.low == 18 && b.high == 33 && b.mad == 12);
    var sum = 0;
    for trial in 2 { for i in 20 { let start = clock_ns(); for j in 500 { sum += j; } x[i] = clock_ns() - start; }
        assert(perf_stats::summarize_samples(x[..], "ns", a) == 0 && a.low <= a.p50 && a.p50 <= a.high && a.p95 >= a.p50); }
    assert(sum == 4990000); print("E2E OK");
}
