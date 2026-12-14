#!/bin/bash
set -e
R=$HOME/rebuild_work
SR=$R/system_root_clean
W=/mnt/d/MiNote10/OneUI8

echo "[1] services.jar (ekran goruntusu yamasi)"
sudo cp "$R/fw/services_patched.jar" "$SR/system/framework/services.jar"
sudo chown root:root "$SR/system/framework/services.jar"
sudo chmod 644 "$SR/system/framework/services.jar"

echo "[2] SmartCapture (patched) + izinler"
sudo mkdir -p "$SR/system/priv-app/SmartCapture"
sudo cp "$W/01_ROOTLU_BOOT_VE_EKRAN_GORUNTUSU/SmartCapture_patched_FINAL.apk" "$SR/system/priv-app/SmartCapture/SmartCapture.apk"
sudo cp "$W/_privapp_smartcapture.xml" "$SR/system/etc/permissions/privapp-permissions-com.samsung.android.app.smartcapture.xml"
sudo chown -R root:root "$SR/system/priv-app/SmartCapture" "$SR/system/etc/permissions/privapp-permissions-com.samsung.android.app.smartcapture.xml"
sudo chmod 755 "$SR/system/priv-app/SmartCapture"; sudo chmod 644 "$SR/system/priv-app/SmartCapture/SmartCapture.apk" "$SR/system/etc/permissions/privapp-permissions-com.samsung.android.app.smartcapture.xml"

echo "[3] APatch Manager"
sudo mkdir -p "$SR/system/app/APatchManager"
sudo cp "$W/01_ROOTLU_BOOT_VE_EKRAN_GORUNTUSU/fix_files/APatchManager.apk" "$SR/system/app/APatchManager/APatchManager.apk"
sudo chown -R root:root "$SR/system/app/APatchManager"; sudo chmod 755 "$SR/system/app/APatchManager"; sudo chmod 644 "$SR/system/app/APatchManager/APatchManager.apk"

echo "[4] MiRemote"
sudo mkdir -p "$SR/system/app/MiRemote"
sudo cp "$W/01_ROOTLU_BOOT_VE_EKRAN_GORUNTUSU/fix_files/MiRemote.apk" "$SR/system/app/MiRemote/MiRemote.apk"
sudo chown -R root:root "$SR/system/app/MiRemote"; sudo chmod 755 "$SR/system/app/MiRemote"; sudo chmod 644 "$SR/system/app/MiRemote/MiRemote.apk"

echo "[5] Integrity Checker (split)"
sudo mkdir -p "$SR/system/app/IntegrityChecker"
for f in base.apk split_config.ar.apk split_config.tr.apk split_config.xxhdpi.apk; do
  sudo cp "$W/ai/integritychecker/$f" "$SR/system/app/IntegrityChecker/$f"
done
sudo chown -R root:root "$SR/system/app/IntegrityChecker"; sudo chmod 755 "$SR/system/app/IntegrityChecker"; sudo chmod 644 "$SR/system/app/IntegrityChecker"/*.apk

echo "[6] kontrol"
sudo ls "$SR/system/priv-app/" | grep -iE 'SmartCapture' || true
sudo ls "$SR/system/app/" | grep -iE 'APatch|MiRemote|Integrity' || true
sudo ls -la "$SR/system/framework/services.jar"
echo DONE_C_INJECT
