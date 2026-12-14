#!/bin/bash
# G9e: PhotoEditor lib'lerine dogru SELinux etiketi (system_file) + yeniden mkfs
set -e
R=$HOME/rebuild_work
SR=$R/system_root_g9
APP=$SR/system/priv-app/PhotoEditor_AIFull
cd "$R"
echo "[1] SELinux etiketleri system_file yapiliyor"
sudo python3 - <<EOF
import os
base = "$APP"
ctx = b'u:object_r:system_file:s0'
for p in [base] + [os.path.join(r, n) for r, ds, fs in os.walk(base) for n in ds + fs]:
    os.setxattr(p, 'security.selinux', ctx)
print("toplam:", 1 + sum(len(ds) + len(fs) for _, ds, fs in os.walk(base)))
print("ornek:", os.getxattr("$APP/lib/arm64/libPhotoEditorBeauty.so", 'security.selinux'))
EOF
echo "[2] mkfs"
sudo rm -f system_g9.img
sudo mkfs.erofs -b 4096 -zlz4 system_g9.img "$SR" > /tmp/mkfs_g9.log 2>&1
sudo chown $(id -u):$(id -g) system_g9.img
cp system_g9.img /mnt/d/MiNote10/OneUI8/rebuild/system_g9.img
ls -la system_g9.img
echo DONE_G9E
