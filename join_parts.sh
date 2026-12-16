#!/bin/bash
# Parcalari birlestir + dogrula
# Kullanim: ./join_parts.sh [dizin] [cikti] [beklenen_sha256]
D=${1:-.}; OUT=${2:-rom.zip}; SHA=${3:-}
ls "$D"/*.part >/dev/null 2>&1 || { echo "HATA: .part dosyasi bulunamadi ($D)"; exit 1; }
echo "parcalar birlestiriliyor -> $OUT"
cat $(ls "$D"/*.part | sort) > "$D/$OUT" || exit 1
H=$(sha256sum "$D/$OUT" | awk '{print $1}')
echo "sha256: $H"
if [ -n "$SHA" ] && [ "$H" != "$SHA" ]; then echo "HATA: hash uyusmuyor (beklenen: $SHA)"; exit 1; fi
[ -n "$SHA" ] && echo "HASH OK" || echo "Hash'i release notlarindaki degerle karsilastir."
