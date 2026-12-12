# 数据透视表接口草案

建议导入名为 `office_pivot`。以下为讨论用伪签名，未承诺 K ABI。

```text
group_cells(input, options) -> Result
pivot_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 文档结构和样式，首个夹具使用「为数据透视表构造最小有效文档结构和样式，调用 group_cells。对照组覆盖含中文、空单元和跨页内容的样例」 |
| 成功 | 返回输出文件或预览模型，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。不支持的结构不得静默消失 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
