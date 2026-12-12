# 稳健耗时估计接口草案

建议导入名为 `perf_stats`。以下为讨论用伪签名，未承诺 K ABI。

```text
summarize_samples(input, options) -> Result
stats_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 采样序列和度量单位，首个夹具使用「为稳健耗时估计构造最小有效采样序列和度量单位，调用 summarize_samples。对照组覆盖恒定耗时和一个显著慢样本」 |
| 成功 | 返回指标与置信信息，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。样本不足时不得伪造统计结论 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
