#!/bin/bash
# G12: G11 + ro.product.locale=tr-TR (temiz kurulumda Turkce ilk acilis)
set -e
R=$HOME/rebuild_work
SR=$R/system_root_g11
cd "$R"
echo "[1] ro.product.locale -> tr-TR"
sudo sed -i 's/^ro\.product\.locale=.*/ro.product.locale=tr-TR/' "$SR/system/build.prop"
sudo grep -n '^ro.product.locale' "$SR/system/build.prop"
echo "[2] damga"
bash /mnt/d/MiNote10/OneUI8/build_tools/stamp_build.sh G12 "$SR"
echo "[3] mkfs"
sudo rm -f system_g12.img
sudo mkfs.erofs -b 4096 -zlz4 system_g12.img "$SR" > /tmp/mkfs_g12.log 2>&1
sudo chown $(id -u):$(id -g) system_g12.img
cp system_g12.img /mnt/d/MiNote10/OneUI8/rebuild/system_g12.img
ls -la system_g12.img
echo DONE_G12
