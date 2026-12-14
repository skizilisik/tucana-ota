#!/bin/bash
# Derleme damgasi: kullanim -> stamp_build.sh <TAG> [system_root_yolu]
# display.id'ye -<TAG> ekler, ro.sessizkalkan.* alanlarini yazar. fingerprint/PDA degismez.
set -e
TAG=$1
[ -n "$TAG" ] || { echo "kullanim: stamp_build.sh <TAG> [system_root]"; exit 1; }
SR=${2:-$HOME/rebuild_work/system_root_${TAG,,}}
F=$SR/system/build.prop
[ -f "$F" ] || { echo "build.prop yok: $F"; exit 1; }

OLD=$(sudo grep '^ro.build.display.id=' "$F" | head -1 | cut -d= -f2-)
BASE=$(echo "$OLD" | sed -E 's/-G[0-9]+$//')
NEW="$BASE-$TAG"
sudo sed -i "s|^ro.build.display.id=.*|ro.build.display.id=$NEW|" "$F"

sudo sed -i '/^ro.sessizkalkan\./d' "$F"
TODAY=$(date +%Y-%m-%d)
printf 'ro.sessizkalkan.build=%s\nro.sessizkalkan.build.date=%s\n' "$TAG" "$TODAY" | sudo tee -a "$F" > /dev/null

echo "display.id: $OLD -> $NEW"
sudo grep -E '^ro\.(build\.display\.id|sessizkalkan)' "$F"
