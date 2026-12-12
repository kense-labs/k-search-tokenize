# k-search-tokenize

K 语言的多语言分词库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

校验 UTF-8，ASCII 字母数字转小写分组，其余非 ASCII 码点逐个输出。保留字节偏移，不做词典分词。

## 使用

```k
import search_tokenize from "kense-labs/k-search-tokenize@main";
```

[实际接口](search_tokenize.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为单字节 0 至 255 的合法性及失败输出。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
