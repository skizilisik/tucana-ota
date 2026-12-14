#!/bin/bash
# G8b: system_root_g8 uzerinde locale duzeltmesi + yeniden mkfs
set -e
R=$HOME/rebuild_work
SR=$R/system_root_g8
cd "$R"
J="$SR/system/etc/convert_locale_data.json"
echo "[1] convert_locale_data.json: spanish_latin -> tr-TR"
sudo grep -n 'spanish_latin' "$J"
sudo sed -i 's/"spanish_latin" : "es-US"/"spanish_latin" : "tr-TR"/' "$J"
sudo grep -n 'spanish_latin' "$J"
echo "[2] mkfs"
sudo rm -f system_g8.img
sudo mkfs.erofs -b 4096 -zlz4 system_g8.img "$SR" > /tmp/mkfs_g8.log 2>&1
sudo chown $(id -u):$(id -g) system_g8.img
cp system_g8.img /mnt/d/MiNote10/OneUI8/rebuild/system_g8.img
ls -la system_g8.img
echo DONE_G8B
