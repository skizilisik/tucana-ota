#!/system/bin/sh
find /system /product /system_ext /apex /vendor -name 'libdatastore_shared_counter.so' 2>/dev/null | head -5
echo ---
find /system /product /system_ext /apex -iname '*datastore*' 2>/dev/null | head -10
