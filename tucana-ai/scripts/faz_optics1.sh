#!/bin/bash
set -e
W=/mnt/d/MiNote10/OneUI8
R=$HOME/rebuild_work/optics
ROM=$W/oneui8-tucana-AI-XMF4XXXS1AZK9-202611161431.zip
rm -rf "$R" && mkdir -p "$R" && cd "$R"
python3 - "$ROM" <<'EOF'
import zipfile,sys,shutil
z=zipfile.ZipFile(sys.argv[1])
for e in z.namelist():
    if e.startswith('optics.'):
        with z.open(e) as src, open(e.split('/')[-1],'wb') as dst:
            shutil.copyfileobj(src,dst)
z.close()
EOF
ls -la
brotli -d -f optics.new.dat.br -o optics.new.dat
python3 $W/rebuild/sdat2img.py optics.transfer.list optics.new.dat optics.img 2>&1 | tail -2
mkdir -p root
sudo fsck.erofs --extract=root optics.img 2>&1 | tail -2
find root -maxdepth 3 | head -20
