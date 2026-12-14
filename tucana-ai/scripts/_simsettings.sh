#!/system/bin/sh
echo "=== global: sim/phone ile ilgili ayarlar ==="
settings list global | grep -iE 'sim|phone|sub|slot' | head -30
echo "=== secure ==="
settings list secure | grep -iE 'sim|phone|sub|slot' | head -20
echo "=== system ==="
settings list system | grep -iE 'sim|phone|sub|slot' | head -20
