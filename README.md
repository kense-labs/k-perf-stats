# k-perf-stats

K1182 · 稳健耗时估计 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

6–50 个非负整数样本，输入 ns、us 或 ms，输出纳秒。用最近秩计算 P50、P95、绝对中位差与二项分布双尾中位数区间。95% 覆盖解释要求独立同分布连续样本，计时相关性、系统偏差和分布假设未验证。

## 使用与验证

在消费项目运行 `k add kense-labs/k-perf-stats` 和 `k lock`，然后在源码中使用 `import perf_stats;`。

[实现](perf_stats.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

长度 0–10，重复五位模式生成 1 或 3，纳秒、微秒与首项非法三种情形。按小值个数和预先计算的置信秩判定分位数、区间、离差，失败检查原计数和中位数。20、50 项及溢出另见端到端。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
