# k-verify-freeze

K0867 · 规则摘要冻结 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

验证规则摘要冻结器，对规则文本计算确定性 FNV-1a 摘要并与预期冻结指纹比对，任何静默篡改或空规则立即告警。

## 架构与安装

根门面 [`verify_freeze.k`](verify_freeze.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import verify_freeze;`：

```sh
k add kense-labs/k-verify-freeze --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](verify_freeze.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：规则内容 × 期望摘要匹配/篡改/首次冻结模式共 24 组摘要验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
