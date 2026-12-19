# ROG Strix G16 G614JVR (枪神8) · Hackintosh EFI
**Platform: Raptor Lake-HX | CPU: Intel Core i9-14900HX**

> 🔖 Repository: `G614JVR_G614JVR`
> Target Device: ASUS ROG STRIX G16 G614JVR
> Bootloader: OpenCore (Pure UEFI)
> Host OS Range: macOS Sequoia 15.8 ~ Tahoe 26.7.3

---

## Overview
This EFI is dedicatedly engineered for the ASUS ROG Strix G16 (G614JVR, Gunslinger 8) mobile workstation.
Built upon Raptor Lake-HX architecture, this port leverages community experimental frameworks to bring macOS support to this high-performance gaming laptop.

> 📌 Alternative Exploration:
> Thunderbolt 4 eGPU (AMD) is a theoretically viable route for native Metal acceleration.
> TB4 protocol enjoys relatively mature compatibility under macOS.
> *Note: This workflow remains unvalidated due to lack of physical peripherals, for reference only.*

> ⚠️ NVIDIA Metal Driver Notice (Repeat):
> The bundled NVIDIA Metal stack is experimental, community-maintained, **NOT officially endorsed by Apple**.
> Stability is not guaranteed. Proceed with caution for all test scenarios.

---

## Showcase
<div align="center">
  <img src="预览图/预览7.png" width="45%" >
  <img src="预览图/预览1.png" width="45%" >
  <img src="预览图/预览2.png" width="45%" >
  <img src="预览图/预览3.png" width="45%" >
  <img src="预览图/预览4.png" width="45%" >
  <img src="预览图/预览5.png" width="45%" >
  <img src="预览图/预览6.png" width="45%" >
  <img src="预览图/预览8.png" width="45%" >
</div>

---

## ⚖️ Legal & Compatibility Disclaimer
1. This configuration is **laptop-specific**, not suitable for desktop builds.
2. Initial skeleton generated via NullMoth `1401` Windows utility, iteratively refined & stabilized with collaboration from [极光呆呆脑 (bilijp153)](https://github.com/bilijp153).
3. macOS installation will overwrite target storage partitions. **Full data backup is mandatory before any operation.**
4. On 11th+ Gen Intel ROG notebooks, Resizable BAR / CSM are firmware-hardcoded with no exposed BIOS toggle. Manual intervention is neither required nor available.
5. DGPU backlight control: Append boot arg `nvrmacpibl=1` to activate backlight regulator for discrete GPU; omit otherwise.
6. Trackpad instability mitigation: Native perfect interrupt mode is implemented by default.
Add boot arg ` -vi2c-force-polling` to fall back to forced polling mode on demand.


---

## Hardware Compatibility Matrix
| Component | Specification | Status | Remarks |
| ---- | ---- | ---- | ---- |
| 主板 | 华硕ROG STRIX G16 G614JVR（HM770 PCH） | ✅ 工作 | Raptor Lake-HX SoC |
| CPU | 英特尔酷睿 i9-14900HX（8P+16E，24C/32T） | ✅ 工作 | 需要异构核心补丁 |
| DRAM | 板载 + SODIMM DDR5 | ✅ 工作 | 取决于SKU |
| iGPU | Intel UHD 显卡（Raptor Lake） | ✅ 工作 | 由 WhateverXe、WhateverXe-Graphics 提供技术支持 |
| dGPU | NVIDIA RTX 4060 笔记本电脑 | ⚠️实验性 | NullMoth 金属驱动 v3.1，仅限社区使用 |
| 音频 | Realtek HDA | ✅ 工作 | 支持扬声器 + 耳机输出，布局编号：21,22,28,66,99 |
| 以太网 | Realtek RTL8111 | ✅ 工作 | RealtekRTL8111.kext |
| WLAN | Intel Wi-Fi 6E AX211 | ✅ 工作 | OpenIntelWireless / itlwm |
| 蓝牙 | Intel AX211集成蓝牙 | ✅ 工作 | OpenIntelWireless |
| NVMe 存储 | PCIe4.0 NVMe SSD | ✅ 工作 | 双启动 Windows + macOS |
| 键盘 / 触控板 | ASUF1416 / N-Key | ✅ 工作 | NKeyBlocker.kext 解决了无限枚举故障 |
| 触摸数字键盘 G533 | 内置触摸数字键盘 | ✅ 工作 | AuraPilot 守护进程 / 轻量驱动 |
| 电池 | 内置智能电池 | ✅ 工作 | EC 电池读数 |
| DP（雷电4） | 雷霆4型C型 | ⚠️待定 | 等待Xe驱动成熟或替代解决方案 |
| HDMI | HDMI 视频输出 | ✅ 工作 | 路由RTX4060，由NullMoth驱动控制 |
| DP（100W PD） | Type-C DP + PD 供电 | ✅ 工作 | 路由RTX4060，由NullMoth驱动控制 |


---

## Stack Versioning
| Module | Version & Notes |
| ---- | ---- |
| macOS | Tahoe 26.7.3 |
| Bootloader | OpenCore 0.9.x / 1.0.x (check repo EFI folder) |
| SMBIOS | MacBookPro16,2 |
| Boot Mode | Pure UEFI |

> 🚨 Critical: Regenerate your own Serial, MLB & ROM values for SMBIOS.
> Reusing leaked identifiers will break iMessage, FaceTime & Apple ecosystem services.

---

## BIOS Preconfiguration (Prerequisite)
> BIOS Entry: `F2` on power-on | Boot Menu: `Esc`
> Best Practice: After BIOS modification, boot into Windows once to verify boot chain integrity prior to macOS deployment.

### Mandatory Settings
| Option | Target State | Description |
| ---- | ---- | ---- |
| **VMD (Volume Management Device)** | Disabled | Highest priority. VMD blocks raw NVMe enumeration under macOS; AHCI mode is required. |
| **Secure Boot** | Disabled | Set `Other OS` in Secure Boot OS Type field. Unsigned OpenCore payload will be rejected otherwise. |
| **Above 4G Decoding** | Enabled | Hard requirement of NullMoth NVIDIA Metal driver for complete BAR mapping. |

### Windows BitLocker Warning
If BitLocker encryption is active on your Windows volume, suspend BitLocker or securely store recovery keys **before altering Secure Boot configuration**.
A BIOS configuration change will trigger BitLocker recovery lockout.

---
Hide the Thunderbolt "ejectable" icon via DeviceProperties

Problem
  macOS exposes the Thunderbolt-attached USB controller (Maple Ridge XHCI,
  8086:1135) as an ejectable PCIe device, so the menu bar shows a USB
  controller item with two "Eject" entries. Ejecting it tears down the whole
  Thunderbolt chain — including any USB drive attached to that port.

Fix
  Inject a DeviceProperties entry for the Thunderbolt root port (any path in
  the chain works, e.g. PciRoot(0x0)/Pci(0x1A,0x0) for RP25):

      key   : PCI-Thunderbolt
      type  : Number
      value : 1

  With this set, the downstream device is published as
  IOPCITunnelCompatible = Yes instead of IOPCIEjectable = Yes. The ejectable
  flag is never set, the menu bar item is no longer created, and the port
  still runs at full speed (verified 10 Gbps with an RTL9210 bridge).

Trade-off — mutually exclusive with NullMoth
  PCI-Thunderbolt on the root port changes how IOPCIFamily reserves 64-bit
  prefetchable MMIO windows. On this machine the discrete GPU has only x8
  lanes, and the shifted allocation order makes the NVIDIA driver fail during
  init:

      NVRM: _sysCreateOs: RM Access Sys Cap creation failed: 0x56

  followed by a boot loop with no WindowServer (6 boots recorded, none reaching
  the desktop). Keeping both is therefore not possible today: either the icon
  goes away, or the NVIDIA driver works. Pick one.

Fallback
  If the icon must be hidden while keeping NullMoth, do not touch the root
  port. Use a menu bar manager (Bartender / Ice / Hidden Bar) to hide the item
  instead, or simply eject through Finder / `diskutil eject`.



通过 DeviceProperties 隐藏雷电"可弹出"图标

问题
  挂在雷电口上的 USB 控制器（Maple Ridge XHCI，8086:1135）被 macOS 当成
  可热插拔的 PCIe 设备，菜单栏会多出一个 USB 控制器项，点开是两个"弹出"。
  误点会把整条雷电链拔掉，接在该口的 U 盘也跟着掉线。

做法
  给雷电链上任意一个桥设备注入一条 DeviceProperties（示例为 RP25）：

      键名 : PCI-Thunderbolt
      类型 : Number
      值   : 1

  注入后该控制器会以 IOPCITunnelCompatible = Yes 发布，不再标记
  IOPCIEjectable = Yes，菜单栏那一项就不会生成。通道速度不受影响
  （配 RTL9210 实测 10Gbps 正常）。

弊端：与 NullMoth 二选一
  根端口上的 PCI-Thunderbolt 会改变 IOPCIFamily 对 64 位可预取 MMIO 窗口的
  预留策略。本机独显只有 x8，分配顺序一变，NVIDIA 驱动初始化即失败：

      NVRM: _sysCreateOs: RM Access Sys Cap creation failed: 0x56

  随后进入进不去桌面的重启循环（已记录 6 次启动均无 WindowServer）。
  也就是说两者目前无法共存，要么图标消失，要么显卡可用，只能选一个。

退路
  若要保住 NullMoth，就别动根端口，改用菜单栏管理工具
  （Bartender / Ice / Hidden Bar）把那一项隐藏掉，或拔盘时走
  Finder 的 ⏏ 与 diskutil eject。


## Thunderbolt stack is alive

Under macOS Sequoia, terminal checks run through WorkBuddy AI confirmed that the Thunderbolt tree is alive (the full Thunderbolt bus tree is built). This requires the Thunderbolt-stack version of the config and a Sequoia system; other systems have not been tested.

![Thunderbolt stack status 1](https://mochen-wu.github.io/G614JVR_G614JVR--Hackintosh/assets/thunderbolt-stack-status.png)
![Thunderbolt stack status 2](https://mochen-wu.github.io/G614JVR_G614JVR--Hackintosh/assets/thunderbolt-stack-sequoia.png)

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



---
## Credits & Acknowledgements
- [OpenCorePkg](https://github.com/acidanthera/OpenCorePkg) — The foundation of this bootloader
- [OpenIntelWireless](https://github.com/OpenIntelWireless) — Intel Wi-Fi & Bluetooth stack
- [NullMoth nvidia-macos-driver](https://github.com/nullmoth/nvidia-macos-driver) — Experimental NVIDIA Metal runtime
- [NullMoth 1401 Toolchain](https://github.com/nullmoth/1401) — Initial EFI generation utility
- [itlwm](https://github.com/laobamac/itlwm/releases) — Intel Wi-Fi kernel extension
- [b00t0x · WhateverXe Series](https://github.com/b00t0x) — iGPU acceleration framework
- [Mochen-wu · WhateverXe-G614JVR](https://github.com/Mochen-wu/WhateverXe-G614JVR) — Device-specific WhateverXe fork
- [Mochen-wu · N-key Reset Driver](https://github.com/Mochen-wu/N-key-infinite-enumeration-reset-malfunction) — N-Key enumeration bug fix
- [AuraPilot / Mac-asus-numberpad-driver](https://github.com/Mochen-wu/AuraPilot-macOS) — ASUS AuraPilot daemon / lightweight driver
- [asus-linux-drivers asus-numberpad-driver](https://github.com/asus-linux-drivers/asus-numberpad-driver) — Original numpad research
- [Dortania OpenCore Guide](https://dortania.github.io/) — Industry-standard Hackintosh documentation
- [极光呆呆脑 (bilijp153)](https://github.com/bilijp153) — Testing, tuning & co-development

---

## License & Scope
This repository is built for **technical research and educational purposes only**.
Please comply with local laws and end-user agreements of relevant vendors.
No commercial use, no warranty of any kind.

