#!/system/bin/sh
ls /apex | head -40
echo ---
for f in /apex/com.android.telephony/javalib/*.jar /apex/com.android.art/javalib/*.jar; do
  [ -f "$f" ] || continue
  if unzip -l "$f" 2>/dev/null | grep -q 'android/telephony/TelephonyManager.class'; then
    echo "FOUND: $f"
  fi
done
echo ---
ls /apex/com.android.telephony/javalib/ 2>&1 | head