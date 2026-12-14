#!/usr/bin/env python3
import zipfile, os, sys, shutil, re
from datetime import datetime

W = '/mnt/d/MiNote10/OneUI8'
SRC = os.path.join(W, 'oneui8-tucana-XMF4XXXS1AZK9-202611161431-complete.zip')
# ONEMLI: cikti adi ve zip icindeki tarih her zaman bugunun tarih ve saatini tasir (YYYYMMDD-HHMM)
STAMP = datetime.now().strftime('%Y%m%d-%H%M')
DST = os.path.join(W, 'oneui8-tucana-AI-XMF4XXXS1AZK9-%s.zip' % STAMP)
R = os.path.expanduser('~/rebuild_work')

new_dat_br = os.path.join(R, 'sdat_out/system.new.dat.br')
new_tl = os.path.join(R, 'sdat_out/system.transfer.list')

# system partition yeni boyutu: ~5.9 GB, 4096 hizali, super grup siniri (5.999.968.256) altinda
NEW_SYSTEM_SIZE = (5_900_000_000 // 4096) * 4096
print('yeni system boyutu:', NEW_SYSTEM_SIZE, 'bytes', round(NEW_SYSTEM_SIZE/1024**3, 2), 'GB')
print('derleme damgasi:', STAMP)

def patch_op_list(data: bytes) -> bytes:
    text = data.decode()
    old = 'resize system 4043284480'
    new = f'resize system {NEW_SYSTEM_SIZE}'
    assert old in text, 'resize satiri bulunamadi!'
    return text.replace(old, new).encode()

def patch_updater_script(data: bytes) -> bytes:
    text = data.decode()
    # tarih/surum satiri
    new_text, n = re.subn(r'XMF4XXXS1AZK9 \([0-9-]+\)', f'XMF4XXXS1AZK9-AI1 ({STAMP})', text)
    assert n >= 1, 'updater-script tarih satiri bulunamadi!'
    text = new_text
    # ispanyolca metinleri cevir: telefon dili Turkce ise Turkce, degilse Ingilizce
    # (recovery fontu ozel karakter cizemedigi icin Turkce metinler ASCII uyumlu)
    text = text.replace('ui_print("  One UI 8 para tucana - OTA completa");',
                        'ui_print("  One UI 8 tucana - Full OTA package");')
    text = text.replace('ui_print("-> Desmontando particiones...");',
                        'ifelse(getprop("persist.sys.locale") == "tr-TR", ui_print("-> Bolumler ayriliyor..."), ui_print("-> Unmounting partitions..."));')
    text = re.sub(r'ui_print\("-> Reconfigurando[^"]*"\);',
                  'ifelse(getprop("persist.sys.locale") == "tr-TR", ui_print("-> Dinamik bolumler yeniden yapilaniyor"), ui_print("-> Reconfiguring dynamic partitions..."));',
                  text)
    text = text.replace('no se pudo escribir', 'failed to write')
    text = text.replace('ui_print("Listo.");',
                        'ifelse(getprop("persist.sys.locale") == "tr-TR", ui_print("Tamamlandi."), ui_print("Done."));')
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
finally:
    zout.close()
    zin.close()

print('YAZILDI:', DST, os.path.getsize(DST))
