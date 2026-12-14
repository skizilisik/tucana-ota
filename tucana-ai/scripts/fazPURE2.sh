#!/bin/bash
set -e
R=$HOME/rebuild_work
cd "$R"
echo "[1] orijinal imajdan xattr KORUYARAK cikar"
sudo rm -rf system_root_pure2
sudo mkdir -p system_root_pure2
sudo fsck.erofs --xattrs --extract=system_root_pure2 system.img
echo "[2] xattr kontrol"
sudo getfattr -m - -d system_root_pure2/system/framework/services.jar 2>/dev/null | head -4
echo "[3] mkfs"
sudo rm -f system_pure2.img
sudo mkfs.erofs -b 4096 -zlz4 system_pure2.img system_root_pure2 > /tmp/mkfs_pure2.log 2>&1
sudo chown $(id -u):$(id -g) system_pure2.img
ls -la system_pure2.img
echo "[4] D:'ye kopyala"
cp system_pure2.img /mnt/d/MiNote10/OneUI8/rebuild/system_pure2.img
echo DONE_PURE2
