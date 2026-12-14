#!/bin/bash
T=/tmp/apmgr/smali
echo "=== APApplication.smali metodlari ==="
grep -n '\.method' $T/me/bmax/apatch/APApplication.smali | head -30
echo
echo "=== kp/installed/version kontrolune benzeyen string'ler ==="
grep -rn 'const-string' $T --include=*.smali | grep -iE 'version|installed|kpimg|kernel|patch' | grep -viE 'androidx|kotlin|okhttp|url|http' | head -40
