#!/bin/bash
# G6: G5 + PhotoEditor_Full kaldir (AIFull aktif), services_v3 (ASKS bypass) zaten icinde
set -e
R=$HOME/rebuild_work
SR=$R/system_root_g6
cd "$R"
sudo rm -rf "$SR"
sudo cp -a system_root_g5 "$SR"
echo "[1] PhotoEditor_Full kaldir"
sudo rm -rf "$SR/system/priv-app/PhotoEditor_Full"
echo "[2] mkfs"
sudo rm -f system_g6.img
sudo mkfs.erofs -b 4096 -zlz4 system_g6.img "$SR" > /tmp/mkfs_g6.log 2>&1
sudo chown $(id -u):$(id -g) system_g6.img
cp system_g6.img /mnt/d/MiNote10/OneUI8/rebuild/system_g6.img
ls -la system_g6.img
echo DONE_G6
