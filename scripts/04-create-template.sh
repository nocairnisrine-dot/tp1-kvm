#!/usr/bin/env bash
set -e
SRC_DISK="${1:-images/ubuntu-vm01.qcow2}"
TPL_DISK="${2:-templates/ubuntu-template.qcow2}"
cp "$SRC_DISK" "$TPL_DISK"
virt-sysprep -a "$TPL_DISK" --operations machine-id,ssh-hostkeys 2>/dev/null || true
qemu-img info "$TPL_DISK"
