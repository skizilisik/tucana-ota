#!/bin/bash
set -e
SR=$HOME/rebuild_work/system_root_g4
T=/tmp/sa_dex
rm -rf $T && mkdir -p $T
sudo unzip -o -q "$SR/system/priv-app/SamsungAccount/SamsungAccount.apk" 'classes*.dex' -d $T
sudo chown -R $(id -u):$(id -g) $T
cd $T
for d in classes*.dex; do
  out="smali_${d%.dex}"
  baksmali d "$d" -o "$out" 2>/dev/null || true
done
echo "=== deviceUniqueID / getDeviceId / getImei kullanimlari ==="
grep -rn 'deviceUniqueID\|getDeviceId\|getImei' smali_* 2>/dev/null | head -25
