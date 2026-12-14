#!/bin/bash
set -e
T=/tmp/fwj
SR=$HOME/rebuild_work/system_root_g6
cd "$T"
echo "[1] classes4.dex yeniden olusturuluyor"
smali a smali_classes4 -o classes4_new.dex 2>&1 | tail -3
ls -la classes4_new.dex
echo "[2] framework.jar yeniden paketleniyor"
python3 - <<'EOF'
import zipfile, os
src = os.path.expanduser('~/rebuild_work/system_root_g6/system/framework/framework.jar')
out = '/tmp/fwj/framework_patched.jar'
newdex = open('/tmp/fwj/classes4_new.dex','rb').read()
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
