#!/bin/bash
SR=$HOME/rebuild_work/system_root_g9
echo "=== prop dosyalarinda A73 kimligi ==="
FILES=$(sudo find "$SR" -maxdepth 4 \( -name 'build.prop' -o -name 'prop.default' -o -name '*.prop' \) 2>/dev/null)
for f in $FILES; do
  HIT=$(sudo grep -n -iE 'a73|A736|a73xq' "$f" 2>/dev/null)
  if [ -n "$HIT" ]; then
    echo "--- $f"
    echo "$HIT"
  fi
done
echo
echo "=== baska yerlerde a73xq / A736 (config) ==="
sudo grep -rIl -iE 'a73xq|SM-A736' "$SR/system/etc" "$SR/product/etc" "$SR/odm/etc" "$SR/vendor/etc" 2>/dev/null | head -20
