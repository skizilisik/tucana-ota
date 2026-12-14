#!/system/bin/sh
ls -la /data/adb 2>&1 | head -10
echo ---
ps -A | grep -E 'apd|kpatch' | head -3
echo ---
ls /data/adb/ap 2>&1
