#!/system/bin/sh
echo "=== su dosyasi ==="
ls -la /system/bin/su
stat /system/bin/su 2>/dev/null | head -6
echo "=== system mount ==="
mount | grep -E ' /system | /system$' | head -3
echo "=== overlay/su izi ==="
mount | grep -iE 'overlay|su' | head -5
echo "=== xbin ==="
ls -la /system/xbin/ 2>/dev/null | head -5
echo "=== tips uygulamasi ==="
pm path com.samsung.android.app.tips
