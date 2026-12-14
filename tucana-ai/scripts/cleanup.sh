#!/bin/bash
W=/mnt/d/MiNote10/OneUI8
echo "siliniyor..."
rm -rf "$W/rebuild/system_root"
rm -rf "$W/ai/n10_extract" "$W/ai/n10_extract2"
rm -f  "$W/ai/dl_page.html" "$W/ai/rel.html" "$W/ai/dl2.html" "$W/ai/fetch.sh" "$W/ai/parse.sh" "$W/ai/dl.sh" "$W/ai/cj.txt"
rm -f  "$W/boot_stock.img"
rm -f  "$W"/_*.sh "$W"/_*.py
echo "kalan buyuk dosyalar:"
du -sh "$W"/* 2>/dev/null | sort -h | tail -15
echo CLEANUP_DONE
