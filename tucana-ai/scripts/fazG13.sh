#!/bin/bash
# G13: bloat temizligi (Facebook stub + Tips) + damga + mkfs
set -e
R=$HOME/rebuild_work
SR=$R/system_root_g11
cd "$R"
echo "[1] kaldirma"
sudo rm -rf "$SR/system/preload/Facebook_stub_preload" "$SR/system/preload/Tips"
sudo rm -f "$SR/system/etc/default-permissions/default-permissions-com.samsung.android.app.tips.xml" \
           "$SR/system/etc/permissions/signature-permissions-com.samsung.android.app.tips.xml" \
           "$SR/system/etc/permissions/privapp-permissions-com.samsung.android.app.tips.xml"
ls "$SR/system/preload/" | head
echo "[2] damga"
bash /mnt/d/MiNote10/OneUI8/build_tools/stamp_build.sh G13 "$SR"
echo "[3] mkfs"
sudo rm -f system_g13.img
sudo mkfs.erofs -b 4096 -zlz4 system_g13.img "$SR" > /tmp/mkfs_g13.log 2>&1
sudo chown $(id -u):$(id -g) system_g13.img
cp system_g13.img /mnt/d/MiNote10/OneUI8/rebuild/system_g13.img
ls -la system_g13.img
echo DONE_G13
