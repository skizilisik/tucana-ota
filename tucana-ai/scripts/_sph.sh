#!/bin/bash
T=/tmp/sa_dex
F=$(find $T -name 'SharedPreferenceHelper.smali' | head -1)
echo "F=$F"
S=$(grep -n '\.method.*getDeviceId(Landroid/content/Context;)' "$F" | head -1 | cut -d: -f1)
E=$(awk -v s=$S 'NR>=s && /\.end method/ {print NR; exit}' "$F")
sed -n "${S},${E}p" "$F"
