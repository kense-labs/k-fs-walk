# k-fs-walk

K 语言的目录遍历库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按标准库顺序深度优先遍历，列出链接但不递归跟随。每层目录清单限 16384 字节，路径限 4095 字节，文件名不可含换行。未模拟断电、权限切换或并发路径替换。

## 使用

```k
import fs_walk from "kense-labs/k-fs-walk@main";
```

[实际接口](fs_walk.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为深度 −2 至 66，两层树及失败输出保留。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
