#!/bin/bash
SR=$HOME/rebuild_work/system_root_g8
for f in "$SR/system/priv-app/PortOTA/PortOTA.apk" "$SR/system/priv-app/SecSettings/SecSettings.apk" "$SR/system/priv-app/AppUpdateCenter/AppUpdateCenter.apk"; do
  [ -f "$f" ] || { echo "YOK: $f"; continue; }
  echo "== $f"
  grep -a -c 'Buscar actualizaciones' "$f" 2>/dev/null || true
done
ls "$SR/system/priv-app/SecSettings/"
