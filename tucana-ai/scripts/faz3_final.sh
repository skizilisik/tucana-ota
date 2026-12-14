#!/bin/bash
set -e
R=$HOME/rebuild_work
cd "$R"
echo "[1/4] mkfs.erofs (guncel system_root)"
sudo rm -f system_new.img
sudo mkfs.erofs -b 4096 -zlz4 system_new.img system_root > /tmp/mkfs2.log 2>&1
sudo chown $(id -u):$(id -g) system_new.img
ls -la system_new.img
echo "[2/4] sparse"
rm -f system_new.sparse.img
img2simg system_new.img system_new.sparse.img
echo "[3/4] img2sdat"
rm -rf sdat_out && mkdir -p sdat_out
python3 /mnt/d/MiNote10/OneUI8/rebuild/img2sdat/img2sdat.py system_new.sparse.img -o sdat_out -v 4 -p system 2>&1 | tail -2
ls -la sdat_out
echo "[4/4] brotli q6"
cd sdat_out
brotli -f -q 6 system.new.dat -o system.new.dat.br
ls -la
echo DONE_FINAL_REPACK
