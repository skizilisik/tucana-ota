#!/bin/bash
F=/tmp/pe_new/smali_classes3/J1/v.smali
echo "=== q0 metodlari ==="
grep -n '\.method.*q0' "$F"
S=$(grep -n '\.method.*q0' "$F" | head -1 | cut -d: -f1)
E=$(awk -v s=$S 'NR>=s && /\.end method/ {print NR; exit}' "$F")
echo "=== ilk q0 metodu ($S-$E) ==="
sed -n "${S},${E}p" "$F"
echo
echo "=== setVisibility cagrilari ==="
grep -n 'setVisibility' "$F" | head -20
echo
echo "=== View alanlari ve findViewById atamalari ==="
grep -nE '^\.field.*Landroid/view/View;|findViewById' "$F" | head -60
