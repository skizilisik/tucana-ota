#!/bin/bash
# framework.jar yeniden paketle (IMEI_KS_FALLBACK2) + G9 imaji
set -e
T=/tmp/fwj
R=$HOME/rebuild_work
SR=$R/system_root_g9
cd "$T"
echo "[1] classes4.dex yeniden olusturuluyor"
smali a -a 36 smali_classes4 -o classes4_new2.dex 2>&1 | tail -3
ls -la classes4_new2.dex
echo "[2] framework.jar yeniden paketleniyor"
python3 - <<'EOF'
import zipfile, os
src = os.path.expanduser('~/rebuild_work/system_root_g8/system/framework/framework.jar')
out = '/tmp/fwj/framework_patched2.jar'
newdex = open('/tmp/fwj/classes4_new2.dex','rb').read()
zin = zipfile.ZipFile(src,'r')
zout = zipfile.ZipFile(out,'w', allowZip64=True)
for info in zin.infolist():
    data = zin.read(info.filename)
    if info.filename == 'classes4.dex':
        data = newdex
    zout.writestr(info, data)
zout.close(); zin.close()
print('yazildi', out, os.path.getsize(out))
EOF
echo "[3] G9 kok agaci"
cd "$R"
sudo rm -rf "$SR"
sudo cp -a system_root_g8 "$SR"
sudo cp /tmp/fwj/framework_patched2.jar "$SR/system/framework/framework.jar"
sudo chown root:root "$SR/system/framework/framework.jar"
sudo chmod 644 "$SR/system/framework/framework.jar"
ls -la "$SR/system/framework/framework.jar"
echo "[4] mkfs"
sudo rm -f system_g9.img
sudo mkfs.erofs -b 4096 -zlz4 system_g9.img "$SR" > /tmp/mkfs_g9.log 2>&1
sudo chown $(id -u):$(id -g) system_g9.img
cp system_g9.img /mnt/d/MiNote10/OneUI8/rebuild/system_g9.img
ls -la system_g9.img
echo DONE_G9
