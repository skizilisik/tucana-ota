#!/bin/bash
# Yeni enjekte edilen tum dosyalara SELinux system_file etiketi ata
set -e
SR=$1
[ -d "$SR" ] || { echo "dizin yok: $SR"; exit 1; }

DIRS="
$SR/system/priv-app/SmartCapture
$SR/system/app/APatchManager
$SR/system/app/MiRemote
$SR/system/app/IntegrityChecker
$SR/system/app/OCRDataProvider
$SR/system/app/SketchBook
$SR/system/app/StickerCenter
$SR/system/app/VisionIntelligence3.7
$SR/system/app/MhsAiService
$SR/system/priv-app/Moments
$SR/system/priv-app/PhotoEditor_AIFull
$SR/system/priv-app/PhotoRemasterService
$SR/system/priv-app/SemanticSearchCore
$SR/system/priv-app/LiveEffectService
$SR/system/priv-app/SingleTakeService
$SR/system/priv-app/EnvironmentAdaptiveDisplay
$SR/product/priv-app/AiWallpaper
"

for d in $DIRS; do
  [ -d "$d" ] || continue
  sudo find "$d" -type d -exec setfattr -n security.selinux -v "u:object_r:system_file:s0" {} \; 2>/dev/null || true
  sudo find "$d" -type f -exec setfattr -n security.selinux -v "u:object_r:system_file:s0" {} \; 2>/dev/null || true
done

XMLS="privapp-permissions-com.samsung.android.app.moments.xml
privapp-permissions-com.samsung.android.photoremasterservice.xml
privapp-permissions-com.samsung.android.smartsuggestions.xml
privapp-permissions-com.samsung.android.visionintelligence_v3.7.xml
privapp-permissions-com.sec.android.mimage.photoretouching.xml
signature-permissions-com.samsung.android.visionintelligence_v3.7.xml
saiv.xml
privapp-permissions-com.samsung.android.app.smartcapture.xml"

for x in $XMLS; do
  f="$SR/system/etc/permissions/$x"
  [ -f "$f" ] && sudo setfattr -n security.selinux -v "u:object_r:system_file:s0" "$f" 2>/dev/null || true
done

echo "=== kontrol ==="
for c in "$SR/system/app/MiRemote/MiRemote.apk" "$SR/system/app/IntegrityChecker/base.apk" "$SR/system/priv-app/SmartCapture/SmartCapture.apk" "$SR/system/priv-app/PhotoEditor_AIFull/PhotoEditor_AIFull.apk" "$SR/system/app/OCRDataProvider/OCRDataProvider.apk"; do
  printf "%s: " "$(basename "$c")"
  sudo getfattr -n security.selinux --only-values "$c" 2>/dev/null || echo "YOK"
  echo
done
echo DONE_LABEL
