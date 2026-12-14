#!/bin/bash
set -e
W=/mnt/d/MiNote10/OneUI8
R=$W/rebuild
ROM=$W/oneui8-tucana-XMF4XXXS1AZK9-202611161431-complete.zip
mkdir -p "$R"
cd "$R"
echo "[1/5] transfer.list + sdat2img hazirligi"
[ -f sdat2img.py ] || curl -sL -o sdat2img.py https://raw.githubusercontent.com/xpirt/sdat2img/master/sdat2img.py
[ -f img2sdat.py ] || curl -sL -o img2sdat.py https://raw.githubusercontent.com/xpirt/img2sdat/master/img2sdat.py
echo "[2/5] system.new.dat.br cikariliyor"
python3 - "$ROM" <<'EOF'
import zipfile,sys,shutil
z=zipfile.ZipFile(sys.argv[1])
with z.open('system.new.dat.br') as src, open('system.new.dat.br','wb') as dst:
    shutil.copyfileobj(src,dst,1024*1024)
z.close()
EOF
ls -la system.new.dat.br
echo "[3/5] brotli -d"
brotli -d -f -k system.new.dat.br -o system.new.dat
ls -la system.new.dat
echo "[4/5] sdat2img"
python3 sdat2img.py "$W/rebuild_system.transfer.list" system.new.dat system.img
ls -la system.img
echo "[5/5] erofs superblock"
dump.erofs -s system.img | head -40 || true
echo DONE_FAZ1
