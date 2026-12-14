#!/system/bin/sh
# key_latest_device_id onbellegini gecerli IMEI ile degistir (yedek alarak)
D=/data/user/0/com.osp.app.signin/shared_prefs
F=$(grep -l key_latest_device_id $D/*.xml | head -1)
echo "F=$F"
cp "$F" /sdcard/dup_prefs_backup.xml
sed 's|<string name="key_latest_device_id">0</string>|<string name="key_latest_device_id">358918056923064</string>|' "$F" > /data/local/tmp/prefs_new.xml
cat /data/local/tmp/prefs_new.xml > "$F"
rm -f /data/local/tmp/prefs_new.xml
grep key_latest_device_id "$F"
ls -Z "$F"
