#!/system/bin/sh
# /efs + modem bölümleri yedeği (IMEI ve kalibrasyon verileri)
cd /
tar -cf /sdcard/efs_backup.tar efs 2>/dev/null
for p in modemst1 modemst2 fsg fsc persist; do
  b=/dev/block/by-name/$p
  if [ -e "$b" ]; then
    dd if="$b" of="/sdcard/${p}.img" bs=1048576 2>/dev/null
  fi
done
ls -la /sdcard/efs_backup.tar /sdcard/*.img 2>/dev/null
