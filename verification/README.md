# 有限域契约验证

- 实现提交 `f69a20b05e4eaa72c73aae1d86379fb1a4c5db7a`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为受限字符集随机串生成器，校验非空字符集与目标长度(1..128)，基于 SplitMix64 生成全部字符严格属于指定字符集的可复现随机串。
- [独立判据及枚举](model.k) 生成 13 个观察值，期望为真的有 4 个，为假的有 9 个。
- 输入边界为空/非空字符集与目标长度 {-1,0,1,4,16,129} 组合，核对边界拒绝、长度精确与逐字符集内归属。
- 契约文件 SHA-256 为 `3f8c127727def742c2c8cf279492f959ae12e5910cc9691a7033d74e9e81428d`。

## 结果

```text
states: 25 generated, 13 distinct, 0 left on queue, depth 2
actions (times enabled): Done=12 Evaluate=12
VERDICT: PASS
states: 27 generated, 14 distinct, 0 left on queue, depth 2
actions (times enabled): Done=13 Evaluate=13
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    }
    if length < 1 || length > 128 {` 改为 `    }
    if length < 0 || length > 128 {` 后，第 7 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
