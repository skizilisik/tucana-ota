#!/bin/bash
F=/tmp/sa_dex/smali_classes2/com/samsung/android/samsungaccount/authentication/data/DeviceRegistrationManager.smali
grep -ni 'deviceuniqueid' "$F" | head -10
echo ===
L=$(grep -ni 'deviceuniqueid' "$F" | head -1 | cut -d: -f1)
if [ -n "$L" ]; then
  sed -n "$((L-45)),$((L+10))p" "$F"
fi
