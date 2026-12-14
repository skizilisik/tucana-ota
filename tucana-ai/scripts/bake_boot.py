#!/usr/bin/env python3
# Windows tarafinda calisir: ROM zip'indeki boot.img'yi APatch yamali boot ile degistirir
# Kullanim: python bake_boot.py <rom.zip> [boot.img]
import zipfile, os, shutil, sys

if len(sys.argv) < 2:
    sys.exit('kullanim: python bake_boot.py <rom.zip> [boot.img]')

ZIP = sys.argv[1]
TMP = ZIP + '.tmp'
BOOT = sys.argv[2] if len(sys.argv) > 2 else r'D:\MiNote10\OneUI8\01_ROOTLU_BOOT_VE_EKRAN_GORUNTUSU\fix_files\boot.img'

if not os.path.exists(ZIP):
    sys.exit('zip yok: ' + ZIP)
print('zip:', ZIP)
print('boot kaynak:', BOOT, os.path.getsize(BOOT))

zin = zipfile.ZipFile(ZIP, 'r')
zout = zipfile.ZipFile(TMP, 'w', allowZip64=True)
try:
    for info in zin.infolist():
        if info.filename == 'boot.img':
            print('boot.img degistiriliyor...')
            ni = zipfile.ZipInfo('boot.img', date_time=info.date_time)
            ni.compress_type = zipfile.ZIP_STORED
            ni.external_attr = info.external_attr
            with zout.open(ni, 'w', force_zip64=True) as dst, open(BOOT, 'rb') as src:
                shutil.copyfileobj(src, dst, 1024 * 1024)
        else:
            with zin.open(info.filename) as src:
                with zout.open(info, 'w') as dst:
                    shutil.copyfileobj(src, dst, 1024 * 1024)
finally:
    zout.close()
    zin.close()

os.replace(TMP, ZIP)
print('YAZILDI:', ZIP, os.path.getsize(ZIP))
z = zipfile.ZipFile(ZIP)
print('boot.img boyut:', z.getinfo('boot.img').file_size)
print('entegrite testi:', 'OK' if z.testzip() is None else 'HATA')
z.close()
