#!/bin/bash
set -e
FW=$HOME/rebuild_work/fw
cd "$FW"
echo "[1] classes2.dex yeniden olusturuluyor (isSecureLocked + ASKS bypass)"
smali a smali2 -o dex/classes2_new.dex 2>&1 | tail -3
ls -la dex/classes2_new.dex
echo "[2] services.jar yeniden paketleniyor"
python3 - <<'EOF'
import zipfile, os
src = os.path.expanduser('~/rebuild_work/system_root_good/system/framework/services.jar')
out = os.path.expanduser('~/rebuild_work/fw/services_v2.jar')
newdex = open(os.path.expanduser('~/rebuild_work/fw/dex/classes2_new.dex'),'rb').read()
zin = zipfile.ZipFile(src,'r')
zout = zipfile.ZipFile(out,'w', allowZip64=True)
for info in zin.infolist():
    data = zin.read(info.filename)
    if info.filename == 'classes2.dex':
        data = newdex
    zout.writestr(info, data)
zout.close(); zin.close()
print('yazildi', out, os.path.getsize(out))
EOF
