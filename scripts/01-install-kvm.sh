#!/usr/bin/env bash
set -e
echo "=== Vérification KVM / libvirt / QEMU ==="
egrep -c '(vmx|svm)' /proc/cpuinfo || true
virsh list --all
