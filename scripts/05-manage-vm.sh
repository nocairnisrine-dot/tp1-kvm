#!/usr/bin/env bash
set -e
ACTION="${1:-list}"
VM_NAME="${2:-}"
case "$ACTION" in
  list) virsh list --all ;;
  start) virsh start "$VM_NAME" ;;
  stop) virsh shutdown "$VM_NAME" ;;
  status) virsh dominfo "$VM_NAME" ;;
  *) echo "Usage: $0 {list|start|stop|status} [nom-vm]" ;;
esac
