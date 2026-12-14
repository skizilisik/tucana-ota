#!/bin/bash
# priv-app izin analizi: manifestte istenen ama allowlist'te olmayan izinleri bul
SR=$HOME/rebuild_work/system_root
PERMS=$SR/system/etc/permissions
TARGETS="
system/priv-app/SmartCapture/SmartCapture.apk
system/priv-app/PhotoEditor_AIFull/PhotoEditor_AIFull.apk
system/priv-app/PhotoRemasterService/PhotoRemasterService.apk
system/app/OCRDataProvider/OCRDataProvider.apk
system/app/VisionIntelligence3.7/VisionIntelligence3.7.apk
system/priv-app/Moments/Moments.apk
system/priv-app/SemanticSearchCore/SemanticSearchCore.apk
system/priv-app/LiveEffectService/LiveEffectService.apk
system/priv-app/SingleTakeService/SingleTakeService.apk
product/priv-app/AiWallpaper/AiWallpaper.apk
system/app/APatchManager/APatchManager.apk
"
for rel in $TARGETS; do
  apk=$SR/$rel
  [ -f "$apk" ] || { echo "!! yok: $rel"; continue; }
  pkg=$(aapt dump badging "$apk" 2>/dev/null | sed -n "s/^package: name='\([^']*\)'.*/\1/p")
  echo "=== $pkg ($rel)"
  # manifestte istenen izinler
  aapt dump permissions "$apk" 2>/dev/null | sed -n "s/^uses-permission: name='\([^']*\)'.*/\1/p" | sort -u > /tmp/req.txt
  # bu paket icin allowlist izinleri (tum xml'ler)
  cat $PERMS/*.xml 2>/dev/null | tr -d '\n' | grep -oE "<privapp-permissions package=\"$pkg\">[^<]*(<permission name=\"[^\"]+\"/>[^<]*)*" | grep -oE 'name="[^"]+"' | sed 's/name="//;s/"//' | sort -u > /tmp/allow.txt
  # signature izinleri ayri dosyalarda (signature-permissions)
  comm -23 /tmp/req.txt /tmp/allow.txt | grep -vE '^android\.permission\.(INTERNET|ACCESS_NETWORK_STATE|WAKE_LOCK|VIBRATE|FOREGROUND_SERVICE|POST_NOTIFICATIONS|ACCESS_WIFI_STATE|CHANGE_WIFI_STATE|ACCESS_FINE_LOCATION|ACCESS_COARSE_LOCATION|READ_EXTERNAL_STORAGE|WRITE_EXTERNAL_STORAGE|CAMERA|RECORD_AUDIO|BLUETOOTH|NFC|RECEIVE_BOOT_COMPLETED|SET_WALLPAPER|USE_FINGERPRINT|READ_PHONE_STATE|CALL_PHONE|SEND_SMS|RECEIVE_SMS|READ_SMS|READ_CONTACTS|WRITE_CONTACTS|READ_CALENDAR|WRITE_CALENDAR|QUERY_ALL_PACKAGES|RECEIVE|BIND|MODIFY_AUDIO_SETTINGS|BLUETOOTH_CONNECT|BLUETOOTH_SCAN|BLUETOOTH_ADVERTISE|SCHEDULE_EXACT_ALARM|USE_EXACT_ALARM|REQUEST_IGNORE_BATTERY_OPTIMIZATIONS|EXPAND_STATUS_BAR|SET_ALARM|FLASHLIGHT|TRANSMIT_IR|READ_MEDIA_IMAGES|READ_MEDIA_VIDEO|READ_MEDIA_AUDIO|MANAGE_EXTERNAL_STORAGE)' | head -30
done
