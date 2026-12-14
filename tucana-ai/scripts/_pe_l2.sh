#!/bin/bash
F=/tmp/pe_new/smali_classes3/O2/S.smali
S=$(grep -n '\.method.*L2(Landroid/app/Activity;)Z' "$F" | head -1 | cut -d: -f1)
if [ -z "$S" ]; then
  echo "L2(Activity) yok, alternatifler:"
  grep -n '\.method.*L2' "$F" | head
  exit 0
fi
E=$(awk -v s=$S 'NR>=s && /\.end method/ {print NR; exit}' "$F")
echo "=== L2(Activity)Z ($S-$E) ==="
sed -n "${S},${E}p" "$F"
