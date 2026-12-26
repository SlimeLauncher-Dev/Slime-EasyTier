# 编译 Windows 版

`slime.patch` 是相对 EasyTier 2.7.2 源码的全部改动（2026-12-27），只涉及 `easytier/Cargo.toml`：

- `windivert` 只在启用 `faketcp` 时才编译；
- 不再带 Windows 7 兼容库。

需要 Rust 1.95、protoc、LLVM。在 Windows 上直接编译，在 macOS、Linux 上交叉编译还需要 [cargo-xwin](https://github.com/rust-cross/cargo-xwin)：

```sh
tar -xzf easytier-source-v2.7.2.tar.gz
sh build.sh EasyTier-2.7.2
```

编好的程序在 `EasyTier-2.7.2/target/x86_64-pc-windows-msvc/release/`。
