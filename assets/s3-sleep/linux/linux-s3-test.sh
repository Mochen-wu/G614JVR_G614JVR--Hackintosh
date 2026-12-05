#!/usr/bin/env bash
set -u
if [[ $EUID -ne 0 ]]; then
    printf 'Run with sudo: sudo bash "%s"\n' "$0" >&2
    exit 1
fi

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P) || exit 1
log=$(mktemp --suffix=.log "$script_dir/linux-s3-$(date +%Y%m%d-%H%M%S)-XXXXXX") || exit 1
printf 'Log: %s\nSave any open work. Press Enter to test deep (S3), then use the power button to wake. Ctrl-C cancels.\n' "$log"
read -r || exit 1
exec >>"$log" 2>&1

show_file() {
    if [[ -r $1 ]]; then
        printf '\n--- %s ---\n' "$1"
        cat -- "$1"
    fi
}

snapshot() {
    printf '\n===== %s %s =====\n' "$1" "$(date -Is)"
    show_file /sys/power/mem_sleep
    show_file /sys/power/pm_wakeup_irq
    show_file /proc/acpi/wakeup
    show_file /sys/kernel/debug/wakeup_sources
    command -v lspci >/dev/null && { lspci -Dnnk; lspci -Dtv; }
    command -v lsusb >/dev/null && { lsusb; lsusb -t; }
    for dev in /sys/bus/pci/devices/*; do
        [[ -r $dev/class && $(<"$dev/class") == 0x0c0330 ]] || continue
        printf '\n--- xHCI %s %s:%s ---\n' "${dev##*/}" "$(<"$dev/vendor")" "$(<"$dev/device")"
        readlink -f -- "$dev"
        show_file "$dev/firmware_node/path"
        for key in power_state power/control power/runtime_status power/wakeup; do
            show_file "$dev/$key"
        done
    done
}

printf 'Started: %s\n' "$(date -Is)"
uname -a
show_file /proc/cmdline
show_file /sys/class/dmi/id/product_name
show_file /sys/class/dmi/id/bios_version
snapshot BEFORE
if [[ ! -r /sys/power/mem_sleep ]] || ! grep -qw deep /sys/power/mem_sleep; then
    printf '\nDeep sleep unavailable. No suspend attempted.\n'
    sync
    exit 1
fi

previous=$(sed -n 's/.*\[\([^]]*\)\].*/\1/p' /sys/power/mem_sleep)
restore_mode() {
    if [[ -n $previous ]]; then
        printf '%s\n' "$previous" > /sys/power/mem_sleep
    fi
    sync
}
trap restore_mode EXIT
if ! printf 'deep\n' > /sys/power/mem_sleep || ! grep -Fq '[deep]' /sys/power/mem_sleep; then
    printf '\nCould not select deep. No suspend attempted.\n'
    exit 1
fi
printf '\n===== REQUESTING DEEP SUSPEND %s =====\n' "$(date -Is)"
show_file /sys/power/mem_sleep
sync
printf 'mem\n' > /sys/power/state
status=$?
printf '\n===== SUSPEND CALL RETURNED %s status=%s =====\n' "$(date -Is)" "$status"
sync
snapshot AFTER
printf '\n===== KERNEL LOG =====\n'
dmesg --color=never
printf '\n===== END %s =====\n' "$(date -Is)"
exit "$status"
