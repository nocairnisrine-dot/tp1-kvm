#!/usr/bin/env bash
set -e
SRC_VM="${1:-ubuntu-vm01}"
DST_VM="${2:-ubuntu-vm02}"
DST_DISK="${3:-images/ubuntu-vm02.qcow2}"
virt-clone --original "$SRC_VM" --name "$DST_VM" --file "$DST_DISK"
