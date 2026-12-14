#!/bin/bash
T=/tmp/sa_dex
F=$(find $T -name 'TelephonyManagerUtil.smali' | head -1)
echo "dosya: $F"
grep -n '\.method' "$F" | head -20
echo
echo "=== getDeviceId metodu ==="
S=$(grep -n '\.method.*getDeviceId' "$F" | head -1 | cut -d: -f1)
E=$(awk -v s=$S 'NR>=s && /\.end method/ {print NR; exit}' "$F")
sed -n "${S},${E}p" "$F"
