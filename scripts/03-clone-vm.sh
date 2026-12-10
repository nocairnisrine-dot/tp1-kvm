#!/usr/bin/env bash
set -e
SRC_VM="${1:-rocky-vm01}"
DST_VM="${2:-rocky-vm02}"
DST_DISK="${3:-images/rocky-vm02.qcow2}"
virt-clone --original "$SRC_VM" --name "$DST_VM" --file "$DST_DISK"
