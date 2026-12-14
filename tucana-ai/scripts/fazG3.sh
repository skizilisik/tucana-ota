#!/bin/bash
# G3: G2 + Smart Switch (N10 tam surum)
set -e
R=$HOME/rebuild_work
SR=$R/system_root_g3
W=/mnt/d/MiNote10/OneUI8
cd "$R"
sudo rm -rf "$SR"
sudo cp -a system_root_g2 "$SR"

echo "[1] SmartSwitchStub kaldir"
sudo rm -rf "$SR/system/app/SmartSwitchStub"

echo "[2] Smart Switch tam surum ekle"
sudo mkdir -p "$SR/system/app/SmartSwitch" "$SR/system/app/SmartSwitchAgent" "$SR/system/priv-app/SmartSwitchAssistant"
sudo cp "$W/ai/smartswitch/easyMover.apk" "$SR/system/app/SmartSwitch/easyMover.apk"
sudo cp "$W/ai/smartswitch/SmartSwitchAgent.apk" "$SR/system/app/SmartSwitchAgent/SmartSwitchAgent.apk"
sudo cp "$W/ai/smartswitch/SmartSwitchAssistant.apk" "$SR/system/priv-app/SmartSwitchAssistant/SmartSwitchAssistant.apk"
sudo chown -R root:root "$SR/system/app/SmartSwitch" "$SR/system/app/SmartSwitchAgent" "$SR/system/priv-app/SmartSwitchAssistant"
sudo chmod 755 "$SR/system/app/SmartSwitch" "$SR/system/app/SmartSwitchAgent" "$SR/system/priv-app/SmartSwitchAssistant"
sudo chmod 644 "$SR/system/app/SmartSwitch/easyMover.apk" "$SR/system/app/SmartSwitchAgent/SmartSwitchAgent.apk" "$SR/system/priv-app/SmartSwitchAssistant/SmartSwitchAssistant.apk"

echo "[3] SELinux etiketleri"
for d in "$SR/system/app/SmartSwitch" "$SR/system/app/SmartSwitchAgent" "$SR/system/priv-app/SmartSwitchAssistant"; do
  sudo find "$d" -type d -exec setfattr -n security.selinux -v "u:object_r:system_file:s0" {} \; 2>/dev/null || true
  sudo find "$d" -type f -exec setfattr -n security.selinux -v "u:object_r:system_file:s0" {} \; 2>/dev/null || true
done
sudo getfattr -n security.selinux --only-values "$SR/system/app/SmartSwitch/easyMover.apk"; echo

echo "[4] mkfs"
sudo rm -f system_g3.img
sudo mkfs.erofs -b 4096 -zlz4 system_g3.img "$SR" > /tmp/mkfs_g3.log 2>&1
sudo chown $(id -u):$(id -g) system_g3.img
cp system_g3.img "$W/rebuild/system_g3.img"
ls -la system_g3.img
echo DONE_G3
