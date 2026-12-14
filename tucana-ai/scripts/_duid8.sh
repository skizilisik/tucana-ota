#!/bin/bash
T=/tmp/sa_dex
F=$T/smali_classes3/com/samsung/android/samsungaccount/utils/TelephonyManagerUtil.smali
sed -n '657,774p' "$F"
