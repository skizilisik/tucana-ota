#!/bin/bash
set -e
W=/mnt/d/MiNote10/OneUI8
R=$HOME/rebuild_work
cd "$R"

echo "[1/5] AI paketleri enjekte ediliyor (root; mevcut ROM dosyalari korunur)"
sudo tar -xf "$W/ai/n10_ai.tar" -C system_root --keep-old-files 2>/dev/null || true
sudo tar -xf "$W/ai/n10_ai2.tar" -C system_root --keep-old-files \
  system/priv-app/LiveEffectService system/priv-app/SingleTakeService \
  system/priv-app/EnvironmentAdaptiveDisplay system/priv-app/SemanticSearchCore 2>/dev/null || true

echo "[2/5] kontrol: eklenen dosyalar"
for d in system/priv-app/PhotoEditor_AIFull system/priv-app/PhotoRemasterService system/app/OCRDataProvider system/app/VisionIntelligence3.7 system/priv-app/SemanticSearchCore; do
  echo "--- $d"
  sudo ls -la "system_root/$d" 2>/dev/null | head -3
done
sudo ls system_root/product/priv-app/ | grep -i aiwall || true

echo "[3/5] yeni erofs imaji olusturuluyor (blok 4096, lz4)"
sudo rm -f system_new.img
sudo mkfs.erofs -b 4096 -zlz4 system_new.img system_root
ls -la system_new.img

echo "[4/5] img2sdat ile sparse dat + transfer list"
rm -rf sdat_out && mkdir -p sdat_out
sudo chown -R $(id -u):$(id -g) system_new.img
python3 "$W/rebuild/img2sdat/img2sdat.py" system_new.img -o sdat_out -v 4 -p system
ls -la sdat_out

echo "[5/5] brotli"
brotli -f -q 9 sdat_out/system.new.dat -o sdat_out/system.new.dat.br
ls -la sdat_out
echo DONE_FAZ3
