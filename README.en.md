<div align="center">

# ROG Strix G16 · Hackintosh

**G614JVR · Intel Core i9-14900HX · OpenCore**

[简体中文](README.md) · **English**

[Project website](https://mochen-wu.github.io/G614JVR_G614JVR--Hackintosh/en.html) · [Full technical notes](backup/README.en.md) · [Report an issue](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/issues)

[<img src="%E9%A2%84%E8%A7%88%E5%9B%BE/%E9%A2%84%E8%A7%887.png" width="820" alt="macOS running on the G614JVR">](https://mochen-wu.github.io/G614JVR_G614JVR--Hackintosh/en.html#gallery)

</div>

This project documents the OpenCore setup, hardware compatibility, and known issues for the **ASUS ROG Strix G16 G614JVR** on macOS Sequoia and Tahoe.

> [!IMPORTANT]
> Back up your data and EFI before installing. If Windows uses BitLocker, save the recovery key before changing firmware settings. The RTX 4060 Metal driver and the external display outputs that depend on it are experimental.

## Hardware compatibility

| Component | Hardware / driver | Project status |
| --- | --- | --- |
| Processor | Intel Core i9-14900HX · Raptor Lake-HX | Working with hybrid core patches |
| Integrated graphics | Intel UHD · WhateverXe | Reported working |
| Discrete graphics | NVIDIA RTX 4060 Laptop | Experimental NullMoth Metal support |
| Networking | Realtek RTL8111 · Intel AX211 | Ethernet, Wi-Fi, and Bluetooth reported working |
| Audio and input | Realtek HDA · ASUS N-Key | Speakers, headphones, keyboard, and trackpad reported working |
| HDMI / USB-C DP (100W PD) | RTX 4060 | Requires the experimental NullMoth driver |
| Thunderbolt 4 DisplayPort | USB-C | Display output unverified |

## Keyboard backlight and AuraPilot

The keyboard LED backlight now works with macOS’s built-in keyboard brightness controls. Use macOS to brighten or dim the keyboard, and use [AuraPilot](https://github.com/Mochen-wu/AuraPilot-macOS) to customize ambient lighting and effects or manage the LED power lock, similar to G-Helper or Armoury Crate on Windows. This keeps everyday brightness adjustments in macOS and puts lighting customization in AuraPilot.

## Downloads and setup

| Resource | Archive |
| --- | --- |
| Sequoia USB mapping | [7Z](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/G614JVR%20macOS%20Sequoia%20%20USB%E5%AE%9A%E5%88%B6.7z) |
| Tahoe USB mapping | [ZIP](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/macOS%20Tahoe%2026%20%20USB%E5%AE%9A%E5%88%B6.zip) |
| Tahoe Thunderbolt USB port mapping | [ZIP](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/win%E4%B8%8B%E5%AE%9A%E5%88%B6%E5%B8%A6%E9%9B%B7%E7%94%B5%E6%8E%A7%E5%88%B6%E5%99%A8%3A%E7%B2%BE%E7%BB%86%E8%AE%BE%E7%BD%AE%E7%AB%AF%E5%8F%A3%E9%80%82%E7%94%A8%E4%BA%8ETahoe.zip) |
| Android USB tethering add-on | [ZIP](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/%E9%BB%91%E6%9E%9C%E5%AE%89%E5%8D%93USB%E7%83%AD%E7%82%B9.zip) |

1. Read the [BIOS and OpenCore notes](backup/README.en.md) before preparing your installation media.
2. Pick the USB mapping for your macOS version. Review the documented Thunderbolt controller conflict if you plan to use NullMoth.
3. Generate your own SMBIOS identifiers before signing in to Apple services.

## Credits and license

Thanks to the OpenCore, WhateverXe, OpenIntelWireless, and NullMoth projects, and to [bilijp153](https://github.com/bilijp153) for testing and tuning. The [technical notes](backup/README.en.md) contain the full credits.

[MIT License](LICENSE)
