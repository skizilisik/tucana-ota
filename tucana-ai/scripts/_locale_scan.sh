#!/bin/bash
SR=$HOME/rebuild_work/system_root_g7
echo "=== mdc.sys.locale gecen dosyalar ==="
sudo grep -rla 'mdc.sys.locale' "$SR" 2>/dev/null | head -20
echo
echo "=== es-US metin gecen (res/apk haric) dosyalar ==="
sudo grep -rla 'es-US' "$SR/system" "$SR/product" "$SR/odm" 2>/dev/null | grep -vE '/res/|\.apk$|\.ttf$|/fonts/' | head -40
