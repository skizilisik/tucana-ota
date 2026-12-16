#!/system/bin/sh
# Kontrollu hizli sarj denetleyicisi (bq2597x charge pump)
# Kullanim: charge_ctrl.sh status | save | restore | monitor [adet] | pump_on
PS=/sys/class/power_supply
BQ=$PS/bq2597x-standalone
BAT=$PS/battery
USB=$PS/usb
MAIN=$PS/main
BASE=/data/local/tmp/charge_baseline.txt
LOG=/data/local/tmp/charge_ctrl.log
MAXT=380    # 38.0 C pil sicakligi ust siniri
MAXDT=550   # 55.0 C bq die ust siniri

log() { echo "$(date +%H:%M:%S) $*" | tee -a $LOG; }
rd() { cat "$1" 2>/dev/null; }
wr() { echo "$2" > "$1" 2>/dev/null; }

status() {
  log "lvl=$(rd $BAT/capacity) t=$(rd $BAT/temp) cur=$(rd $BAT/current_now) v=$(rd $BAT/voltage_now) fcc=$(rd $BAT/constant_charge_current)"
  log "usb=$(rd $USB/real_type) uv=$(rd $USB/voltage_now) uicl=$(rd $USB/input_current_settled) pdv=$(rd $USB/pd_voltage_max)"
  log "bq_present=$(rd $BQ/present) bq_en=$(rd $BQ/charging_enabled) bq_mode=$(rd $BQ/ti_charge_mode) bq_i=$(rd $BQ/ti_bus_current) bq_v=$(rd $BQ/ti_bus_voltage) bq_t=$(rd $BQ/ti_die_temperature) bq_f=$(rd $BQ/ti_fault_status)"
}

save() {
  : > $BASE
  for n in charging_enabled ti_charge_mode ti_bypass_mode_enable; do echo "$n=$(rd $BQ/$n)" >> $BASE; done
  for n in force_main_icl force_main_fcc; do echo "main_$n=$(rd $MAIN/$n)" >> $BASE; done
  log "baseline kaydedildi: $BASE"
  cat $BASE
}

restore() {
  [ -f $BASE ] || { log "baseline yok"; return; }
  while IFS='=' read -r k v; do
    case $k in
      main_*) wr $MAIN/${k#main_} "$v" ;;
      *) wr $BQ/$k "$v" ;;
    esac
  done < $BASE
  log "eski degerler geri yazildi"
  status
}

safe() {
  [ "$(rd $USB/online)" = "1" ] || { log "HATA: sarj aleti bagli degil"; return 1; }
  L=$(rd $BAT/capacity); T=$(rd $BAT/temp)
  [ -n "$L" ] && [ "$L" -le 80 ] || { log "HATA: pil seviyesi $L > 80 (test icin dusuk olmali)"; return 1; }
  [ -n "$T" ] && [ "$T" -lt $MAXT ] || { log "HATA: pil sicakligi $T >= $MAXT"; return 1; }
  return 0
}

monitor() {
  N=${1:-10}; i=0
  while [ $i -lt $N ]; do
    T=$(rd $BAT/temp); DT=$(rd $BQ/ti_die_temperature); F=$(rd $BQ/ti_fault_status)
    log "izle t=$T dt=$DT fault=$F bat_i=$(rd $BAT/current_now) bq_i=$(rd $BQ/ti_bus_current) bq_mode=$(rd $BQ/ti_charge_mode)"
    [ -n "$T" ] && [ "$T" -ge 400 ] && { log "ACIL: pil sicakligi $T"; return 1; }
    [ -n "$DT" ] && [ "$DT" -gt $MAXDT ] 2>/dev/null && { log "ACIL: bq die $DT"; return 1; }
    [ "$F" != "0" ] && { log "ACIL: bq fault $F"; return 1; }
    sleep 2; i=$((i+1))
  done
  return 0
}

case "$1" in
  status) status ;;
  save) save ;;
  restore) restore ;;
  monitor) monitor $2 ;;
  pump_on)
    safe || exit 1
    save
    log "pompa aciliyor (charging_enabled=1, ti_charge_mode=1)"
    wr $BQ/charging_enabled 1
    wr $BQ/ti_charge_mode 1
    monitor 8 || { restore; exit 1; }
    log "pompa acik - durum:"
    status ;;
  boost)
    ICL=${2:-2000000}; FCC=${3:-3000000}
    safe || exit 1
    log "boost: force_main_icl=$ICL force_main_fcc=$FCC"
    wr $MAIN/force_main_icl $ICL
    wr $MAIN/force_main_fcc $FCC
    monitor 6 || { restore; exit 1; }
    log "boost sonrasi:"
    status ;;
  *) echo "kullanim: $0 status|save|restore|monitor [adet]|pump_on"; exit 1 ;;
esac
