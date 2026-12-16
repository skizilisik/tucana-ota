#!/system/bin/sh
# Sarj izleyici: her 3 sn'de kritik degerleri yazar. Kullanim: sh charge_mon.sh [adet]
N=${1:-10}
i=0
while [ $i -lt $N ]; do
  L=$(cat /sys/class/power_supply/battery/capacity 2>/dev/null)
  T=$(cat /sys/class/power_supply/battery/temp 2>/dev/null)
  I=$(cat /sys/class/power_supply/battery/current_now 2>/dev/null)
  V=$(cat /sys/class/power_supply/battery/voltage_now 2>/dev/null)
  C=$(cat /sys/class/power_supply/battery/constant_charge_current 2>/dev/null)
  U=$(cat /sys/class/power_supply/usb/real_type 2>/dev/null)
  UV=$(cat /sys/class/power_supply/usb/voltage_now 2>/dev/null)
  UI=$(cat /sys/class/power_supply/usb/input_current_settled 2>/dev/null)
  BQ=$(cat /sys/class/power_supply/bq2597x-standalone/ti_charge_mode 2>/dev/null)
  BQC=$(cat /sys/class/power_supply/bq2597x-standalone/ti_bus_current 2>/dev/null)
  BQT=$(cat /sys/class/power_supply/bq2597x-standalone/ti_die_temperature 2>/dev/null)
  BQF=$(cat /sys/class/power_supply/bq2597x-standalone/ti_fault_status 2>/dev/null)
  echo "$(date +%H:%M:%S) lvl=$L t=$T cur=$I v=$V fcc=$C usb=$U uv=$UV uicl=$UI bq_mode=$BQ bq_i=$BQC bq_t=$BQT bq_fault=$BQF"
  sleep 3
  i=$((i+1))
done
