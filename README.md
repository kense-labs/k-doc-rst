# k-doc-rst

K0256 · 结构化文本 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

reStructuredText 章节下划线解析（===/---/~~~），校验下划线字符一致且长度不少于标题长度。

## 架构与安装

根门面 [`doc_rst.k`](doc_rst.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import doc_rst;`：

```sh
k add kense-labs/k-doc-rst --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](doc_rst.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖不同下划线装饰符、短下划线（应拒）、混合字符下划线与多章节文档共 24 组样本。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
