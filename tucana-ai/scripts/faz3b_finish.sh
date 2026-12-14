#!/bin/bash
set -e
R=$HOME/rebuild_work
cd "$R"
echo "[1] sparse imaj"
img2simg system_new.img system_new.sparse.img
ls -la system_new.sparse.img
echo "[2] img2sdat"
rm -rf sdat_out && mkdir -p sdat_out
python3 /mnt/d/MiNote10/OneUI8/rebuild/img2sdat/img2sdat.py system_new.sparse.img -o sdat_out -v 4 -p system 2>&1 | tail -3
ls -la sdat_out
echo "[3] brotli q6"
cd sdat_out
brotli -f -q 6 system.new.dat -o system.new.dat.br
ls -la
echo DONE_FAZ3B
