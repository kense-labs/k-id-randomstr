# k-id-randomstr

K0200 · 受限字符随机串 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

受限字符集随机串生成器，校验非空字符集与目标长度(1..128)，基于 SplitMix64 生成全部字符严格属于指定字符集的可复现随机串。

## 架构与安装

根门面 [`id_randomstr.k`](id_randomstr.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import id_randomstr;`：

```sh
k add kense-labs/k-id-randomstr --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](id_randomstr.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：空/非空字符集与目标长度 {-1,0,1,4,16,129} 组合，核对边界拒绝、长度精确与逐字符集内归属。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
