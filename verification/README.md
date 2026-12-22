# 有限域契约验证

- 实现提交 `1a1d2312f2e4a674ddaee043e45ce42fb9d75659`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为reStructuredText 章节下划线解析（===/---/~~~），校验下划线字符一致且长度不少于标题长度。
- [独立判据及枚举](model.k) 生成 31 个观察值，期望为真的有 7 个，为假的有 24 个。
- 输入边界为覆盖不同下划线装饰符、短下划线（应拒）、混合字符下划线与多章节文档共 24 组样本。
- 契约文件 SHA-256 为 `ca39b4e7f7ef6917e5552e9c9a963d9600d0f4c3caa9e9b1e4027d80e2816cdf`。

## 结果

```text
states: 61 generated, 31 distinct, 0 left on queue, depth 2
actions (times enabled): Done=30 Evaluate=30
VERDICT: PASS
states: 63 generated, 32 distinct, 0 left on queue, depth 2
actions (times enabled): Done=31 Evaluate=31
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if ul.len < prev.len {` 改为 `if ul.len < 1 {` 后，第 0 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
