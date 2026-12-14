#!/bin/bash
set -e
FW=$HOME/rebuild_work/fw
cd "$FW"
echo "[1] classes.dex yeniden olusturuluyor (appops yamasi)"
smali a smali1 -o dex/classes_new.dex 2>&1 | tail -3
ls -la dex/classes_new.dex
echo "[2] services_v3.jar (her iki dex yamali)"
python3 - <<'EOF'
import zipfile, os
src = os.path.expanduser('~/rebuild_work/system_root_g3/system/framework/services.jar')
out = os.path.expanduser('~/rebuild_work/fw/services_v3.jar')
new1 = open(os.path.expanduser('~/rebuild_work/fw/dex/classes_new.dex'),'rb').read()
new2 = open(os.path.expanduser('~/rebuild_work/fw/dex/classes2_new.dex'),'rb').read()
zin = zipfile.ZipFile(src,'r')
zout = zipfile.ZipFile(out,'w', allowZip64=True)
for info in zin.infolist():
    data = zin.read(info.filename)
    if info.filename == 'classes.dex':
        data = new1
    elif info.filename == 'classes2.dex':
        data = new2
    zout.writestr(info, data)
zout.close(); zin.close()
print('yazildi', out, os.path.getsize(out))
EOF
