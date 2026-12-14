#!/system/bin/sh
echo "=== SIM durumu ==="
getprop gsm.sim.state
getprop gsm.operator.num
getprop persist.radio.multisim.config
echo "=== varsayilan SIM ayarlari ==="
settings get global multi_sim_data_call
settings get global multi_sim_voice_call
settings get global multi_sim_sms
settings get global phone1_on
settings get global phone2_on
echo "=== sub bilgileri ==="
dumpsys isub 2>/dev/null | grep -E 'mSubId|SubInfo|simSlotIndex|displayName' | head -20
echo "=== telephony registry ==="
dumpsys telephony.registry 2>/dev/null | grep -E 'mDefault|defaultSubId|phoneId' | head -10
