#!/bin/bash
# G9b: G9 + dil duzeltmesi (CSC spanish_latin -> tr-TR) + derleme damgasi + yeniden mkfs
set -e
R=$HOME/rebuild_work
SR=$R/system_root_g9
cd "$R"
J="$SR/system/etc/convert_locale_data.json"
echo "[1] convert_locale_data.json: spanish_latin -> tr-TR"
sudo grep -n 'spanish_latin' "$J"
sudo sed -i 's/"spanish_latin" : "es-US"/"spanish_latin" : "tr-TR"/' "$J"
sudo grep -n 'spanish_latin' "$J"
echo "[2] derleme damgasi"
bash /mnt/d/MiNote10/OneUI8/build_tools/stamp_build.sh G9 "$SR"
echo "[3] mkfs"
sudo rm -f system_g9.img
sudo mkfs.erofs -b 4096 -zlz4 system_g9.img "$SR" > /tmp/mkfs_g9.log 2>&1
sudo chown $(id -u):$(id -g) system_g9.img
cp system_g9.img /mnt/d/MiNote10/OneUI8/rebuild/system_g9.img
ls -la system_g9.img
echo DONE_G9B
