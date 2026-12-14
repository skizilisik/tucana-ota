#!/bin/bash
set -e
R=$HOME/rebuild_work
SR=$R/system_root
APK=/mnt/d/MiNote10/OneUI8/01_ROOTLU_BOOT_VE_EKRAN_GORUNTUSU/fix_files/MiRemote.apk
sudo mkdir -p "$SR/system/app/MiRemote"
sudo cp "$APK" "$SR/system/app/MiRemote/MiRemote.apk"
sudo chown -R root:root "$SR/system/app/MiRemote"
sudo chmod 755 "$SR/system/app/MiRemote"
sudo chmod 644 "$SR/system/app/MiRemote/MiRemote.apk"
ls -la "$SR/system/app/MiRemote/"
echo DONE_MIREMOTE
