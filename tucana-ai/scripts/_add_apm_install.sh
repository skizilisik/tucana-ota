#!/bin/bash
set -e
SR=$HOME/rebuild_work/system_root_g9
sudo cp /mnt/d/MiNote10/OneUI8/build_tools/_apm_install.sh "$SR/system/etc/apm-install.sh"
sudo cp /mnt/d/MiNote10/OneUI8/build_tools/_apm-install.rc "$SR/system/etc/init/apm-install.rc"
sudo chown root:root "$SR/system/etc/apm-install.sh" "$SR/system/etc/init/apm-install.rc"
sudo chmod 755 "$SR/system/etc/apm-install.sh"
sudo chmod 644 "$SR/system/etc/init/apm-install.rc"
sudo python3 - <<'EOF'
import os
ctx = b'u:object_r:system_file:s0'
for p in ['/home/i5/rebuild_work/system_root_g9/system/etc/apm-install.sh',
          '/home/i5/rebuild_work/system_root_g9/system/etc/init/apm-install.rc']:
    os.setxattr(p, 'security.selinux', ctx)
    print(p, os.getxattr(p, 'security.selinux'))
EOF
ls -laZ "$SR/system/etc/apm-install.sh" "$SR/system/etc/init/apm-install.rc"
