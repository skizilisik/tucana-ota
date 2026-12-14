#!/bin/bash
grep -rn 'const-string' /tmp/apmgr/smali --include=*.smali | grep -E 'apd|/data/adb|kpatch' | head -30
