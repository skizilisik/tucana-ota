#!/usr/bin/env python3
import zipfile, os, sys, shutil, re
from datetime import datetime

W = '/mnt/d/MiNote10/OneUI8'
SRC = os.path.join(W, 'oneui8-tucana-XMF4XXXS1AZK9-202611161431-complete.zip')
STAMP = datetime.now().strftime('%Y%m%d-%H%M')
DST = os.path.join(W, 'oneui8-tucana-AI-XMF4XXXS1AZK9-%s.zip' % STAMP)
R = os.path.expanduser('~/rebuild_work')

new_dat_br = os.path.join(R, 'sdat_final/system.new.dat.br')
new_tl = os.path.join(R, 'sdat_final/system.transfer.list')
TWEAKS = os.path.join(W, 'rebuild/tweaks')

NEW_SYSTEM_SIZE = (5_900_000_000 // 4096) * 4096
print('derleme damgasi:', STAMP)
print('yeni system boyutu:', NEW_SYSTEM_SIZE)

def patch_op_list(data: bytes) -> bytes:
    text = data.decode()
    old = 'resize system 4043284480'
    assert old in text
    return text.replace(old, f'resize system {NEW_SYSTEM_SIZE}').encode()

TWEAK_BLOCK = '''
# --- AI ROM: ilk acilis ayarlari ---
run_program("/sbin/sh", "-c", "mkdir -p /data/adb/service.d");
package_extract_file("tweaks/99_appops.sh", "/data/adb/service.d/99_appops.sh");
package_extract_file("tweaks/98_sim2.sh", "/data/adb/service.d/98_sim2.sh");
run_program("/sbin/sh", "-c", "chmod 755 /data/adb/service.d/99_appops.sh /data/adb/service.d/98_sim2.sh");
'''

def patch_updater_script(data: bytes) -> bytes:
    text = data.decode()
    new_text, n = re.subn(r'XMF4XXXS1AZK9 \([0-9-]+\)', f'XMF4XXXS1AZK9-AI1 ({STAMP})', text)
    assert n >= 1, 'updater-script tarih satiri bulunamadi!'
    text = new_text
    text = text.replace('One UI 8 para tucana - OTA completa', 'One UI 8 tucana - Full OTA package')
    text = text.replace('Desmontando particiones', 'Unmounting partitions')
    text = text.replace('Reconfigurando las particiones din', 'Reconfiguring dynamic partitions')
    text = text.replace('no se pudo escribir', 'failed to write')
    text = text.replace('ui_print("Listo.");', 'ui_print("Done.");')
    if '99_appops.sh' not in text:
        text = text.rstrip() + '\n' + TWEAK_BLOCK
    return text.encode()

def patch_metadata(data: bytes) -> bytes:
    text = data.decode()
    new_text = re.sub(r'(?m)^build=.*$', f'build={STAMP}', text)
    if 'build=' not in new_text:
        new_text = new_text.rstrip('\n') + f'\nbuild={STAMP}\n'
    return new_text.encode()

zin = zipfile.ZipFile(SRC, 'r')
zout = zipfile.ZipFile(DST, 'w', allowZip64=True)
try:
    for info in zin.infolist():
        name = info.filename
        if name == 'system.new.dat.br':
            print('degistiriliyor:', name)
            zout.write(new_dat_br, name, compress_type=zipfile.ZIP_STORED)
        elif name == 'system.transfer.list':
            print('degistiriliyor:', name)
            zout.write(new_tl, name, compress_type=zipfile.ZIP_STORED)
        elif name == 'dynamic_partitions_op_list':
            print('degistiriliyor:', name)
            zout.writestr(info, patch_op_list(zin.read(name)))
        elif name == 'META-INF/com/google/android/updater-script':
            print('degistiriliyor:', name)
            zout.writestr(info, patch_updater_script(zin.read(name)))
        elif name == 'META-INF/com/android/metadata':
            print('degistiriliyor:', name)
            zout.writestr(info, patch_metadata(zin.read(name)))
        else:
            zout.writestr(info, zin.read(name))
    # tweaks dosyalarini ekle
    for tf in ('99_appops.sh', '98_sim2.sh'):
        with open(os.path.join(TWEAKS, tf), 'rb') as f:
            zout.writestr('tweaks/' + tf, f.read())
finally:
    zout.close()
    zin.close()

print('YAZILDI:', DST, os.path.getsize(DST))
