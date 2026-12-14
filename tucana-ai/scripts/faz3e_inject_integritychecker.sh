#!/bin/bash
set -e
SR=$HOME/rebuild_work/system_root
APK=/mnt/d/N970F/DevAndroid/PIFn10/PlayIntegrityAPIChecker_gr.nikolasspyr.integritycheck.apk
sudo mkdir -p "$SR/system/app/IntegrityChecker"
sudo cp "$APK" "$SR/system/app/IntegrityChecker/IntegrityChecker.apk"
sudo chown -R root:root "$SR/system/app/IntegrityChecker"
sudo chmod 755 "$SR/system/app/IntegrityChecker"
sudo chmod 644 "$SR/system/app/IntegrityChecker/IntegrityChecker.apk"
ls -la "$SR/system/app/IntegrityChecker/"
echo DONE_INTEGRITY_CHECKER
