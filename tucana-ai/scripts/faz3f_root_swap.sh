#!/bin/bash
set -e
SR=$HOME/rebuild_work/system_root
echo "[1] KernelSU Next APK cikariliyor"
sudo rm -rf "$SR/system/app/KernelSUNext"
echo "[2] APatch Manager ekleniyor"
sudo mkdir -p "$SR/system/app/APatchManager"
sudo cp /mnt/d/MiNote10/OneUI8/01_ROOTLU_BOOT_VE_EKRAN_GORUNTUSU/fix_files/APatchManager.apk "$SR/system/app/APatchManager/APatchManager.apk"
sudo chown -R root:root "$SR/system/app/APatchManager"
sudo chmod 755 "$SR/system/app/APatchManager"
sudo chmod 644 "$SR/system/app/APatchManager/APatchManager.apk"
ls -la "$SR/system/app/APatchManager/"
ls "$SR/system/app/" | grep -iE 'kernelsu|apatch' || true
echo DONE_ROOT_SWAP
