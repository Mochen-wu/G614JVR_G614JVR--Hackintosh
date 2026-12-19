# G614JVR · 技术档案

**简体中文** · [English](README.en.md) · [项目首页](../README.md) · [原始稿](README.original.md)

## 项目概览

这套 OpenCore EFI 面向 **ASUS ROG Strix G16 G614JVR（枪神 8）**，平台为 Intel Raptor Lake-HX（Core i9-14900HX）。原始记录覆盖 macOS Sequoia 15.8 至 Tahoe 26.7.3，采用纯 UEFI 启动。

初始 EFI 由 NullMoth `1401` Windows 工具生成，由项目维护者与 [极光呆呆脑（bilijp153）](https://github.com/bilijp153) 一起调试。

> [!NOTE]
> RTX 4060 的 NVIDIA Metal 驱动由社区维护，属于实验性方案，稳定性未有保证。通过雷电 4 外接 AMD eGPU 是待验证的探索方向，原项目缺少外设做实测。

## 硬件兼容性

| 组件 | 硬件或驱动 | 状态 |
| --- | --- | --- |
| 主板 | G614JVR · HM770 | 可用 |
| 处理器 | i9-14900HX · 8P + 16E / 32 threads | 需要异构核心补丁 |
| 内存 | DDR5 | 可用，具体配置视 SKU |
| 核显 | Intel UHD · WhateverXe | 项目记录可用 |
| 独显 | RTX 4060 Laptop · NullMoth Metal v3.1 | 实验性 |
| 音频 | Realtek HDA | 扬声器、耳机；布局 21、22、28、66、99 |
| 网卡 | RTL8111 · RealtekRTL8111.kext | 可用 |
| Wi-Fi 与蓝牙 | Intel AX211 · OpenIntelWireless / itlwm | 可用 |
| 存储 | PCIe 4.0 NVMe | Windows / macOS 双启动 |
| 键盘与触控板 | ASUF1416 / N-KeyBlocker.kext | 可用；补丁处理重复枚举 |
| 触摸数字键盘 | G533 · AuraPilot | 项目记录可用 |
| 电池 | EC | 可读电量 |
| 雷电 4 DP | USB-C | 待验证 |
| HDMI 与 USB-C DP（100W PD） | RTX 4060 | 依赖实验性 NullMoth 驱动 |

## 键盘背光与 AuraPilot

键盘 LED 背光已成功接入 macOS 的键盘亮度控制。日常调亮或调暗交给 macOS，氛围、灯效和 LED 电源锁管理则交给 [AuraPilot](https://github.com/Mochen-wu/AuraPilot-macOS)，体验类似 Windows 下的 G-Helper 或 Armoury Crate（奥创中心）。这样平时调亮度方便，想换灯效时再打开 AuraPilot 即可。

## 版本与启动参数

- 原版文档记录 Tahoe 26.7.3、OpenCore 0.9.x / 1.0.x、`MacBookPro16,2` 和纯 UEFI 启动。OpenCore 的具体版本以实际使用的 EFI 为准。
- SMBIOS 请自行生成 Serial、MLB 和 ROM。复用他人的值会影响 iMessage、FaceTime 等 Apple 服务。
- 需要启用独显背光调节时，添加 `nvrmacpibl=1`。
- 触控板默认使用中断模式。如遇不稳定，可添加 `-vi2c-force-polling` 切换强制轮询。

## BIOS 与安装前准备

**开机按 `F2` 进 BIOS，按 `Esc` 进启动菜单。** 调整 BIOS 后，先启动一次 Windows，确认原有启动链可以正常工作。

> [!IMPORTANT]
> 安装会影响目标分区。操作前请备份数据和 EFI。Windows 使用 BitLocker 时，修改 Secure Boot 前请妥善保存恢复密钥，或先暂停 BitLocker 保护。

| 设置 | 状态 | 原因 |
| --- | --- | --- |
| VMD | 禁用 | 让 macOS 能识别 NVMe。原版配置使用 AHCI 模式。 |
| Secure Boot | 禁用（`Other OS`） | 允许未签名的 OpenCore 引导。 |
| Above 4G Decoding | 启用 | NullMoth NVIDIA Metal 需要完整的 BAR 映射。 |

原项目记录，相关 Intel ROG 笔记本的固件界面可能没有 Resizable BAR 或 CSM 开关。

## 雷电 4

### 移除弹出标记与 NullMoth 冲突，导致无法开机

macOS 会将雷电上的 Maple Ridge XHCI USB 控制器（`8086:1135`）识别为可弹出的 PCIe 设备。菜单栏会出现两个“弹出”选项，误操作会断开整条雷电链及其 USB 设备。

在雷电链的桥设备上注入 `DeviceProperties`。原项目以 RP25 的 `PciRoot(0x0)/Pci(0x1A,0x0)` 为例，添加数值型 `PCI-Thunderbolt = 1`。控制器随后以 `IOPCITunnelCompatible = Yes` 发布，菜单栏图标消失。原项目用 RTL9210 桥接器实测达到 10 Gbps。

> [!WARNING]
> 该属性与本机的 NullMoth 驱动冲突。根端口的属性会改变 `IOPCIFamily` 对 64 位可预取 MMIO 窗口的分配。在这台独显使用 PCIe x8 的机器上，原项目记录了六次启动循环，均未进入 WindowServer。

```text
NVRM: _sysCreateOs: RM Access Sys Cap creation failed: 0x56
```

需要保留 NullMoth 时，请保留原根端口配置。可用菜单栏管理工具隐藏图标，并通过 Finder 或 `diskutil eject` 弹出磁盘。

### NHI 驱动已成功加载

雷电 NHI 驱动已成功加载。雷电外设能否正常工作仍需实机验证，目前条件不足，先记录到驱动加载成功这一步。

![雷电 NHI 实机截图 1](https://mochen-wu.github.io/G614JVR_G614JVR--Hackintosh/assets/thunderbolt4-1.png)
![雷电 NHI 实机截图 2](https://mochen-wu.github.io/G614JVR_G614JVR--Hackintosh/assets/thunderbolt4-2.png)
![雷电 NHI 实机截图 3](https://mochen-wu.github.io/G614JVR_G614JVR--Hackintosh/assets/thunderbolt4-3.png)

### 雷电栈活了

在 macOS Sequoia 系统下，通过 WorkBuddy AI 在终端检测，确认雷电树是活的（Thunderbolt 总线树完整建立）。前提是必须使用雷电栈版本的 config，并且系统处于 Sequoia；其他系统未测试。

![雷电栈状态检测 1](https://mochen-wu.github.io/G614JVR_G614JVR--Hackintosh/assets/thunderbolt-stack-status.png)
![雷电栈状态检测 2](https://mochen-wu.github.io/G614JVR_G614JVR--Hackintosh/assets/thunderbolt-stack-sequoia.png)

## 实机截图

<div align="center">
  <img src="../%E9%A2%84%E8%A7%88%E5%9B%BE/%E9%A2%84%E8%A7%887.png" width="45%" alt="G614JVR 实机截图 7">
  <img src="../%E9%A2%84%E8%A7%88%E5%9B%BE/%E9%A2%84%E8%A7%881.png" width="45%" alt="G614JVR 实机截图 1">
  <img src="../%E9%A2%84%E8%A7%88%E5%9B%BE/%E9%A2%84%E8%A7%882.png" width="45%" alt="G614JVR 实机截图 2">
  <img src="../%E9%A2%84%E8%A7%88%E5%9B%BE/%E9%A2%84%E8%A7%883.png" width="45%" alt="G614JVR 实机截图 3">
  <img src="../%E9%A2%84%E8%A7%88%E5%9B%BE/%E9%A2%84%E8%A7%884.png" width="45%" alt="G614JVR 实机截图 4">
  <img src="../%E9%A2%84%E8%A7%88%E5%9B%BE/%E9%A2%84%E8%A7%885.png" width="45%" alt="G614JVR 实机截图 5">
  <img src="../%E9%A2%84%E8%A7%88%E5%9B%BE/%E9%A2%84%E8%A7%886.png" width="45%" alt="G614JVR 实机截图 6">
  <img src="../%E9%A2%84%E8%A7%88%E5%9B%BE/%E9%A2%84%E8%A7%888.png" width="45%" alt="G614JVR 实机截图 8">
</div>

## 鸣谢与许可

本项目用于技术研究和学习。请遵守当地法律及相关厂商协议。项目按现状提供，详见[仓库许可证](../LICENSE)。

项目鸣谢

- [OpenCorePkg](https://github.com/acidanthera/OpenCorePkg)
- [OpenIntelWireless](https://github.com/OpenIntelWireless)
- [NullMoth nvidia-macos-driver](https://github.com/nullmoth/nvidia-macos-driver)
- [NullMoth 1401 Toolchain](https://github.com/nullmoth/1401)
- [itlwm](https://github.com/laobamac/itlwm/releases)
- [b00t0x · WhateverXe Series](https://github.com/b00t0x)
- [Mochen-wu · WhateverXe-G614JVR](https://github.com/Mochen-wu/WhateverXe-G614JVR)
- [Mochen-wu · N-key Reset Driver](https://github.com/Mochen-wu/N-key-infinite-enumeration-reset-malfunction)
- [AuraPilot / Mac-asus-numberpad-driver](https://github.com/Mochen-wu/AuraPilot-macOS)
- [asus-linux-drivers asus-numberpad-driver](https://github.com/asus-linux-drivers/asus-numberpad-driver)
- [Dortania OpenCore Guide](https://dortania.github.io/)
- [极光呆呆脑 (bilijp153)](https://github.com/bilijp153)

## S3 真睡眠实测

### 实测结论

2026 年 12 月 5–6 日，BIOS 322。Ubuntu Live 选择 deep 后，内核记录三轮完整的 S3 挂起与恢复。macOS Tahoe 26.7.3（25G342）多次入睡后重新开机，部分复现报 Sleep Wake failure in EFI（0x0000001F）。真正的 macOS S3 恢复仍未修复，根因尚未定位。

### Linux 对照

三轮恢复均记录 Maple Ridge USB 控制器 8086:1135（38:00.0）报 USBSTS 0x401。Linux 驱动重新初始化后正常记录 PM: suspend exit。另有两轮 s2idle 记录，单独作为对照。

### macOS 排查

RTC 写入、RTC IRQ 8、停用 XOSI，以及睡前在系统内移除雷电 NHI 和 xHCI，都未解决问题。雷电控制器物理断电的对照尚未完成。另有两份 IOThunderboltFamily panic 的 Last Sleep 为零，单独记录。

### 原始记录、日志与脚本

- [macOS 睡眠排查原稿](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/assets/s3-sleep/macos-sleep-investigation.txt)
- [1111.txt](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/assets/s3-sleep/linux/1111.txt)
- [linux-s3-20261205-161909-HLfB79.log](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/assets/s3-sleep/linux/linux-s3-20261205-161909-HLfB79.log)
- [linux-s3-test.sh](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/assets/s3-sleep/linux/linux-s3-test.sh)
- [sleep1.log](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/assets/s3-sleep/linux/sleep1.log)
- [txt.txt.sh](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/assets/s3-sleep/linux/txt.txt.sh)

> 该EFI启用的睡眠补丁仅仅是来自于远景论坛的补丁，并未真正解决睡眠，解决的是避免进入睡眠状态导致唤醒又重启、报错。故在此机器上称其为假睡眠。
