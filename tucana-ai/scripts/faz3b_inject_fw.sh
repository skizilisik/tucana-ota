#!/bin/bash
set -e
R=$HOME/rebuild_work
SR=$R/system_root
echo "[1] services.jar yerlestiriliyor"
sudo cp "$R/fw/services_patched.jar" "$SR/system/framework/services.jar"
sudo chown root:root "$SR/system/framework/services.jar"
sudo chmod 644 "$SR/system/framework/services.jar"
sudo restorecon "$SR/system/framework/services.jar" 2>/dev/null || true
ls -laZ "$SR/system/framework/services.jar" | head -1

echo "[2] KernelSU Next manager ekleniyor"
sudo mkdir -p "$SR/system/app/KernelSUNext"
sudo cp /mnt/d/MiNote10/OneUI8/ai/KernelSU_Next_v3.4.2.apk "$SR/system/app/KernelSUNext/KernelSUNext.apk"
sudo chown -R root:root "$SR/system/app/KernelSUNext"
sudo chmod 755 "$SR/system/app/KernelSUNext"
sudo chmod 644 "$SR/system/app/KernelSUNext/KernelSUNext.apk"
ls -la "$SR/system/app/KernelSUNext/"
echo DONE_FAZ_INJECT
