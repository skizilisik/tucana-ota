#!/bin/bash
# G7: G6 + yamali framework.jar (IMEI slot fallback)
set -e
R=$HOME/rebuild_work
SR=$R/system_root_g7
cd "$R"
sudo rm -rf "$SR"
sudo cp -a system_root_g6 "$SR"
echo "[1] framework.jar yamali surumle degistir"
sudo cp /tmp/fwj/framework_patched.jar "$SR/system/framework/framework.jar"
sudo chown root:root "$SR/system/framework/framework.jar"
sudo chmod 644 "$SR/system/framework/framework.jar"
echo "[2] mkfs"
sudo rm -f system_g7.img
sudo mkfs.erofs -b 4096 -zlz4 system_g7.img "$SR" > /tmp/mkfs_g7.log 2>&1
sudo chown $(id -u):$(id -g) system_g7.img
cp system_g7.img /mnt/d/MiNote10/OneUI8/rebuild/system_g7.img
ls -la system_g7.img
echo DONE_G7
