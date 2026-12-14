#!/bin/bash
# G4: G3 + APatch native libs (/system/lib64) + SmartSuggestions kaldir + services_v3 (appops kalici yama)
set -e
R=$HOME/rebuild_work
SR=$R/system_root_g4
W=/mnt/d/MiNote10/OneUI8
APK=$SR/system/app/APatchManager/APatchManager.apk
cd "$R"
sudo rm -rf "$SR"
sudo cp -a system_root_g3 "$SR"

echo "[1] APatch native libs -> /system/lib64"
TMP=$(mktemp -d)
unzip -o -q "$APK" 'lib/arm64-v8a/*' -d "$TMP"
for so in "$TMP"/lib/arm64-v8a/*.so; do
  n=$(basename "$so")
  sudo cp "$so" "$SR/system/lib64/$n"
  sudo chown root:root "$SR/system/lib64/$n"
  sudo chmod 644 "$SR/system/lib64/$n"
  sudo setfattr -n security.selinux -v "u:object_r:system_lib_file:s0" "$SR/system/lib64/$n" 2>/dev/null || true
  echo "  + $n"
done
rm -rf "$TMP"

echo "[2] SmartSuggestions kaldir (kalici)"
sudo rm -rf "$SR/system/priv-app/SamsungSmartSuggestions"
sudo rm -f "$SR/system/etc/permissions/privapp-permissions-com.samsung.android.smartsuggestions.xml"

echo "[3] services_v3 (appops kalici yama dahil)"
sudo cp "$R/fw/services_v3.jar" "$SR/system/framework/services.jar"
sudo chown root:root "$SR/system/framework/services.jar"
sudo chmod 644 "$SR/system/framework/services.jar"

echo "[4] mkfs"
sudo rm -f system_g4.img
sudo mkfs.erofs -b 4096 -zlz4 system_g4.img "$SR" > /tmp/mkfs_g4.log 2>&1
sudo chown $(id -u):$(id -g) system_g4.img
cp system_g4.img "$W/rebuild/system_g4.img"
ls -la system_g4.img
echo DONE_G4
