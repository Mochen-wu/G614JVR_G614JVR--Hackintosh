<div align="center">

# 枪神 8 · Hackintosh 实测档案

**G614JVR · Intel Core i9-14900HX · OpenCore**

**简体中文** · [English](README.en.md)

[项目网站](https://mochen-wu.github.io/G614JVR_G614JVR--Hackintosh/) · [完整技术文档](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/d7e83cc9c06a87cbcf9d9bc95f0f9454f3e076f3/README.md) · [问题反馈](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/issues)

[<img src="%E9%A2%84%E8%A7%88%E5%9B%BE/%E9%A2%84%E8%A7%887.png" width="820" alt="G614JVR 的 macOS 实机截图">](https://mochen-wu.github.io/G614JVR_G614JVR--Hackintosh/#gallery)

</div>

这个项目记录 **华硕 ROG Strix G16 G614JVR（枪神 8）** 在 macOS Sequoia 和 Tahoe 上的 OpenCore 配置、硬件兼容情况和已知问题。

> [!IMPORTANT]
> 安装前请备份数据和 EFI。Windows 启用了 BitLocker 时，请先保存恢复密钥，再修改固件设置。RTX 4060 Metal 驱动及依赖它的外接显示输出仍属实验性方案。

## 硬件兼容性

| 组件 | 硬件或驱动 | 项目记录 |
| --- | --- | --- |
| 处理器 | Intel Core i9-14900HX · Raptor Lake-HX | 可用，使用异构核心补丁 |
| 核显 | Intel UHD · WhateverXe | 项目记录可用 |
| 独显 | NVIDIA RTX 4060 Laptop | NullMoth Metal 实验性支持 |
| 有线与无线 | Realtek RTL8111 · Intel AX211 | 有线、Wi-Fi 和蓝牙可用 |
| 音频与输入 | Realtek HDA · ASUS N-Key | 扬声器、耳机、键盘和触控板可用 |
| HDMI / USB-C DP（100W PD） | RTX 4060 | 依赖实验性 NullMoth 驱动 |
| 雷电 4 DP | USB-C | 显示输出待验证 |

## 下载与安装

| 资源 | 文件 |
| --- | --- |
| Sequoia USB 定制 | [7Z](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/G614JVR%20macOS%20Sequoia%20%20USB%E5%AE%9A%E5%88%B6.7z) |
| Tahoe USB 定制 | [ZIP](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/macOS%20Tahoe%2026%20%20USB%E5%AE%9A%E5%88%B6.zip) |
| Tahoe 雷电 USB 端口定制 | [ZIP](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/win%E4%B8%8B%E5%AE%9A%E5%88%B6%E5%B8%A6%E9%9B%B7%E7%94%B5%E6%8E%A7%E5%88%B6%E5%99%A8%3A%E7%B2%BE%E7%BB%86%E8%AE%BE%E7%BD%AE%E7%AB%AF%E5%8F%A3%E9%80%82%E7%94%A8%E4%BA%8ETahoe.zip) |
| 安卓 USB 热点附件 | [ZIP](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/%E9%BB%91%E6%9E%9C%E5%AE%89%E5%8D%93USB%E7%83%AD%E7%82%B9.zip) |

1. 制作安装介质前，先阅读 [BIOS 和 OpenCore 配置说明](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/d7e83cc9c06a87cbcf9d9bc95f0f9454f3e076f3/README.md)。
2. 选择对应系统的 USB 定制包。计划使用 NullMoth 时，请先查看技术文档中的雷电控制器冲突记录。
3. 登录 Apple 服务前，请自行生成 SMBIOS 标识。

## 鸣谢与许可

感谢 OpenCore、WhateverXe、OpenIntelWireless、NullMoth 项目，以及参与测试和调试的 [极光呆呆脑（bilijp153）](https://github.com/bilijp153)。完整鸣谢见[技术文档](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/d7e83cc9c06a87cbcf9d9bc95f0f9454f3e076f3/README.md)。

[MIT License](LICENSE)
