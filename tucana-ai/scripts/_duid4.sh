#!/bin/bash
T=/tmp/sa_dex
F=$T/smali_classes2/com/samsung/android/samsungaccount/authentication/data/DeviceRegistrationManager.smali
echo "=== getDuid method tanimi ve cagiranlar ==="
grep -n '\.method.*getDuid\|getDuid(' $F | head -20
grep -rn 'getDuid(' $T/smali_* 2>/dev/null | grep -v "DeviceRegistrationManager.smali" | head -20
echo
echo "=== IMEI/MEID/TWID string secimi ==="
grep -rn '"IMEI"\|"MEID"\|"TWID"' $T/smali_* 2>/dev/null | grep -viE '/androidx/|/com/sec/' | head -30
