#!/bin/bash

qemu-system-x86_64 \
-accel kvm \
-boot order=d \
-drive file=disk.qcow2,format=qcow2,if=virtio \
-smp cores=3,threads=2 \
-m 8G \
-audiodev pipewire,id=snd0 \
-device ich9-intel-hda \
-device hda-output,audiodev=snd0 \
-device virtio-vga-gl \
-display gtk,gl=on,grab-on-hover=on \
-nic user,hostfwd=tcp:127.0.0.1:8001-:8000

### virtiofs stuff
#-object memory-backend-memfd,id=mem,size=8G,share=on \
#-numa node,memdev=mem \
#-chardev socket,id=char0,path=/tmp/vm-share.sock \
#-device vhost-user-fs-pci,chardev=char0,tag=hostshare
