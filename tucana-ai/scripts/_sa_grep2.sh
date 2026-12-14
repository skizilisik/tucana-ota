#!/bin/bash
T=/tmp/sa_dex
echo "=== deviceUniqueId (cesitli yazimlar) ==="
grep -rli 'deviceuniqueid' $T/smali_* 2>/dev/null | head -10
echo "=== 1084 ==="
grep -rn '1084' $T/smali_* 2>/dev/null | grep -viE 'line [0-9]' | head -10
echo "=== IMEI / getImei / TelephonyManager cagrilari ==="
grep -rn 'Landroid/telephony/TelephonyManager;->' $T/smali_* 2>/dev/null | head -15
