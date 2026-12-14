#!/bin/bash
F=/tmp/fwj/smali_classes4/android/telephony/TelephonyManager.smali
for m in 'getDeviceId()Ljava/lang/String;' 'getImei()Ljava/lang/String;' 'getDeviceId(I)Ljava/lang/String;' 'getImei(I)Ljava/lang/String;'; do
  S=$(grep -n "\.method public.*$m" "$F" | head -1 | cut -d: -f1)
  [ -n "$S" ] || { echo "=== $m BULUNAMADI"; continue; }
  E=$(awk -v s=$S 'NR>=s && /\.end method/ {print NR; exit}' "$F")
  echo "=== $m ($S-$E) ==="
  sed -n "${S},${E}p" "$F"
  echo
done
