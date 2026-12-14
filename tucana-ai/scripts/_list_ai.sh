#!/bin/bash
cd /mnt/d/MiNote10/OneUI8
for t in ai/n10_ai3.tar ai/n10_ai.tar ai/n10_ai2.tar; do
  echo "== $t =="
  file "$t"
  tar -tf "$t" 2>/dev/null | head -15
done
