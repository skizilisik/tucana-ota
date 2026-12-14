#!/bin/bash
# G9c: PhotoEditor_AIFull -> S22 varyanti (AI etkin, 372103100) + yeniden mkfs
set -e
R=$HOME/rebuild_work
SR=$R/system_root_g9
A="$SR/system/priv-app/PhotoEditor_AIFull/PhotoEditor_AIFull.apk"
cd "$R"
echo "[1] PhotoEditor APK degistiriliyor"
sudo cp /mnt/c/Users/i5/AppData/Local/Temp/opencode/photoretouching_s22.apk "$A"
sudo chown root:root "$A"
sudo chmod 644 "$A"
ls -la "$A"
echo "[2] mkfs"
sudo rm -f system_g9.img
sudo mkfs.erofs -b 4096 -zlz4 system_g9.img "$SR" > /tmp/mkfs_g9.log 2>&1
sudo chown $(id -u):$(id -g) system_g9.img
cp system_g9.img /mnt/d/MiNote10/OneUI8/rebuild/system_g9.img
ls -la system_g9.img
echo DONE_G9C
