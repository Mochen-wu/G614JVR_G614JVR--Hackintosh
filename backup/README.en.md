# G614JVR · Technical archive

[简体中文](README.md) · **English** · [Project README](../README.en.md) · [Original snapshot](README.original.md)

## Overview

This OpenCore EFI targets the **ASUS ROG Strix G16 G614JVR** with Intel Raptor Lake-HX (Core i9-14900HX). The original notes cover macOS Sequoia 15.8 through Tahoe 26.7.3 in pure UEFI mode.

The initial EFI was generated with the NullMoth `1401` Windows tool and refined with [bilijp153](https://github.com/bilijp153).

> [!NOTE]
> The community-maintained NVIDIA Metal driver for the RTX 4060 is experimental, and stability is unconfirmed. A Thunderbolt 4 AMD eGPU remains an untested possibility because the original project lacked the hardware to test it.

## Hardware compatibility

| Component | Hardware / driver | Status |
| --- | --- | --- |
| Motherboard | G614JVR · HM770 | Working |
| CPU | i9-14900HX · 8P + 16E / 32 threads | Requires hybrid core patches |
| Memory | DDR5 | Working; configuration depends on SKU |
| iGPU | Intel UHD · WhateverXe | Reported working |
| dGPU | RTX 4060 Laptop · NullMoth Metal v3.1 | Experimental |
| Audio | Realtek HDA | Speakers and headphones; layouts 21, 22, 28, 66, 99 |
| Ethernet | RTL8111 · RealtekRTL8111.kext | Working |
| Wi-Fi and Bluetooth | Intel AX211 · OpenIntelWireless / itlwm | Working |
| Storage | PCIe 4.0 NVMe | Windows / macOS dual boot |
| Keyboard and trackpad | ASUF1416 / N-KeyBlocker.kext | Working; patch addresses repeated enumeration |
| Touch NumberPad | G533 · AuraPilot | Reported working |
| Battery | EC | Battery readings available |
| Thunderbolt 4 DP | USB-C | Unverified |
| HDMI and USB-C DP (100W PD) | RTX 4060 | Requires experimental NullMoth driver |

## Keyboard backlight and AuraPilot

The keyboard LED backlight now works with macOS’s built-in keyboard brightness controls. Use macOS to brighten or dim the keyboard, and use [AuraPilot](https://github.com/Mochen-wu/AuraPilot-macOS) to customize ambient lighting and effects or manage the LED power lock, similar to G-Helper or Armoury Crate on Windows. This keeps everyday brightness adjustments in macOS and puts lighting customization in AuraPilot.

## Versions and boot arguments

- The original notes list Tahoe 26.7.3, OpenCore 0.9.x / 1.0.x, `MacBookPro16,2`, and pure UEFI. Check the EFI you are using for the exact OpenCore version.
- Generate your own SMBIOS Serial, MLB, and ROM values. Reusing someone else’s values can disrupt iMessage, FaceTime, and other Apple services.
- Add `nvrmacpibl=1` if you need discrete GPU backlight control.
- The trackpad uses interrupt mode by default. If it becomes unstable, add `-vi2c-force-polling` to force polling.

## BIOS and pre-installation checks

**Press `F2` at power-on for BIOS or `Esc` for the boot menu.** After changing BIOS settings, boot Windows once to verify the existing boot chain.

> [!IMPORTANT]
> Installation affects the target partition. Back up your data and EFI first. If Windows uses BitLocker, save the recovery key or suspend BitLocker before changing Secure Boot.

| Setting | State | Reason |
| --- | --- | --- |
| VMD | Disabled | Lets macOS enumerate NVMe. The original configuration uses AHCI mode. |
| Secure Boot | Disabled (`Other OS`) | Allows unsigned OpenCore to boot. |
| Above 4G Decoding | Enabled | NullMoth NVIDIA Metal needs complete BAR mapping. |

The original project notes that firmware on the relevant Intel ROG laptops may omit controls for Resizable BAR and CSM.

## Thunderbolt 4

### Removing the ejectable flag prevents booting with NullMoth

macOS treats the Maple Ridge XHCI USB controller (`8086:1135`) on the Thunderbolt chain as an ejectable PCIe device. The menu-bar item offers two Eject entries. Using it disconnects the entire Thunderbolt chain and its USB devices.

Add a `DeviceProperties` entry to a bridge on the Thunderbolt chain. The original example uses RP25 at `PciRoot(0x0)/Pci(0x1A,0x0)` with the numeric property `PCI-Thunderbolt = 1`. The controller is then published as `IOPCITunnelCompatible = Yes`, and the menu item disappears. The original project verified 10 Gbps using an RTL9210 bridge.

> [!WARNING]
> This property conflicts with NullMoth on this machine. Setting it on the root port changes how `IOPCIFamily` allocates 64-bit prefetchable MMIO windows. On this machine with a PCIe x8 dGPU, the original project recorded six boot loops without reaching WindowServer.

```text
NVRM: _sysCreateOs: RM Access Sys Cap creation failed: 0x56
```

To keep NullMoth working, keep the original root-port settings. A menu-bar manager can hide the icon. Use Finder or `diskutil eject` to eject drives.

### NHI driver loaded

The Thunderbolt NHI driver loaded successfully. Thunderbolt peripherals still need to be tested on real hardware. Testing is limited by the equipment currently available, so this is the extent of the current verification.

![Thunderbolt NHI screenshot 1](https://mochen-wu.github.io/G614JVR_G614JVR--Hackintosh/assets/thunderbolt4-1.png)
![Thunderbolt NHI screenshot 2](https://mochen-wu.github.io/G614JVR_G614JVR--Hackintosh/assets/thunderbolt4-2.png)
![Thunderbolt NHI screenshot 3](https://mochen-wu.github.io/G614JVR_G614JVR--Hackintosh/assets/thunderbolt4-3.png)

### Thunderbolt stack is alive

Under macOS Sequoia, terminal checks run through WorkBuddy AI confirmed that the Thunderbolt tree is alive (the full Thunderbolt bus tree is built). This requires the Thunderbolt-stack version of the config and a Sequoia system; other systems have not been tested.

![Thunderbolt stack status 1](https://mochen-wu.github.io/G614JVR_G614JVR--Hackintosh/assets/thunderbolt-stack-status.png)
![Thunderbolt stack status 2](https://mochen-wu.github.io/G614JVR_G614JVR--Hackintosh/assets/thunderbolt-stack-sequoia.png)

## Screenshots

<div align="center">
  <img src="../%E9%A2%84%E8%A7%88%E5%9B%BE/%E9%A2%84%E8%A7%887.png" width="45%" alt="G614JVR screenshot 7">
  <img src="../%E9%A2%84%E8%A7%88%E5%9B%BE/%E9%A2%84%E8%A7%881.png" width="45%" alt="G614JVR screenshot 1">
  <img src="../%E9%A2%84%E8%A7%88%E5%9B%BE/%E9%A2%84%E8%A7%882.png" width="45%" alt="G614JVR screenshot 2">
  <img src="../%E9%A2%84%E8%A7%88%E5%9B%BE/%E9%A2%84%E8%A7%883.png" width="45%" alt="G614JVR screenshot 3">
  <img src="../%E9%A2%84%E8%A7%88%E5%9B%BE/%E9%A2%84%E8%A7%884.png" width="45%" alt="G614JVR screenshot 4">
  <img src="../%E9%A2%84%E8%A7%88%E5%9B%BE/%E9%A2%84%E8%A7%885.png" width="45%" alt="G614JVR screenshot 5">
  <img src="../%E9%A2%84%E8%A7%88%E5%9B%BE/%E9%A2%84%E8%A7%886.png" width="45%" alt="G614JVR screenshot 6">
  <img src="../%E9%A2%84%E8%A7%88%E5%9B%BE/%E9%A2%84%E8%A7%888.png" width="45%" alt="G614JVR screenshot 8">
</div>

## Credits and license

For technical research and education. Follow local laws and the relevant vendor agreements. This project is provided without warranty. See the [repository license](../LICENSE).

Project credits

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

## S3 sleep testing

### Results

December 5–6, 2026, BIOS 322. Ubuntu Live in deep mode logged three complete S3 suspend and resume cycles. macOS Tahoe 26.7.3 (25G342) repeatedly rebooted after sleep, with some runs reporting Sleep Wake failure in EFI (0x0000001F). Genuine macOS S3 resume remains unresolved and the root cause is unknown.

### Linux comparison

On all three resumes, the Maple Ridge USB controller 8086:1135 (38:00.0) reported USBSTS 0x401. The Linux driver reinitialized it and logged PM: suspend exit. Two s2idle cycles were recorded separately.

### macOS troubleshooting

RTC writes, RTC IRQ 8, disabling XOSI, and removing the Thunderbolt NHI and xHCI from macOS before sleep did not fix the issue. A comparison with the Thunderbolt controller physically powered off is still pending. Two IOThunderboltFamily panics reported Last Sleep as zero and were recorded separately.

### Original notes, logs, and scripts

- [macOS investigation notes](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/assets/s3-sleep/macos-sleep-investigation.txt)
- [1111.txt](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/assets/s3-sleep/linux/1111.txt)
- [linux-s3-20261205-161909-HLfB79.log](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/assets/s3-sleep/linux/linux-s3-20261205-161909-HLfB79.log)
- [linux-s3-test.sh](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/assets/s3-sleep/linux/linux-s3-test.sh)
- [sleep1.log](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/assets/s3-sleep/linux/sleep1.log)
- [txt.txt.sh](https://github.com/Mochen-wu/G614JVR_G614JVR--Hackintosh/blob/main/assets/s3-sleep/linux/txt.txt.sh)

> The EFI sleep patch comes from the PCBETA forum. It avoids entering sleep and triggering a reboot and error on wake. It does not restore real sleep and is referred to as fake sleep on this machine.
