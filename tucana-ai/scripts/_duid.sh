#!/bin/bash
F=/tmp/sa_dex/smali_classes3/com/samsung/android/samsungaccount/authentication/util/DUIDUtil.smali
ls -la "$F" 2>&1
for m in getDUIDfromIMEI getOldDuidFromTwid getDUIDfromMEID; do
  S=$(grep -n "method.*$m" "$F" | head -1 | cut -d: -f1)
  [ -n "$S" ] || continue
  E=$(awk -v s="$S" 'NR>=s && /\.end method/ {print NR; exit}' "$F")
  echo "=== $m ($S-$E) ==="
  sed -n "${S},${E}p" "$F"
done
