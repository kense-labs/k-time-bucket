# 有限域契约验证

- 实现提交 `aefb34e286ca9afc85853a0a4358cb76f3e1b1e4`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为时间窗口向下对齐器，使用欧几里得地板除法处理正、零与负时间戳，保证 bucket_start <= ts < bucket_start + width 且与锚点同余。
- [独立判据及枚举](model.k) 生成 40 个观察值，期望为真的有 20 个，为假的有 20 个。
- 输入边界为时间戳 -10..10、窗口宽度 0..5 与锚点 0..1，核对宽度校验、地板对齐区间包含性与负时间戳一致性。
- 契约文件 SHA-256 为 `209bb5ee3c62ec9269ff639f06930c513fea7792e6cd484e8f34ab8f4402dcbb`。

## 结果

```text
states: 79 generated, 40 distinct, 0 left on queue, depth 2
actions (times enabled): Done=39 Evaluate=39
VERDICT: PASS
states: 81 generated, 41 distinct, 0 left on queue, depth 2
actions (times enabled): Done=40 Evaluate=40
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `start = time_bucket_core::floor_align(ts, width, origin);` 改为 `start = origin + ((ts - origin) / width) * width;` 后，第 20 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
