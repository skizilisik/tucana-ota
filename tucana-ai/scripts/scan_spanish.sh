#!/bin/bash
# System imajinda ispanyolca metin taramasi (binary/apk/odex haric metin dosyalari)
SR=$HOME/rebuild_work/system_root
sudo grep -rIl -E 'Desmontando|Reconfigurando|para tucana|actualizaci[oó]n|instalaci[oó]n|versi[oó]n|reinicio|apagar|encender|instalar|archivo|fichero' "$SR" 2>/dev/null | grep -vE '/res/|/font|/apex/' | head -40
echo ===
echo "tarama bitti"
