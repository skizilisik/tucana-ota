#!/bin/bash
set -e
W=/mnt/d/MiNote10/OneUI8
Z=$W/oneui8-tucana-AI-XMF4XXXS1AZK9-202611161431.zip
mkdir -p "$W/release"
echo "[1/3] zip dogrulama"
python3 - "$Z" <<'EOF'
import zipfile,sys
z=zipfile.ZipFile(sys.argv[1])
bad=z.testzip()
print('entries:', len(z.namelist()), 'bad:', bad)
for n in ['system.new.dat.br','system.transfer.list','dynamic_partitions_op_list','boot.img']:
    i=z.getinfo(n); print(n, i.file_size)
z.close()
EOF
echo "[2/3] SHA256"
sha256sum "$Z" | tee "$W/release/ROM_SHA256.txt"
echo "[3/3] 2GB alti parcalar"
rm -f "$W/release"/oneui8-tucana-AI-*.part* 
split -b 2000000000 -d --additional-suffix=.part "$Z" "$W/release/oneui8-tucana-AI-XMF4XXXS1AZK9-202611161431.zip."
sha256sum "$W/release"/oneui8-tucana-AI-*.part* > "$W/release/PARTS_SHA256.txt"
ls -la "$W/release"
echo DONE_RELEASE_PREP
