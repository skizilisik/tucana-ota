#!/bin/bash
set -e
R=$HOME/rebuild_work
W=/mnt/d/MiNote10/OneUI8
cd "$R"
echo "[1] mkfs (etiketli)"
sudo rm -f system_final.img
sudo mkfs.erofs -b 4096 -zlz4 system_final.img system_root_final > /tmp/mkfs_final2.log 2>&1
sudo chown $(id -u):$(id -g) system_final.img
ls -la system_final.img
cp system_final.img $W/rebuild/system_final.img
echo "[2] sdat"
rm -f system_final.sparse.img
img2simg system_final.img system_final.sparse.img
rm -rf sdat_final && mkdir -p sdat_final
python3 $W/rebuild/img2sdat/img2sdat.py system_final.sparse.img -o sdat_final -v 4 -p system 2>&1 | tail -2
echo "[3] brotli"
cd sdat_final
brotli -f -q 6 system.new.dat -o system.new.dat.br
ls -la
echo DONE_FINAL_LABELED
