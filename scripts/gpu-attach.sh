#!/bin/bash

> /etc/modprobe.d/vfio.conf
> /sys/bus/pci/devices/0000:01:00.0/driver_override
> /sys/bus/pci/devices/0000:01:00.1/driver_override

mkinitcpio -p linux-zen

modprobe -rf vfio_pci
modprobe -rf vfio_iommu_type1
modprobe -rf vfio

virsh nodedev-reattach pci_0000_01_00_0
virsh nodedev-reattach pci_0000_01_00_1

modprobe -i nvidia_uvm
modprobe -i nvidia_drm
modprobe -i nvidia_modeset
modprobe -i nvidia
modprobe -i snd-hda-intel

systemctl start optimus-manager.service
systemctl restart display-manager.service

