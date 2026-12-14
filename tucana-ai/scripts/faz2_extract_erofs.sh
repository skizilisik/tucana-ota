#!/bin/bash
set -e
R=/mnt/d/MiNote10/OneUI8/rebuild
cd "$R"
echo "[1/2] erofs icerigi cikariliyor"
rm -rf system_root
mkdir -p system_root
fsck.erofs --extract=system_root system.img
echo "[2/2] boyut:"
du -sh system_root
echo DONE_FAZ2
