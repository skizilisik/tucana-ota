#!/bin/bash
# G9f: G9e + APatchManager native lib'leri /system/app/APatchManager/lib/arm64 icine
set -e
R=$HOME/rebuild_work
SR=$R/system_root_g9
APP=$SR/system/app/APatchManager
TMP=/tmp/apm_libs
cd "$R"
echo "[1] APatchManager lib'leri cikariliyor"
rm -rf $TMP && mkdir -p $TMP && cd $TMP
unzip -o -q /mnt/c/Users/i5/AppData/Local/Temp/opencode/APatchManager.apk 'lib/arm64-v8a/*'
ls lib/arm64-v8a
echo "[2] sistem agacina kopyala + etiketle"
cd "$R"
sudo mkdir -p "$APP/lib/arm64"
sudo cp $TMP/lib/arm64-v8a/*.so "$APP/lib/arm64/"
sudo chown -R root:root "$APP/lib"
sudo chmod 755 "$APP/lib" "$APP/lib/arm64" "$APP/lib/arm64"/*.so
sudo python3 - <<EOF
import os
base = "$APP/lib"
ctx = b'u:object_r:system_file:s0'
for p in [base] + [os.path.join(r, n) for r, ds, fs in os.walk(base) for n in ds + fs]:
    os.setxattr(p, 'security.selinux', ctx)
print("etiketlendi:", len([1 for r, ds, fs in os.walk(base) for _ in ds + fs]) + 1)
EOF
echo "[3] mkfs"
sudo rm -f system_g9.img
sudo mkfs.erofs -b 4096 -zlz4 system_g9.img "$SR" > /tmp/mkfs_g9.log 2>&1
sudo chown $(id -u):$(id -g) system_g9.img
cp system_g9.img /mnt/d/MiNote10/OneUI8/rebuild/system_g9.img
ls -la system_g9.img
echo DONE_G9F
