#!/bin/bash
# G11: G9 agaci + magaza kimligi S22 (SM-S901B / r0sxxx) - N10 portuyla ayni desen
set -e
R=$HOME/rebuild_work
SR=$R/system_root_g11
cd "$R"
sudo rm -rf "$SR"
sudo cp -a system_root_g9 "$SR"

echo "[1] prop dosyalarinda kimlik degisimi"
FILES=$(sudo find "$SR" -maxdepth 4 \( -name 'build.prop' -o -name 'prop.default' \) 2>/dev/null)
for f in $FILES; do
  BEFORE=$(sudo grep -c -iE 'a73xq|A736' "$f" 2>/dev/null || true)
  [ "$BEFORE" = "0" ] && continue
  sudo sed -i \
    -e 's/SM-A736B/SM-S901B/g' \
    -e 's/a73xqxx/r0sxxx/g' \
    -e 's/a73xq/r0s/g' \
    -e 's/A736BXXSCGZH1/S901BXXSOGZH3/g' \
    -e 's/A736BXXUAGYJ1/S901BXXUJGYJ3/g' \
    -e 's|/qssi:|/r0s:|g' \
    "$f"
  echo "--- $f ($BEFORE satir)"
  sudo grep -nE 'SM-S901B|r0sxxx|S901BXX' "$f" | head -8
done

echo "[2] derleme damgasi"
bash /mnt/d/MiNote10/OneUI8/build_tools/stamp_build.sh G11 "$SR"

echo "[3] mkfs"
sudo rm -f system_g11.img
sudo mkfs.erofs -b 4096 -zlz4 system_g11.img "$SR" > /tmp/mkfs_g11.log 2>&1
sudo chown $(id -u):$(id -g) system_g11.img
cp system_g11.img /mnt/d/MiNote10/OneUI8/rebuild/system_g11.img
ls -la system_g11.img
echo DONE_G11
