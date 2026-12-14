#!/bin/bash
# Varyant B: calisan imaj + sadece galeri bayraklari
set -e
R=$HOME/rebuild_work
SR=$R/system_root_b
W=/mnt/d/MiNote10/OneUI8
cd "$R"
sudo rm -rf "$SR"
sudo cp -a system_root_good "$SR"

echo "[1] galeri bayraklari ekle"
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
open(tgt, 'w', encoding='utf-8').write(txt)
print('ff patched')
EOF

echo "[2] mkfs"
sudo rm -f system_b.img
sudo mkfs.erofs -b 4096 -zlz4 system_b.img "$SR" > /tmp/mkfs_b.log 2>&1
sudo chown $(id -u):$(id -g) system_b.img
cp system_b.img "$W/rebuild/system_b.img"
ls -la system_b.img
echo DONE_B_IMAGE
