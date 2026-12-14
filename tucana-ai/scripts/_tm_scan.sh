#!/system/bin/sh
for j in $(find /system /system_ext /product /vendor /odm /apex -name '*.jar' 2>/dev/null); do
  if unzip -l "$j" 2>/dev/null | grep -q 'android/telephony/TelephonyManager.class'; then
    echo "FOUND: $j"
  fi
done
echo TARAMA_BITTI
