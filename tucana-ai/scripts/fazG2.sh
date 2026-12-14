#!/bin/bash
# SmartCapture'i N10 surumuyle degistir
set -e
R=$HOME/rebuild_work
SR=$R/system_root_g2
W=/mnt/d/MiNote10/OneUI8
cd "$R"
sudo rm -rf "$SR"
sudo cp -a system_root_good "$SR"
echo "[1] SmartCapture -> N10 6.0.34.1"
sudo cp "$W/ai/n10_smartcapture_6.0.34.1.apk" "$SR/system/priv-app/SmartCapture/SmartCapture.apk"
sudo chown root:root "$SR/system/priv-app/SmartCapture/SmartCapture.apk"
sudo chmod 644 "$SR/system/priv-app/SmartCapture/SmartCapture.apk"
echo "[2] mkfs"
sudo rm -f system_g2.img
sudo mkfs.erofs -b 4096 -zlz4 system_g2.img "$SR" > /tmp/mkfs_g2.log 2>&1
sudo chown $(id -u):$(id -g) system_g2.img
cp system_g2.img "$W/rebuild/system_g2.img"
ls -la system_g2.img
echo DONE_G2
