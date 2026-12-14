#!/system/bin/sh
cp /data/app/~~yfSKNBGi132eTO5VS60GYQ==/com.samsung.android.app.interpreter-os_tE32uGV8cpMWyTiClzw==/base.apk /data/local/tmp/interpreter.apk
cd / || exit 1
tar -cf /sdcard/n10_ai3.tar \
  system/priv-app/AirReadingGlass \
  -C /data/local/tmp interpreter.apk \
  2>/dev/null
ls -la /sdcard/n10_ai3.tar
