#!/bin/bash
T=/tmp/sa_dex
echo "=== getDUIDfromIMEI / MEID / Twid cagiranlar ==="
grep -rn 'getDUIDfromIMEI\|getDUIDfromMEID\|getOldDuidFromTwid' $T/smali_* 2>/dev/null | grep -v 'DUIDUtil.smali' | head -20
echo
echo "=== getImei / getDeviceId / getMeid kullanimlari ==="
grep -rn 'getImei\|getDeviceId\|getMeid' $T/smali_* 2>/dev/null | head -30
echo
echo "=== deviceUniqueID gecen yerler ==="
grep -rn 'deviceUniqueID' $T/smali_* 2>/dev/null | head -30
echo
echo "=== DeviceManager smali dosyasi ==="
find $T -name 'DeviceManager.smali' | head
