#!/bin/bash
T=/tmp/sa_dex
echo "=== DeviceRegistrationManager 980-1120 ==="
sed -n '980,1120p' $T/smali_classes2/com/samsung/android/samsungaccount/authentication/data/DeviceRegistrationManager.smali
echo
echo "=== DeviceManager: getDeviceId / getSerial / getUniqueId / getImei ==="
grep -n 'method.*\(getDeviceId\|getSerial\|getUniqueId\|getImei\|getMeid\)' $T/smali_classes3/com/samsung/android/samsungaccount/utils/DeviceManager.smali
