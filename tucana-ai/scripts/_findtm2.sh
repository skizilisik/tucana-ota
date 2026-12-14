#!/system/bin/sh
for f in /system/framework/*.jar /system_ext/framework/*.jar /product/framework/*.jar; do
  [ -f "$f" ] || continue
  if unzip -l "$f" 2>/dev/null | grep -q 'android/telephony/TelephonyManager.class'; then
    echo "FOUND: $f"
  fi
done
echo tarama_bitti
