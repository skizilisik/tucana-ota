#!/bin/bash
echo "=== SmartSuggestions uses-library names ==="
aapt dump xmltree /tmp/ss.apk AndroidManifest.xml 2>/dev/null | grep -A2 'E: uses-library' | grep 'android:name' | head -10
echo "=== tucana'da mevcut kutuphaneler ==="
