#!/bin/bash
find /tmp/fwj -name 'TelephonyManager*.smali' 2>/dev/null | head -5
echo "--- dosya sayilari ---"
for d in /tmp/fwj/smali_classes*; do
  [ -d "$d" ] || continue
  echo "$d: $(find "$d" -name '*.smali' 2>/dev/null | wc -l)"
done
echo "--- 'telephony' klasoru olan dex'ler ---"
for d in /tmp/fwj/smali_classes*; do
  [ -d "$d/com/android/telephony" ] && echo "$d/com/android/telephony var ($(ls "$d/com/android/telephony" | wc -l) sinif)"
done
