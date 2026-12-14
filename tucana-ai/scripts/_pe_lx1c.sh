#!/bin/bash
F=/tmp/pe_new/smali_classes3/x1/c.smali
S=$(grep -n '\.method.*c()Z' "$F" | head -1 | cut -d: -f1)
E=$(awk -v s=$S 'NR>=s && /\.end method/ {print NR; exit}' "$F")
echo "=== c()Z ($S-$E) ==="
sed -n "${S},${E}p" "$F"
echo
echo "=== c sinifindaki tum metodlar ==="
grep -n '\.method' "$F" | head -20
echo
echo "=== c sinifinda kullanilan dis referanslar ==="
grep -oE 'L[a-zA-Z0-9/_\$]+;->[a-zA-Z0-9_\$]+' "$F" | sort -u | head -40
