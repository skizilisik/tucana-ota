#!/bin/bash
F=$(grep -rln 'SEM_PLATFORM_INT' /tmp/fwj/smali_classes*/android/os/Build\$VERSION.smali 2>/dev/null | head -1)
echo "F=$F"
sed -n '200,250p' "$F"
