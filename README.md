# TP1 — Virtualisation KVM / libvirt (Rocky Linux)

## Environnement et choix de l'OS
- Hyperviseur et outils : KVM, QEMU (`qemu-img`), `libvirt` (`virsh`, `virt-install`, `virt-clone`, `virt-sysprep`).
- Système invité utilisé : **Rocky Linux** (`rocky9`, `Rocky-9-latest-x86_64-minimal.iso`). Le travail a été réalisé uniquement avec Rocky Linux (sans installation d'Ubuntu).

## Structure
- `images/` : `rocky-vm01.qcow2`, `rocky-vm02.qcow2`
- `templates/` : `rocky-template.qcow2`
- `scripts/` :
  - `01-install-kvm.sh` : vérification KVM / `libvirt`
  - `02-create-vm.sh` : création d'une VM Rocky Linux
  - `03-clone-vm.sh` : clonage d'une VM vers un second disque
  - `04-create-template.sh` : génération et préparation du template (`virt-sysprep`)
  - `05-manage-vm.sh` : gestion (`list`, `start`, `stop`, `status`)
