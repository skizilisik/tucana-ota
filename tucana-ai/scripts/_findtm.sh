#!/bin/bash
SR=$HOME/rebuild_work/system_root_g4
for j in "$SR"/system/framework/*.jar "$SR"/system/apex/*.apex "$SR"/system/apex/*.capex; do
  [ -f "$j" ] || continue
  case "$j" in
    *.jar)
      if sudo unzip -l "$j" 2>/dev/null | grep -q 'android/telephony/TelephonyManager.class'; then
        echo "FOUND: $j"
      fi
      ;;
  esac
done
echo "--- framework jar listesi ---"
sudo ls "$SR/system/framework/" | grep -iE '^framework|telephony' | head -12
