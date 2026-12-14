#!/bin/bash
set -e
R=$HOME/rebuild_work
W=/mnt/d/MiNote10/OneUI8
SR=$R/system_root_final
cd "$R"

echo "[1] AI'siz PhotoEditor_Full cikariliyor (AIFull aktif olsun)"
sudo rm -rf "$SR/system/priv-app/PhotoEditor_Full"

echo "[2] Galeri AI bayraklari guncelleniyor"
sudo python3 - "$SR/system/etc/floating_feature.xml" "$W/rebuild/ff_n10.xml" <<'EOF'
import re, sys
tgt, ref = sys.argv[1], sys.argv[2]
def parse(p):
    d = {}
    for m in re.finditer(r'<(SEC_FLOATING_FEATURE_[A-Za-z0-9_]+)>(.*?)</\1>', open(p, encoding='utf-8', errors='ignore').read(), re.S):
        d[m.group(1)] = m.group(2).strip()
    return d
n10 = parse(ref)
txt = open(tgt, encoding='utf-8', errors='ignore').read()
KEYS = [
 'SEC_FLOATING_FEATURE_GALLERY_CONFIG_AI_EXPANSION',
 'SEC_FLOATING_FEATURE_GALLERY_CONFIG_IMAGE_TAGGER_VERSION',
 'SEC_FLOATING_FEATURE_GALLERY_CONFIG_FACE_CLUSTER_VERSION',
 'SEC_FLOATING_FEATURE_GALLERY_CONFIG_ZOOM_TYPE',
 'SEC_FLOATING_FEATURE_GALLERY_CONFIG_PBE',
 'SEC_FLOATING_FEATURE_GALLERY_SUPPORT_SPC_LOCATION_POI',
]
for k in KEYS:
    if k not in n10: continue
    v = n10[k]
    pat = re.compile(r'(<' + k + r'>)(.*?)(</' + k + r'>)', re.S)
    if pat.search(txt):
        txt = pat.sub(lambda m: m.group(1) + v + m.group(3), txt, count=1)
    else:
        c = txt.rfind('</SecFloatingFeatureSet>')
        txt = txt[:c] + f'    <{k}>{v}</{k}>\n' + txt[c:]
    print('  ~', k)
open(tgt, 'w', encoding='utf-8').write(txt)
EOF

echo "[3] mkfs + sdat + brotli"
sudo rm -f system_final.img
sudo mkfs.erofs -b 4096 -zlz4 system_final.img "$SR" > /tmp/mkfs_final3.log 2>&1
sudo chown $(id -u):$(id -g) system_final.img
ls -la system_final.img
cp system_final.img $W/rebuild/system_final.img
rm -f system_final.sparse.img
img2simg system_final.img system_final.sparse.img
rm -rf sdat_final && mkdir -p sdat_final
python3 $W/rebuild/img2sdat/img2sdat.py system_final.sparse.img -o sdat_final -v 4 -p system 2>&1 | tail -2
cd sdat_final
brotli -f -q 6 system.new.dat -o system.new.dat.br
ls -la
echo DONE_FINAL3
