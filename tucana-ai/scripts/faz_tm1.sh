#!/bin/bash
set -e
SR=$HOME/rebuild_work/system_root_g5
T=/tmp/fwj
rm -rf $T && mkdir -p $T
sudo unzip -o -q "$SR/system/framework/framework.jar" 'classes*.dex' -d $T
sudo chown -R $(id -u):$(id -g) $T
cd $T
for d in classes*.dex; do
  out="smali_${d%.dex}"
  echo "== $d -> $out"
  baksmali d "$d" -o "$out" 2>/dev/null || true
  if [ -f "$out/com/android/telephony/TelephonyManager.smali" ]; then
    echo "FOUND TelephonyManager in $d"
  fi
done
