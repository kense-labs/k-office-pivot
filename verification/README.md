# 有限域契约验证

- 实现提交 `0b3a8b0266f77b2026a8d4483458ce9bd81a13c0`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为数据透视表分组聚合器，按分组键槽位汇总记录值并支持 SUM/COUNT/AVG 聚合，拒绝越界桶或空记录集。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 14 个，为假的有 10 个。
- 输入边界为聚合函数模式、分组桶索引与待聚合数值共 48 组透视聚合验证。
- 契约文件 SHA-256 为 `fcbca7ac2ba5b222ca7340b4b3c03b3d5172df5a1ff1f3b7fc81bc5a26bafaff`。

## 结果

```text
states: 47 generated, 24 distinct, 0 left on queue, depth 2
actions (times enabled): Done=23 Evaluate=23
VERDICT: PASS
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if agg_mode == 2 { return PivotCell { ok: true, rc: 0, value: sum / cnt, count: cnt }; }` 改为 `    if agg_mode == 2 { return PivotCell { ok: true, rc: 0, value: sum, count: cnt }; }` 后，第 10 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
