#!/bin/bash
R=$HOME/rebuild_work
M=/tmp/mnt_g12
sudo mkdir -p $M
sudo mount -t erofs -o loop,ro "$R/system_g12.img" $M 2>/dev/null
echo "=== build.prop dosyalari ==="
sudo find $M -maxdepth 4 -name 'build.prop' 2>/dev/null
echo "=== locale/damga satirlari ==="
sudo find $M -maxdepth 4 -name 'build.prop' -exec grep -H -E 'ro.product.locale|ro.sessizkalkan|ro.build.display.id' {} \; 2>/dev/null | head -12
sudo umount $M
