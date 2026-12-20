# k-ecosystem-release

K1990 · 发行清单校验 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

发行清单发布前核验器，校验工作树干净、标签与清单版本匹配、校验和非零且已完成双界 TLC 验证。

## 架构与安装

根门面 [`ecosystem_release.k`](ecosystem_release.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ecosystem_release;`：

```sh
k add kense-labs/k-ecosystem-release --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](ecosystem_release.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：工作树状态、标签版本匹配、摘要与 TLC 标记共 16 组发行清单验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
