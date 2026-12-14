#!/bin/bash
R=$HOME/rebuild_work
M1=$R/mnt_orig
M2=$R/mnt_pure
sudo mkdir -p "$M1" "$M2"
echo "[1] orijinal imaj"
sudo mount -t erofs -o loop,ro "$R/system.img" "$M1" 2>&1 && echo OK_ORIG || echo FAIL_ORIG
echo "[2] saf repack imaj"
sudo mount -t erofs -o loop,ro "$R/system_pure.img" "$M2" 2>&1 && echo OK_PURE || echo FAIL_PURE
if mountpoint -q "$M1" && mountpoint -q "$M2"; then
  echo "[3] karsilastirma"
  f=system/framework/services.jar
  sudo ls -la "$M1/$f" "$M2/$f"
  sudo getfattr -m - -d "$M1/$f" 2>/dev/null | head -5
  echo ---
  sudo getfattr -m - -d "$M2/$f" 2>/dev/null | head -5
  echo "[4] dosya sayisi"
  sudo find "$M1" | wc -l
  sudo find "$M2" | wc -l
fi
sudo umount "$M1" 2>/dev/null; sudo umount "$M2" 2>/dev/null
echo DONE_MOUNT_TEST
