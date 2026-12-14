#!/system/bin/sh
echo "libSmartScan:"
ls -la /system/lib64/libSmartScan* 2>/dev/null
md5sum /system/lib64/libSmartScan.camera.samsung.so 2>/dev/null
echo "model/konfig dosyalari:"
find /system /vendor /product -iname '*smartscan*' -o -iname '*textrecog*' -o -iname '*ocr*model*' 2>/dev/null | head -12
