#!/bin/bash
set -e
R=$HOME/rebuild_work
SR=$R/system_root_good
W=/mnt/d/MiNote10/OneUI8
cd "$R"
echo "[1] pure2 tabanindan kopya"
sudo rm -rf "$SR"
sudo cp -a system_root_pure2 "$SR"

echo "[2] AI paketleri"
sudo tar -xf "$W/ai/n10_ai.tar" -C "$SR" --keep-old-files 2>/dev/null || true
sudo tar -xf "$W/ai/n10_ai2.tar" -C "$SR" --keep-old-files \
  system/priv-app/LiveEffectService system/priv-app/SingleTakeService \
  system/priv-app/EnvironmentAdaptiveDisplay system/priv-app/SemanticSearchCore 2>/dev/null || true

echo "[3] services.jar"
sudo cp "$R/fw/services_patched.jar" "$SR/system/framework/services.jar"

echo "[4] SmartCapture + izinler"
sudo mkdir -p "$SR/system/priv-app/SmartCapture"
sudo cp "$W/01_ROOTLU_BOOT_VE_EKRAN_GORUNTUSU/SmartCapture_patched_FINAL.apk" "$SR/system/priv-app/SmartCapture/SmartCapture.apk"
sudo cp "$W/_privapp_smartcapture.xml" "$SR/system/etc/permissions/privapp-permissions-com.samsung.android.app.smartcapture.xml"

echo "[5] uygulamalar"
sudo mkdir -p "$SR/system/app/APatchManager" "$SR/system/app/MiRemote" "$SR/system/app/IntegrityChecker"
sudo cp "$W/01_ROOTLU_BOOT_VE_EKRAN_GORUNTUSU/fix_files/APatchManager.apk" "$SR/system/app/APatchManager/APatchManager.apk"
sudo cp "$W/01_ROOTLU_BOOT_VE_EKRAN_GORUNTUSU/fix_files/MiRemote.apk" "$SR/system/app/MiRemote/MiRemote.apk"
for f in base.apk split_config.ar.apk split_config.tr.apk split_config.xxhdpi.apk; do
  sudo cp "$W/ai/integritychecker/$f" "$SR/system/app/IntegrityChecker/$f"
done

echo "[6] floating_feature (galeri bayraklari YOK - bilinen calisan surum)"
sudo cp "$W/rebuild/ff_tucana_patched.xml" "$SR/system/etc/floating_feature.xml"

echo "[7] izinler + etiketler"
sudo chown -R root:root "$SR/system/priv-app/SmartCapture" "$SR/system/app/APatchManager" "$SR/system/app/MiRemote" "$SR/system/app/IntegrityChecker"
bash "$W/label_injected.sh" "$SR" > /dev/null 2>&1 || true
sudo chmod 644 "$SR/system/framework/services.jar" "$SR/system/etc/floating_feature.xml"

echo "[8] mkfs + sdat + brotli"
sudo rm -f system_good.img
sudo mkfs.erofs -b 4096 -zlz4 system_good.img "$SR" > /tmp/mkfs_good.log 2>&1
sudo chown $(id -u):$(id -g) system_good.img
ls -la system_good.img
cp system_good.img "$W/rebuild/system_good.img"
rm -f system_good.sparse.img
img2simg system_good.img system_good.sparse.img
rm -rf sdat_good && mkdir -p sdat_good
python3 "$W/rebuild/img2sdat/img2sdat.py" system_good.sparse.img -o sdat_good -v 4 -p system 2>&1 | tail -2
cd sdat_good
brotli -f -q 6 system.new.dat -o system.new.dat.br
ls -la
echo DONE_GOOD_IMAGE
