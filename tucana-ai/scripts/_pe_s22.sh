#!/bin/bash
set -e
W=/tmp/pe_s22
rm -rf $W && mkdir -p $W
cd $W
unzip -o -q /mnt/c/Users/i5/AppData/Local/Temp/opencode/photoretouching_s22.apk 'classes*.dex'
for d in classes*.dex; do
  baksmali d "$d" -o "smali_${d%.dex}" 2>/dev/null || true
done
echo "=== isAiTransformSupported gecen dosyalar ==="
grep -rln 'isAiTransformSupported' smali_* | head
F=$(grep -rln 'isAiTransformSupported' smali_* | head -1)
echo "F=$F"
if [ -n "$F" ]; then
  grep -n 'isAiTransformSupported' "$F" | head
fi
