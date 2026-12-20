# k-fs-walk

K0104 · 目录遍历 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按标准库顺序深度优先遍历，列出链接但不递归跟随。每层目录清单限 16384 字节，路径限 4095 字节，文件名不可含换行。未模拟断电、权限切换或并发路径替换。

## 架构与安装

公开接口与实现位于 [`fs_walk.k`](fs_walk.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import fs_walk;`：

```sh
k add kense-labs/k-fs-walk --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](fs_walk.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：深度 −2 至 66，两层树及失败输出保留。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
