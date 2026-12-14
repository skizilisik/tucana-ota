#!/bin/bash
set -e
SR=$HOME/rebuild_work/system_root
D=$SR/system/app/IntegrityChecker
SRC=/mnt/d/MiNote10/OneUI8/ai/integritychecker
sudo rm -rf "$D"
sudo mkdir -p "$D"
for f in base.apk split_config.ar.apk split_config.tr.apk split_config.xxhdpi.apk; do
  sudo cp "$SRC/$f" "$D/$f"
done
sudo chown -R root:root "$D"
sudo chmod 755 "$D"
sudo chmod 644 "$D"/*.apk
ls -la "$D"
echo DONE_SPLIT_IC
