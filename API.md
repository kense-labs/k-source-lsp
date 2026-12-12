# 语言服务协议接口草案

建议导入名为 `source_lsp`。以下为讨论用伪签名，未承诺 K ABI。

```text
handle_request(input, options) -> Result
lsp_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 源码与位置范围，首个夹具使用「为语言服务协议构造最小有效源码与位置范围，调用 handle_request。对照组覆盖中英文标识和局部修改」 |
| 成功 | 返回语法结果或编辑集合，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。语法错误后保留可用的前缀范围 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
