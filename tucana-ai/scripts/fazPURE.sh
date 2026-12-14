#!/bin/bash
set -e
R=$HOME/rebuild_work
cd "$R"
echo "[1] saf kopya (enjeksiyonsuz)"
sudo rm -rf system_root_pure
sudo mkdir -p system_root_pure
sudo fsck.erofs --extract=system_root_pure system.img
echo "[2] mkfs"
sudo rm -f system_pure.img
sudo mkfs.erofs -b 4096 -zlz4 system_pure.img system_root_pure > /tmp/mkfs_pure.log 2>&1
sudo chown $(id -u):$(id -g) system_pure.img
ls -la system_pure.img
echo "[3] D:'ye kopyala"
cp system_pure.img /mnt/d/MiNote10/OneUI8/rebuild/system_pure.img
ls -la /mnt/d/MiNote10/OneUI8/rebuild/system_pure.img
echo DONE_PURE_REPACK
