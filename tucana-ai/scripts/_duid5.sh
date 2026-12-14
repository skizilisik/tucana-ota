#!/bin/bash
T=/tmp/sa_dex
F=$T/smali_classes2/com/samsung/android/samsungaccount/authentication/data/DeviceRegistrationManager.smali
sed -n '150,330p' "$F"
