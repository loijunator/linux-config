#!/bin/bash

echo "options vfio-pci ids=10de:25a2,10de:2291
  softdep nvidia pre: vfio-pci" > /etc/modprobe.d/vfio.conf
echo "vfio-pci" > /sys/bus/pci/devices/0000:01:00.0/driver_override
echo "vfio-pci" > /sys/bus/pci/devices/0000:01:00.1/driver_override

mkinitcpio -p linux-zen

systemctl stop optimus-manager.service
systemctl stop display-manager.service

modprobe -rf nvidia_uvm
modprobe -rf nvidia_drm
modprobe -rf nvidia_modeset
modprobe -rf nvidia

virsh nodedev-detach pci_0000_01_00_0
virsh nodedev-detach pci_0000_01_00_1

modprobe -i vfio_pci
modprobe -i vfio_iommu_type1
modprobe -i vfio

systemctl restart display-manager.service

