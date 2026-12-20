# k-source-lsp

K0906 · 语言服务协议 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

语言服务协议（LSP）会话生命周期状态机，严格强制 initialize 先于文档请求、禁止重复初始化并在 shutdown 后拒绝非 exit 请求。

## 架构与安装

根门面 [`source_lsp.k`](source_lsp.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import source_lsp;`：

```sh
k add kense-labs/k-source-lsp --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](source_lsp.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：3 种会话状态（未初始化/运行/已关闭）× 5 类 LSP 请求共 24 组协议转换校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
