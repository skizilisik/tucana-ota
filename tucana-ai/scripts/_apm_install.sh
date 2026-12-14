#!/system/bin/sh
# APatch Manager'i ilk acilista /data'ya kur (sistem uygulamasi tek basina kimlik dogrulayamiyor)
# Isaret yerine pm path kontrolu: /data/app'te kuruluysa tekrar kurma
pm path me.bmax.apatch | grep -q '^package:/data/app/' && exit 0
until [ "$(getprop sys.boot_completed)" = "1" ]; do sleep 1; done
sleep 5
pm install -r -g /system/app/APatchManager/APatchManager.apk
