# k-office-pivot

K1391 · 数据透视表 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

数据透视表分组聚合器，按分组键槽位汇总记录值并支持 SUM/COUNT/AVG 聚合，拒绝越界桶或空记录集。

## 架构与安装

根门面 [`office_pivot.k`](office_pivot.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import office_pivot;`：

```sh
k add kense-labs/k-office-pivot --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](office_pivot.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：聚合函数模式、分组桶索引与待聚合数值共 48 组透视聚合验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
