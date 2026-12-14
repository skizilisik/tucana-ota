#!/bin/bash
T=/tmp/sa_dex
for n in GetTncConsentListRequest GetRequiredConsentRequest; do
  F=$(find $T -name "$n.smali" | head -1)
  echo "=== $n ($F) ==="
  grep -nE 'const-string' "$F" | head -40
done
