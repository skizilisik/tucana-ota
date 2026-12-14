#!/bin/bash
T=/tmp/apmgr/smali
echo "=== ep1.smali patchCommand cevresi (2280-2340) ==="
sed -n '2280,2340p' $T/ep1.smali
echo
echo "=== ep1.smali 940-1000 (starting patching) ==="
sed -n '940,1000p' $T/ep1.smali
