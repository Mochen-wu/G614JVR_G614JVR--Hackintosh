#!/bin/bash
# 黑苹果参考：Linux 睡眠/唤醒完整日志采集
OUT="$HOME/Desktop/sleep-report-$(date +%Y%m%d-%H%M%S).txt"

{
echo "===== 系统基础信息 ====="
date
uname -a
cat /etc/os-release

echo -e "\n===== 支持的睡眠状态 ====="
cat /sys/power/mem_sleep
cat /sys/power/state

echo -e "\n===== ACPI 唤醒设备表 ====="
cat /proc/acpi/wakeup

echo -e "\n===== wakeup_sources（唤醒源统计） ====="
cat /sys/kernel/debug/wakeup_sources 2>/dev/null || echo "需要 root"

echo -e "\n===== 当前内核 PM 相关日志（本次启动） ====="
journalctl -b -k --no-pager | grep -iE 'suspend|resume|sleep|wake|acpi|pm:'

echo -e "\n===== 上一次启动（含上次睡眠失败） ====="
journalctl -b -1 --no-pager | grep -iE 'suspend|resume|sleep|wake|acpi|pm:'

echo -e "\n===== dmesg 内核环形缓冲 ====="
dmesg | grep -iE 'suspend|resume|s2idle|wakeup|acpi|nvme|usb|thunderbolt|pci'

echo -e "\n===== systemd 睡眠服务日志 ====="
journalctl -u systemd-suspend.service -u systemd-logind -u upower -b --no-pager

echo -e "\n===== PCI 设备列表 ====="
lspci -nnk

echo -e "\n===== USB 设备列表 ====="
lsusb

echo -e "\n===== NVMe 设备 ====="
lsblk -o NAME,SIZE,MODEL,SERIAL,MOUNTPOINT
sudo nvme list 2>/dev/null || echo "nvme-cli 未安装"

echo -e "\n===== powertop 唤醒统计（可选） ====="
which powertop >/dev/null && sudo powertop --html="$HOME/Desktop/powertop.html" || echo "powertop 未安装"

echo -e "\n===== 备注 ====="
echo "Linux 仅作 ACPI / 硬件唤醒源参考；macOS 睡眠栈独立，不能直接套用。"
} | sudo tee "$OUT"

echo "完成：$OUT"

