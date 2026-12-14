#!/system/bin/sh
IMG=$(find /sdcard/DCIM /sdcard/Pictures /sdcard/Download -name '*.jpg' -o -name '*.png' 2>/dev/null | head -1)
echo "test resmi: $IMG"
logcat -c
am start -a android.intent.action.VIEW -d "file://$IMG" -t image/jpeg -n com.sec.android.mimage.photoretouching/.SPEActivity 2>&1
sleep 4
logcat -d | grep -iE 'photoretouching|SPEActivity|FATAL|AndroidRuntime|ActivityNotFound' | tail -15
