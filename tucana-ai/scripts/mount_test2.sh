#!/bin/bash
R=$HOME/rebuild_work
M1=$R/mnt_orig
M2=$R/mnt_pure2
sudo mkdir -p "$M1" "$M2"
sudo mount -t erofs -o loop,ro "$R/system.img" "$M1" && echo OK_ORIG
sudo mount -t erofs -o loop,ro "$R/system_pure2.img" "$M2" && echo OK_PURE2
echo "=== xattr ornekleri ==="
for f in system/framework/services.jar system/bin/init system/priv-app/SamsungGallery2018/SamsungGallery2018.apk; do
  echo "--- $f"
  sudo getfattr -m - -d "$M1/$f" 2>/dev/null | grep -v '^#' | cut -c1-60
  echo "  vs"
  sudo getfattr -m - -d "$M2/$f" 2>/dev/null | grep -v '^#' | cut -c1-60
done
echo "=== sikistirma orani ==="
fsck.erofs -p "$R/system.img" 2>&1 | tail -2
fsck.erofs -p "$R/system_pure2.img" 2>&1 | tail -2
sudo umount "$M1" 2>/dev/null; sudo umount "$M2" 2>/dev/null
echo DONE
