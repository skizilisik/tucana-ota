#!/bin/bash
F=/tmp/sa_dex/smali_classes2/com/samsung/android/samsungaccount/authentication/data/DeviceRegistrationManager.smali
S=$(grep -n 'method public static getDeviceUniqueID' "$F" | cut -d: -f1)
E=$(awk -v s="$S" 'NR>=s && /\.end method/ {print NR; exit}' "$F")
echo "getDeviceUniqueID: $S-$E"
sed -n "${S},${E}p" "$F"
echo "=== DeviceManager.getSerial ==="
G=/tmp/sa_dex/smali_classes/com/samsung/android/samsungaccount/utils/DeviceManager.smali
S2=$(grep -n 'method.*getSerial' "$G" | head -1 | cut -d: -f1)
if [ -n "$S2" ]; then
  E2=$(awk -v s="$S2" 'NR>=s && /\.end method/ {print NR; exit}' "$G")
  sed -n "${S2},${E2}p" "$G"
fi
