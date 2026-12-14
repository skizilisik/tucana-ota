#!/bin/bash
# G9d: PhotoEditor_AIFull native lib'lerini APK'dan cikar -> system lib dizinine koy
set -e
R=$HOME/rebuild_work
SR=$R/system_root_g9
APP=$SR/system/priv-app/PhotoEditor_AIFull
TMP=/tmp/pe_libs
cd "$R"
echo "[1] lib'ler APK'dan cikariliyor"
rm -rf $TMP && mkdir -p $TMP
cd $TMP
unzip -o -q /mnt/c/Users/i5/AppData/Local/Temp/opencode/photoretouching_s22.apk 'lib/arm64-v8a/*'
ls lib/arm64-v8a | head -5
echo "toplam: $(ls lib/arm64-v8a | wc -l) so"
echo "[2] sistem lib dizinine kopyala"
cd "$R"
sudo rm -rf "$APP/lib"
sudo mkdir -p "$APP/lib/arm64"
sudo cp $TMP/lib/arm64-v8a/*.so "$APP/lib/arm64/"
sudo chown -R root:root "$APP/lib"
sudo chmod 755 "$APP/lib" "$APP/lib/arm64"
sudo chmod 644 "$APP/lib/arm64"/*.so
ls -la "$APP/lib/arm64" | head -5
echo "[3] mkfs"
sudo rm -f system_g9.img
sudo mkfs.erofs -b 4096 -zlz4 system_g9.img "$SR" > /tmp/mkfs_g9.log 2>&1
sudo chown $(id -u):$(id -g) system_g9.img
cp system_g9.img /mnt/d/MiNote10/OneUI8/rebuild/system_g9.img
ls -la system_g9.img
echo DONE_G9D
