# 有限域契约验证

- 实现提交 `802b9dba06879a9e09242028a975b446abbf6ccb`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为6–50 个非负整数样本，输入 ns、us 或 ms，输出纳秒。用最近秩计算 P50、P95、绝对中位差与二项分布双尾中位数区间。95% 覆盖解释要求独立同分布连续样本，计时相关性、系统偏差和分布假设未验证。
- [独立判据及枚举](model.k) 生成 1056 个观察值，期望为真的有 320 个，为假的有 736 个。
- 输入边界为长度 0–10，重复五位模式生成 1 或 3，纳秒、微秒与首项非法三种情形。按小值个数和预先计算的置信秩判定分位数、区间、离差，失败检查原计数和中位数。20、50 项及溢出另见端到端。
- 契约文件 SHA-256 为 `629eb590173271f415ed2e3cc8df14a9163a1575c72350aeb3b70661ec2d2a22`。

## 结果

```text
states: 2111 generated, 1056 distinct, 0 left on queue, depth 2
actions (times enabled): Done=1055 Evaluate=1055
VERDICT: PASS
states: 2113 generated, 1057 distinct, 0 left on queue, depth 2
actions (times enabled): Done=1056 Evaluate=1056
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `n < 6` 改为 `n <= 6` 后，第 576 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
