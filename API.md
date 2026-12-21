# 结构化文本接口草案

建议导入名为 `doc_rst`。以下为讨论用伪签名，未承诺 K ABI。

```text
parse_sections(src, out) -> i64
find_section(doc, title) -> i64
count_by_level(doc, level) -> i64
max_level(doc) -> i64
is_valid_rst(src) -> bool
format_section(title, level, out) -> void
rst_diagnostic(rc) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 文档内容与解析选项，首个夹具使用「为结构化文本构造最小有效文档内容与解析选项，调用 parse_sections。对照组覆盖多层节点、空文档和转义字符」 |
| 成功 | 返回节点树或转换结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。非法闭合或重复键必须可定位 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
