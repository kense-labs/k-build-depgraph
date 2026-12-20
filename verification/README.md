# 有限域契约验证

- 实现提交 `561c660642b1310bbbaaf659c4bc7fbb7a6022bf`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为传递依赖图分析器，在位掩码邻接矩阵上计算根节点的传递依赖闭包并检测任意环路，发现循环依赖立即拒绝。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 20 个，为假的有 12 个。
- 输入边界为4 节点依赖邻接拓扑（无环链/菱形/自环/二元环）共 24 组依赖闭包验证。
- 契约文件 SHA-256 为 `52cf5a9818035ff4dea3e5e5b7028745864aff5298aca58d1868d282c0208e06`。

## 结果

```text
states: 63 generated, 32 distinct, 0 left on queue, depth 2
actions (times enabled): Done=31 Evaluate=31
VERDICT: PASS
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if ((reach >> root) & 1) != 0 {` 改为 `        if false && ((reach >> root) & 1) != 0 {` 后，第 5 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
