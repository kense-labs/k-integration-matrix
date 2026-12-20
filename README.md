# k-integration-matrix

K0587 · 联邦聊天协议 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Matrix 联邦房间 /sync 增量同步：校验 !room:server 标识、next_batch 游标推进、去重计数与 M_LIMIT_EXCEEDED 退避。

## 架构与安装

根门面 [`integration_matrix.k`](integration_matrix.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import integration_matrix;`：

```sh
k add kense-labs/k-integration-matrix --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](integration_matrix.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：房间 ID 格式、增量事件数、429 退避毫秒与空同步批次组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
