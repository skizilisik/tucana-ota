#!/bin/bash
SR=$HOME/rebuild_work/system_root_g7
echo "=== scs bilgi ==="
sudo ls -la "$SR/system/bin/scs"
sudo file "$SR/system/bin/scs"
echo
echo "=== scs strings: mdc/locale/csc/config ==="
sudo strings "$SR/system/bin/scs" | grep -iE 'mdc|locale|csc|config|property|persist|language' | sort -u | head -60
echo
echo "=== scs strings: dosya yollari ==="
sudo strings "$SR/system/bin/scs" | grep -E '^/' | sort -u | head -40
