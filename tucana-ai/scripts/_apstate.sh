#!/system/bin/sh
echo "=== /data/adb ==="
ls -la /data/adb 2>&1
echo "=== apd / kpatchd surecleri ==="
ps -A | grep -iE 'apd|kpatch' | head -5
echo "=== su testi ==="
id
echo "=== apd binary nerede ==="
find / -maxdepth 4 -name 'apd' -type f 2>/dev/null | head -5
