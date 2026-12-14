#!/bin/bash
set -e
R=$HOME/rebuild_work
cd "$R"
echo "[1] erofs imaji (C - guvenli set)"
sudo rm -f system_c.img
sudo mkfs.erofs -b 4096 -zlz4 system_c.img system_root_clean > /tmp/mkfs_c.log 2>&1
sudo chown $(id -u):$(id -g) system_c.img
ls -la system_c.img
echo "[2] sparse"
rm -f system_c.sparse.img
img2simg system_c.img system_c.sparse.img
echo "[3] img2sdat"
rm -rf sdat_c && mkdir -p sdat_c
python3 /mnt/d/MiNote10/OneUI8/rebuild/img2sdat/img2sdat.py system_c.sparse.img -o sdat_c -v 4 -p system 2>&1 | tail -2
ls -la sdat_c
echo "[4] brotli"
cd sdat_c
brotli -f -q 6 system.new.dat -o system.new.dat.br
ls -la
echo DONE_C_REPACK
