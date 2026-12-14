#!/bin/bash
# G12 imajini ZIP icin hazirla: sparse -> sdat v4 -> brotli
set -e
R=$HOME/rebuild_work
cd "$R"
echo "[1] img2simg"
rm -f system_g12.sparse.img
img2simg system_g12.img system_g12.sparse.img
ls -la system_g12.sparse.img
echo "[2] img2sdat"
rm -rf sdat_g12 && mkdir -p sdat_g12
python3 /mnt/d/MiNote10/OneUI8/rebuild/img2sdat/img2sdat.py system_g12.sparse.img -o sdat_g12 -v 4 -p system 2>&1 | tail -2
echo "[3] brotli q6"
cd sdat_g12
brotli -f -q 6 system.new.dat -o system.new.dat.br
ls -la
echo "[4] sdat_out"
cd "$R"
rm -rf sdat_out && mkdir -p sdat_out
cp sdat_g12/system.new.dat.br sdat_g12/system.transfer.list sdat_out/
ls -la sdat_out/
echo DONE_G12_SDAT
