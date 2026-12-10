#!/usr/bin/env bash
set -e
VM_NAME="${1:-ubuntu-vm01}"
DISK_PATH="${2:-images/ubuntu-vm01.qcow2}"
ISO_PATH="${3:-iso/ubuntu-24.04-live-server-amd64.iso}"
echo "Création VM: $VM_NAME | Disque: $DISK_PATH | ISO: $ISO_PATH"
virt-install --name "$VM_NAME" --memory 2048 --vcpus 2 \
  --disk path="$DISK_PATH",format=qcow2 \
  --cdrom "$ISO_PATH" --os-variant ubuntu24.04 --network network=default --noautoconsole
