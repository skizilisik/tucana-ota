#!/bin/bash
set -e
R=$HOME/rebuild_work
SR=$R/system_root
echo "[1] SmartCapture patched APK -> system/priv-app"
sudo mkdir -p "$SR/system/priv-app/SmartCapture"
sudo cp /mnt/d/MiNote10/OneUI8/01_ROOTLU_BOOT_VE_EKRAN_GORUNTUSU/SmartCapture_patched_FINAL.apk "$SR/system/priv-app/SmartCapture/SmartCapture.apk"
sudo chown -R root:root "$SR/system/priv-app/SmartCapture"
sudo chmod 755 "$SR/system/priv-app/SmartCapture"
sudo chmod 644 "$SR/system/priv-app/SmartCapture/SmartCapture.apk"
echo "[2] privapp izinleri"
sudo cp /mnt/d/MiNote10/OneUI8/_privapp_smartcapture.xml "$SR/system/etc/permissions/privapp-permissions-com.samsung.android.app.smartcapture.xml"
sudo chown root:root "$SR/system/etc/permissions/privapp-permissions-com.samsung.android.app.smartcapture.xml"
sudo chmod 644 "$SR/system/etc/permissions/privapp-permissions-com.samsung.android.app.smartcapture.xml"
ls -la "$SR/system/priv-app/SmartCapture/" "$SR/system/etc/permissions/privapp-permissions-com.samsung.android.app.smartcapture.xml"
echo DONE_SMARTCAPTURE_INJECT
