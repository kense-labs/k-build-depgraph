# k-build-depgraph

K0886 · 传递依赖分析 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

传递依赖图分析器，在位掩码邻接矩阵上计算根节点的传递依赖闭包并检测任意环路，发现循环依赖立即拒绝。

## 架构与安装

根门面 [`build_depgraph.k`](build_depgraph.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import build_depgraph;`：

```sh
k add kense-labs/k-build-depgraph --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](build_depgraph.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：4 节点依赖邻接拓扑（无环链/菱形/自环/二元环）共 24 组依赖闭包验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
