#!/bin/bash
cd ~/rebuild_work/system_root_g9/system/bin
file su
readelf -l su 2>/dev/null | grep -A1 INTERP
readelf -h su | grep -E 'Class|Machine|Type'
python3 - <<'EOF'
import os
try:
    print("selinux xattr:", os.getxattr('su', 'security.selinux'))
except Exception as e:
    print("selinux xattr YOK:", e)
EOF
ls -la linker linker64 2>/dev/null
