# 受限字符随机串接口草案

建议导入名为 `id_randomstr`。以下为讨论用伪签名，未承诺 K ABI。

```text
generate_text(alphabet: const u8[:], length: i64, seed: u64, out: u8[>..]&) -> i64
generate_into(alphabet: const u8[:], length: i64, seed: u64, out: u8[128]&) -> i64
generate_hex(length: i64, seed: u64, out: u8[>..]&) -> i64
generate_digits(length: i64, seed: u64, out: u8[>..]&) -> i64
generate_alnum(length: i64, seed: u64, out: u8[>..]&) -> i64
valid_output(s: const u8[:], alphabet: const u8[:]) -> bool
has_unique_chars(alphabet: const u8[:]) -> bool
randomstr_diagnostic(rc: i64) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 标识参数与数据源，首个夹具使用「为受限字符随机串构造最小有效标识参数与数据源，调用 generate_text。对照组覆盖固定输入和两种数据长度」 |
| 成功 | 返回标识或采样结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。熵源或输入不足时不返回伪造结果 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
