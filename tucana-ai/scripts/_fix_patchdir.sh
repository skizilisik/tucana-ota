#!/system/bin/sh
P=/data/user/0/me.bmax.apatch/patch
cp /data/local/tmp/busybox $P/busybox
cp /data/local/tmp/kptools $P/kptools
chown u0_a154:u0_a154 $P/busybox $P/kptools
chmod 700 $P/busybox $P/kptools
restorecon $P/busybox $P/kptools
ls -laZ $P
