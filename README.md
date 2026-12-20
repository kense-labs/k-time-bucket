# k-time-bucket

K0059 · 时间窗口对齐 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

时间窗口向下对齐器，使用欧几里得地板除法处理正、零与负时间戳，保证 bucket_start <= ts < bucket_start + width 且与锚点同余。

## 架构与安装

根门面 [`time_bucket.k`](time_bucket.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import time_bucket;`：

```sh
k add kense-labs/k-time-bucket --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](time_bucket.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：时间戳 -10..10、窗口宽度 0..5 与锚点 0..1，核对宽度校验、地板对齐区间包含性与负时间戳一致性。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
