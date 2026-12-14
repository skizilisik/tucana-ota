#!/bin/bash
set -e
R=$HOME/rebuild_work
cd "$R"
echo "[1] orijinal imajdan temiz system_root cikariliyor"
sudo rm -rf system_root_clean
sudo mkdir -p system_root_clean
sudo fsck.erofs --extract=system_root_clean system.img
sudo du -sh system_root_clean
echo DONE_CLEAN_EXTRACT
