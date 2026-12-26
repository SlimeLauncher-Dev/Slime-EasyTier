# Slime-EasyTier

Slime 联机使用的 EasyTier 组件，由 Slime 在需要时自动下载，不用手动安装。

- **macOS、Linux**：[EasyTier](https://github.com/EasyTier/EasyTier) 官方发布的原版文件，未做修改，文件名和官方一致。
- **Windows**（文件名带 `slime`）：用 EasyTier 同一版的源码编译，只含 `easytier-core` 和 `easytier-cli`。程序代码没有改动，只改了编译配置，去掉了 Slime 用不到的功能（伪装 TCP、虚拟网卡、WireGuard、魔法 DNS、Windows 7 兼容），因此不需要 `Packet.dll` 和额外的驱动。改动和编译方法在 [`windows`](windows) 文件夹。

EasyTier 使用 LGPL-3.0 许可证，全文见 `LICENSE` 和 `COPYING`。每个版本的附件里都有对应的源码。
