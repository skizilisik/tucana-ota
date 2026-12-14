#!/bin/bash
# G10: sistem agacindaki son degisikliklerle (APatch ilk-acilis kurucusu) yeni imaj
set -e
R=$HOME/rebuild_work
SR=$R/system_root_g9
cd "$R"
echo "[1] damga"
bash /mnt/d/MiNote10/OneUI8/build_tools/stamp_build.sh G10 "$SR"
echo "[2] mkfs"
sudo rm -f system_g10.img
sudo mkfs.erofs -b 4096 -zlz4 system_g10.img "$SR" > /tmp/mkfs_g10.log 2>&1
sudo chown $(id -u):$(id -g) system_g10.img
cp system_g10.img /mnt/d/MiNote10/OneUI8/rebuild/system_g10.img
ls -la system_g10.img
echo DONE_G10
