#!/bin/bash
set -e
R=$HOME/rebuild_work
cd "$R"
echo "[1] mkfs (G4 icerigi)"
sudo rm -f system_g4.img
sudo mkfs.erofs -b 4096 -zlz4 system_g4.img system_root_g4 > /tmp/mkfs_g4b.log 2>&1
sudo chown $(id -u):$(id -g) system_g4.img
ls -la system_g4.img
echo "[2] sparse + sdat"
rm -f system_g4.sparse.img
img2simg system_g4.img system_g4.sparse.img
rm -rf sdat_g4 && mkdir -p sdat_g4
python3 /mnt/d/MiNote10/OneUI8/rebuild/img2sdat/img2sdat.py system_g4.sparse.img -o sdat_g4 -v 4 -p system 2>&1 | tail -2
echo "[3] brotli"
cd sdat_g4
brotli -f -q 6 system.new.dat -o system.new.dat.br
ls -la
echo DONE_G4_SDAT
