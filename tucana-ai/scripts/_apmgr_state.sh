#!/bin/bash
echo "=== 'kp state' logunu basan dosya ==="
grep -rln 'kp state' /tmp/apmgr/smali | head -3
F=$(grep -rln 'kp state' /tmp/apmgr/smali | head -1)
echo "F=$F"
grep -n 'kp state\|state:\|Lf;->' "$F" | head -40
