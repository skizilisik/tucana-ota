#!/bin/bash
SR=$HOME/rebuild_work/system_root_g7
echo "=== libDLInterface in G7 ==="
find "$SR" -name 'libDLInterface*' 2>/dev/null
echo "=== smartscan_verifier in G7 ==="
find "$SR" -iname '*smartscan_verifier*' 2>/dev/null
echo "=== vendor/saiv tree (maxdepth 2) ==="
find "$SR/vendor/saiv" -maxdepth 2 2>/dev/null | head -40
echo "=== N10 lib dlopen'd .so strings ==="
strings /mnt/d/MiNote10/OneUI8/ai/libSmartScan.camera.samsung.n10.so | grep -E '\.so$' | sort -u
echo "=== G7 stub dlopen'd .so strings ==="
strings "$SR/system/lib64/libSmartScan.camera.samsung.so" | grep -E '\.so$' | sort -u
