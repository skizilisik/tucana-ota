#!/bin/bash
set -e
W=/mnt/d/MiNote10/OneUI8
R=$HOME/rebuild_work
mkdir -p "$R"
cd "$R"
echo "[1/3] system.img kopyalaniyor (yerel ext4'e)"
cp -f "$W/rebuild/system.img" ./system.img
echo "[2/3] erofs root olarak cikariliyor (xattr korunur)"
sudo rm -rf system_root
sudo mkdir -p system_root
sudo fsck.erofs --extract=system_root system.img
echo "[3/3] boyut:"
sudo du -sh system_root
echo DONE_FAZ2B
