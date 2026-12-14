#!/bin/bash
find /tmp/fwj -name 'IPhoneSubInfo*' | head
F=$(find /tmp/fwj -name 'IPhoneSubInfo$Stub.smali' | head -1)
echo "F=$F"
if [ -n "$F" ]; then
  grep -n 'TRANSACTION_getDeviceIdForPhone\|TRANSACTION_getImeiForSlot' "$F" | head -20
fi
