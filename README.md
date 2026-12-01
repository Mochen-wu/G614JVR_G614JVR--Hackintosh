# 枪神 8 · Hackintosh 实测档案

**ASUS ROG Strix G16 G614JVR · Intel Core i9-14900HX · OpenCore**

[项目网站](https://mochen-wu.github.io/G614JVR_G614JVR--Hackintosh/) · [网站源码](docs/) · [原始技术文档](backup/README.md) · [问题反馈](../../issues)

![G614JVR macOS 实机截图](预览图/预览1.png)

## 兼容速览

| 项目 | 仓库记录 |
| --- | --- |
| macOS | Sequoia 与 Tahoe |
| Intel UHD | 通过 WhateverXe 适配 |
| RTX 4060 Laptop | NullMoth Metal 实验性支持 |
| HDMI、USB-C DP（100W PD） | 经 RTX 4060 输出，依赖实验性驱动 |
| 雷电 4 DP | 待验证 |

## 键盘背光与 AuraPilot

键盘 LED 背光已成功接入 macOS 的键盘亮度控制。日常调亮或调暗交给 macOS，氛围、灯效和 LED 电源锁管理则交给 [AuraPilot](https://github.com/Mochen-wu/AuraPilot-macOS)，体验类似 Windows 下的 G-Helper 或 Armoury Crate（奥创中心）。这样平时调亮度方便，想换灯效时再打开 AuraPilot 即可。

## 项目资源

- [Sequoia USB 定制](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/G614JVR%20macOS%20Sequoia%20%20USB%E5%AE%9A%E5%88%B6.7z)
- [Tahoe USB 定制](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/macOS%20Tahoe%2026%20%20USB%E5%AE%9A%E5%88%B6.zip)
- [Tahoe 雷电端口定制](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/win%E4%B8%8B%E5%AE%9A%E5%88%B6%E5%B8%A6%E9%9B%B7%E7%94%B5%E6%8E%A7%E5%88%B6%E5%99%A8%3A%E7%B2%BE%E7%BB%86%E8%AE%BE%E7%BD%AE%E7%AB%AF%E5%8F%A3%E9%80%82%E7%94%A8%E4%BA%8ETahoe.zip)
- [安卓 USB 热点附件](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/%E9%BB%91%E6%9E%9C%E5%AE%89%E5%8D%93USB%E7%83%AD%E7%82%B9.zip)

安装前请阅读[原始技术文档](backup/README.md)中的 BIOS、双系统和雷电控制器说明。完整硬件记录和项目鸣谢也在原始文档中。

[MIT License](LICENSE)
