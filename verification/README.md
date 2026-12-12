# 有限域契约验证

- 实现提交 `250ebd1f33246f9882aad0bacc9b21e302231e1d`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为按标准库顺序深度优先遍历，列出链接但不递归跟随。每层目录清单限 16384 字节，路径限 4095 字节，文件名不可含换行。未模拟断电、权限切换或并发路径替换。
- [独立判据及枚举](model.k) 生成 69 个观察值，期望为真的有 65 个，为假的有 4 个。
- 输入边界为深度 −2 至 66，两层树及失败输出保留。
- 契约文件 SHA-256 为 `e09d02088c387b7c462fa575656afd769bb4c11b5e70c1d8e0a4d6ffd9b8a2ce`。

## 结果

```text
states: 137 generated, 69 distinct, 0 left on queue, depth 2
actions (times enabled): Done=68 Evaluate=68
VERDICT: PASS
states: 139 generated, 70 distinct, 0 left on queue, depth 2
actions (times enabled): Done=69 Evaluate=69
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if depth < 0 || depth > 64 { return "invalid depth"; }` 改为 `    if depth < 0 || depth > 63 { return "invalid depth"; }` 后，第 66 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
