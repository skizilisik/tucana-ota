#!/system/bin/sh
# Persistent wireless ADB
until [ "$(getprop sys.boot_completed)" = "1" ]; do sleep 2; done
sleep 5
setprop service.adb.tcp.port 5555
stop adbd
start adbd
