#!/bin/bash
R=$HOME/rebuild_work
M=/tmp/mnt_final
sudo mkdir -p $M
sudo mount -t erofs -o loop,ro "$R/system_final.img" $M || { echo "MOUNT FAIL"; exit 1; }
echo "=== 1) PhotoEditor (AIFull olmali, Full olmamali) ==="
ls $M/system/priv-app/ | grep -i photoeditor || true
echo "=== 2) SmartSuggestions (OLMAMALI) ==="
ls $M/system/priv-app/ | grep -i suggest || echo "  yok (dogru)"
echo "=== 3) uygulamalar ==="
ls $M/system/app/ | grep -E 'MiRemote|IntegrityChecker|APatchManager|OCRDataProvider|VisionIntelligence' || true
ls $M/system/priv-app/ | grep -E 'SmartCapture|Moments|PhotoRemaster|SemanticSearch|LiveEffect|SingleTake' || true
ls $M/product/priv-app/ | grep -i aiwall || true
echo "=== 4) services.jar yamali mi ==="
md5sum $M/system/framework/services.jar "$R/fw/services_patched.jar" | awk '{print $1}' | uniq | wc -l
echo "   (1 = ayni dosya, 2 = FARKLI!)"
echo "=== 5) floating_feature ==="
grep -o 'SEC_FLOATING_FEATURE_COMMON_DISABLE_NATIVE_AI>[A-Z]*' $M/system/etc/floating_feature.xml
grep -o '<SEC_FLOATING_FEATURE_GALLERY_CONFIG_AI_EXPANSION>[^<]*' $M/system/etc/floating_feature.xml
echo "=== 6) SELinux etiketleri ==="
for f in system/priv-app/SmartCapture/SmartCapture.apk system/app/MiRemote/MiRemote.apk system/app/IntegrityChecker/base.apk system/priv-app/PhotoEditor_AIFull/PhotoEditor_AIFull.apk; do
  printf "%s: " "$(basename $f)"
  getfattr -n security.selinux --only-values "$M/$f" 2>/dev/null || echo "YOK!"
  echo
done
echo "=== 7) imaj boyutu vs partition ==="
ls -la "$R/system_final.img"
echo "   partition: 5899997184 (5.49 GB)"
sudo umount $M
echo CHECK_DONE
