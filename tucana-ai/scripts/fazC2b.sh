#!/bin/bash
set -e
R=$HOME/rebuild_work
SR=$R/system_root_c2
W=/mnt/d/MiNote10/OneUI8
cd "$R"
echo "[1] xattr koruyarak cikar"
sudo rm -rf "$SR"
sudo mkdir -p "$SR"
sudo fsck.erofs --xattrs --extract="$SR" system.img
echo "[2] services.jar"
sudo cp "$R/fw/services_patched.jar" "$SR/system/framework/services.jar"
echo "[3] SmartCapture"
sudo mkdir -p "$SR/system/priv-app/SmartCapture"
sudo cp "$W/01_ROOTLU_BOOT_VE_EKRAN_GORUNTUSU/SmartCapture_patched_FINAL.apk" "$SR/system/priv-app/SmartCapture/SmartCapture.apk"
sudo cp "$W/_privapp_smartcapture.xml" "$SR/system/etc/permissions/privapp-permissions-com.samsung.android.app.smartcapture.xml"
echo "[4] uygulamalar"
sudo mkdir -p "$SR/system/app/APatchManager" "$SR/system/app/MiRemote" "$SR/system/app/IntegrityChecker"
sudo cp "$W/01_ROOTLU_BOOT_VE_EKRAN_GORUNTUSU/fix_files/APatchManager.apk" "$SR/system/app/APatchManager/APatchManager.apk"
sudo cp "$W/01_ROOTLU_BOOT_VE_EKRAN_GORUNTUSU/fix_files/MiRemote.apk" "$SR/system/app/MiRemote/MiRemote.apk"
for f in base.apk split_config.ar.apk split_config.tr.apk split_config.xxhdpi.apk; do
  sudo cp "$W/ai/integritychecker/$f" "$SR/system/app/IntegrityChecker/$f"
done
echo "[5] izinler (sadece yeni eklenenler)"
sudo chown -R root:root "$SR/system/priv-app/SmartCapture" "$SR/system/app/APatchManager" "$SR/system/app/MiRemote" "$SR/system/app/IntegrityChecker"
sudo chmod 755 "$SR/system/priv-app/SmartCapture" "$SR/system/app/APatchManager" "$SR/system/app/MiRemote" "$SR/system/app/IntegrityChecker"
sudo chmod 644 "$SR/system/priv-app/SmartCapture/SmartCapture.apk" "$SR/system/app/APatchManager/APatchManager.apk" "$SR/system/app/MiRemote/MiRemote.apk" "$SR/system/app/IntegrityChecker"/*.apk "$SR/system/etc/permissions/privapp-permissions-com.samsung.android.app.smartcapture.xml"
sudo chown root:root "$SR/system/framework/services.jar"
sudo chmod 644 "$SR/system/framework/services.jar"
echo "[6] mkfs"
sudo rm -f system_c2.img
sudo mkfs.erofs -b 4096 -zlz4 system_c2.img "$SR" > /tmp/mkfs_c2.log 2>&1
sudo chown $(id -u):$(id -g) system_c2.img
ls -la system_c2.img
echo "[7] D:'ye kopyala"
cp system_c2.img /mnt/d/MiNote10/OneUI8/rebuild/system_c2.img
echo DONE_C2
