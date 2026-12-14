#!/bin/bash
cd /tmp/apmgr
for d in classes*.dex; do
  echo "== $d"
  strings "$d" | grep -iE 'superkey|super_key|super key' | sort -u
done
echo "== resources.arsc"
strings resources.arsc | grep -iE 'superkey|super_key' | sort -u | head -20
