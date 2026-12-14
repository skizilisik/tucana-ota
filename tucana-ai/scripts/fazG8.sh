#!/bin/bash
# G8: G7 + N10'un tam libSmartScan kutuphanesi (Galeri T / metin modu)
set -e
R=$HOME/rebuild_work
SR=$R/system_root_g8
cd "$R"
sudo rm -rf "$SR"
sudo cp -a system_root_g7 "$SR"
echo "[1] libSmartScan.camera.samsung.so -> N10 tam surum"
sudo cp /mnt/d/MiNote10/OneUI8/ai/libSmartScan.camera.samsung.n10.so "$SR/system/lib64/libSmartScan.camera.samsung.so"
sudo chown root:root "$SR/system/lib64/libSmartScan.camera.samsung.so"
sudo chmod 644 "$SR/system/lib64/libSmartScan.camera.samsung.so"
ls -la "$SR/system/lib64/libSmartScan.camera.samsung.so"
echo "[2] mkfs"
sudo rm -f system_g8.img
sudo mkfs.erofs -b 4096 -zlz4 system_g8.img "$SR" > /tmp/mkfs_g8.log 2>&1
sudo chown $(id -u):$(id -g) system_g8.img
cp system_g8.img /mnt/d/MiNote10/OneUI8/rebuild/system_g8.img
ls -la system_g8.img
echo DONE_G8
