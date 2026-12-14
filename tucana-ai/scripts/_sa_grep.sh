#!/bin/bash
F=/tmp/sa_dex/smali_classes/com/samsung/android/account/utils/SharedPreferenceHelper.smali
ls -la "$F" 2>&1
grep -n 'getDeviceId' "$F" | head
echo ===
S=$(grep -n 'method.*getDeviceId(Landroid/content/Context;)' "$F" | head -1 | cut -d: -f1)
if [ -n "$S" ]; then
  E=$(awk -v s="$S" 'NR>=s && /\.end method/ {print NR; exit}' "$F")
  sed -n "${S},${E}p" "$F"
fi
