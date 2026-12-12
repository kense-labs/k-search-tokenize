# 有限域契约验证

- 实现提交 `cd2dd79fe7dee3beb547a2def208a700bcae0da3`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为校验 UTF-8，ASCII 字母数字转小写分组，其余非 ASCII 码点逐个输出。保留字节偏移，不做词典分词。
- [独立判据及枚举](model.k) 生成 256 个观察值，期望为真的有 128 个，为假的有 128 个。
- 输入边界为单字节 0 至 255 的合法性及失败输出。
- 契约文件 SHA-256 为 `98e83d5c8a4a37d82c1742e8f015b94545c8ff29ecb419b858e92be975491673`。

## 结果

```text
states: 511 generated, 256 distinct, 0 left on queue, depth 2
actions (times enabled): Done=255 Evaluate=255
VERDICT: PASS
states: 513 generated, 257 distinct, 0 left on queue, depth 2
actions (times enabled): Done=256 Evaluate=256
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if !valid(text) { return -1; }` 改为 `    if text.len == 0 { return -1; }` 后，第 128 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
