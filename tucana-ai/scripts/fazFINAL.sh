#!/bin/bash
set -e
R=$HOME/rebuild_work
SR=$R/system_root_final
W=/mnt/d/MiNote10/OneUI8
cd "$R"
echo "[1] pure2 tabanindan kopya (xattr korunur)"
sudo rm -rf "$SR"
sudo cp -a system_root_pure2 "$SR"

echo "[2] AI paketleri (n10_ai.tar + secilmis ai2)"
sudo tar -xf "$W/ai/n10_ai.tar" -C "$SR" --keep-old-files 2>/dev/null || true
sudo tar -xf "$W/ai/n10_ai2.tar" -C "$SR" --keep-old-files \
  system/priv-app/LiveEffectService system/priv-app/SingleTakeService \
  system/priv-app/EnvironmentAdaptiveDisplay system/priv-app/SemanticSearchCore 2>/dev/null || true

echo "[3] services.jar (ekran goruntusu yamasi)"
sudo cp "$R/fw/services_patched.jar" "$SR/system/framework/services.jar"
sudo chown root:root "$SR/system/framework/services.jar"; sudo chmod 644 "$SR/system/framework/services.jar"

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

echo "[6] floating_feature (AI bayraklari)"
sudo cp "$W/rebuild/ff_tucana_patched.xml" "$SR/system/etc/floating_feature.xml"

echo "[7] izinler"
sudo chown -R root:root "$SR/system/priv-app/SmartCapture" "$SR/system/app/APatchManager" "$SR/system/app/MiRemote" "$SR/system/app/IntegrityChecker"
sudo chmod 755 "$SR/system/priv-app/SmartCapture" "$SR/system/app/APatchManager" "$SR/system/app/MiRemote" "$SR/system/app/IntegrityChecker"
sudo chmod 644 "$SR/system/priv-app/SmartCapture/SmartCapture.apk" "$SR/system/app/APatchManager/APatchManager.apk" "$SR/system/app/MiRemote/MiRemote.apk" "$SR/system/app/IntegrityChecker"/*.apk "$SR/system/etc/permissions/privapp-permissions-com.samsung.android.app.smartcapture.xml"
sudo chmod 644 "$SR/system/etc/floating_feature.xml"

echo "[8] mkfs"
sudo rm -f system_final.img
sudo mkfs.erofs -b 4096 -zlz4 system_final.img "$SR" > /tmp/mkfs_final.log 2>&1
sudo chown $(id -u):$(id -g) system_final.img
ls -la system_final.img

echo "[9] sdat"
rm -f system_final.sparse.img
img2simg system_final.img system_final.sparse.img
rm -rf sdat_final && mkdir -p sdat_final
python3 $W/rebuild/img2sdat/img2sdat.py system_final.sparse.img -o sdat_final -v 4 -p system 2>&1 | tail -2

echo "[10] brotli q6"
cd sdat_final
brotli -f -q 6 system.new.dat -o system.new.dat.br
ls -la
echo DONE_FINAL_AI
