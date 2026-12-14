#!/bin/bash
set -e
R=$HOME/rebuild_work
cd "$R"
echo "[1] kopya + sadece services.jar kalacak sekilde temizle"
sudo rm -rf system_root_sv
sudo cp -a system_root_clean system_root_sv
sudo rm -rf system_root_sv/system/priv-app/SmartCapture
sudo rm -f  system_root_sv/system/etc/permissions/privapp-permissions-com.samsung.android.app.smartcapture.xml
sudo rm -rf system_root_sv/system/app/APatchManager system_root_sv/system/app/MiRemote system_root_sv/system/app/IntegrityChecker
echo "[2] mkfs"
sudo rm -f system_sv.img
sudo mkfs.erofs -b 4096 -zlz4 system_sv.img system_root_sv > /tmp/mkfs_sv.log 2>&1
sudo chown $(id -u):$(id -g) system_sv.img
ls -la system_sv.img
echo "[3] sdat"
rm -f system_sv.sparse.img
img2simg system_sv.img system_sv.sparse.img
rm -rf sdat_sv && mkdir -p sdat_sv
python3 /mnt/d/MiNote10/OneUI8/rebuild/img2sdat/img2sdat.py system_sv.sparse.img -o sdat_sv -v 4 -p system 2>&1 | tail -2
echo DONE_SV_IMAGE
