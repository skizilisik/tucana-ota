#!/bin/bash
SR=$HOME/rebuild_work/system_root_g11
echo "=== Facebook izleri ==="
sudo find "$SR" -maxdepth 4 -iname '*facebook*' -o -maxdepth 4 -iname '*katana*' 2>/dev/null
echo
echo "=== Facebook boyutlari ==="
sudo du -sh $(sudo find "$SR" -maxdepth 4 \( -iname '*facebook*' -o -iname '*katana*' \) -type d 2>/dev/null) 2>/dev/null
echo
echo "=== Tips (ipuclari) izleri ==="
sudo find "$SR" -maxdepth 4 -iname '*tips*' 2>/dev/null | head -20
echo
echo "=== Tips boyutlari ==="
sudo du -sh $(sudo find "$SR" -maxdepth 4 -iname '*tips*' -type d 2>/dev/null) 2>/dev/null
echo
echo "=== En buyuk system/app + priv-app paketleri (ilk 25) ==="
sudo du -sm "$SR"/system/app/* "$SR"/system/priv-app/* 2>/dev/null | sort -rn | head -25
