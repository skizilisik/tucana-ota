#!/bin/bash
F=/tmp/fwj/smali_classes4/android/telephony/TelephonyManager.smali
for m in 'getImei(I)' 'getDeviceId(I)' 'getMeid(I)'; do
  S=$(grep -n "method.*$m" "$F" | head -1 | cut -d: -f1)
  [ -n "$S" ] || { echo "== $m YOK"; continue; }
  E=$(awk -v s="$S" 'NR>=s && /\.end method/ {print NR; exit}' "$F")
  echo "== $m ($S-$E)"
  sed -n "${S},${E}p" "$F"
done
