namespace perf_stats;
import std;
struct Summary {
    count: i64 = 0, p50: i64 = 0, p95: i64 = 0, mad: i64 = 0, low: i64 = 0, high: i64 = 0, rank: i64 = 0,
}
fn stats_diagnostic(rc: i64) -> const u8[:] {
    if rc == 1 { return "need 6 to 50 samples"; } if rc == 2 { return "unknown unit"; } if rc == 3 { return "duration out of range"; } return "ok";
}
fn order(x: i64[:]) {
    for i in x.len { let v = x[i]; var j = i; while j > 0 && x[j - 1] > v { x[j] = x[j - 1]; j -= 1; } x[j] = v; }
}
// Largest symmetric trim with two binomial tails at most 1/20.
fn median_trim(n: i64) -> i64 {
    if n < 6 || n > 50 { return -1; }
    var tail: i64 = 0; var ways: i64 = 1; var cut = 0;
    for i in n / 2 {
        if (tail + ways) * 40 > (1 << n) { break; }
        tail += ways; cut += 1; ways = ways * (n - i) / (i + 1);
    }
    return cut - 1;
}
fn summarize_samples(samples: const i64[:], unit: const u8[:], out: Summary&) -> i64 {
    let n = samples.len; let trim = median_trim(n); if trim < 0 { return 1; }
    var scale: i64 = 1;
    if unit == "ms" { scale = 1000000; } else if unit == "us" { scale = 1000; } else if unit != "ns" { return 2; }
    var x: i64[50] = [0; 50];
    for i in n { if samples[i] < 0 || samples[i] > 9223372036854775807 / scale { return 3; } x[i] = samples[i] * scale; }
    order(x[0..n]);
    let m = x[(n - 1) / 2];
    var summary = Summary { count: n, p50: m, p95: x[(95 * n - 1) / 100], low: x[trim], high: x[n - 1 - trim], rank: trim + 1, .. };
    for i in n { if x[i] < m { x[i] = m - x[i]; } else { x[i] -= m; } }
    order(x[0..n]); summary.mad = x[(n - 1) / 2]; out = summary; return 0;
}
