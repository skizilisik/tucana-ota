#!/system/bin/sh
appops set com.samsung.android.app.smartcapture SYSTEM_ALERT_WINDOW allow
appops set com.samsung.android.app.smartcapture MANAGE_EXTERNAL_STORAGE allow
appops set com.samsung.android.app.smartcapture READ_MEDIA_IMAGES allow
appops set com.samsung.android.app.smartcapture READ_MEDIA_VIDEO allow
am force-stop com.samsung.android.app.smartcapture
echo "--- appops ---"
appops get com.samsung.android.app.smartcapture | grep -E 'SYSTEM_ALERT_WINDOW|MANAGE_EXTERNAL'
