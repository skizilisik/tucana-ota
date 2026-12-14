#!/bin/bash
set -e
W=/tmp/pe_new
rm -rf $W && mkdir -p $W
cd $W
unzip -o -q /mnt/c/Users/i5/AppData/Local/Temp/opencode/photoretouching_3.7.21.3.apk 'classes*.dex' 'resources.arsc' 'AndroidManifest.xml'
ls -la
for d in classes*.dex; do
  baksmali d "$d" -o "smali_${d%.dex}" 2>/dev/null || true
done
echo "--- J1/v.smali ---"
find . -path '*/J1/v.smali' | head
