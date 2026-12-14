#!/bin/bash
T=/tmp/sa_dex
F=$T/smali_classes2/com/samsung/android/samsungaccount/authentication/data/DeviceRegistrationManager.smali
echo "=== cagri zinciri ==="
grep -n 'getAddressType\|getImei\|getDeviceId\|getMeid\|TelephonyManager\|getDuid\|getSerial\|getPhoneType' "$F" | head -40
echo
echo "=== DeviceManager.smali ilgili metotlar ==="
D=$T/smali_classes3/com/samsung/android/samsungaccount/utils/DeviceManager.smali
grep -n '\.method' "$D" | grep -iE 'imei|meid|serial|unique|deviceid|duid|phone' | head -20
