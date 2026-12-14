#!/usr/bin/env python3
# TelephonyManager.getImei(I) / getDeviceId(I): bos sonuc -> diger slot
import os
F = '/tmp/fwj/smali_classes4/android/telephony/TelephonyManager.smali'
s = open(F, encoding='utf-8').read()

if 'IMEI_KS_FALLBACK' in s:
    print('zaten yamali')
    raise SystemExit(0)

# --- getImei(I) ---
old_imei = '''.method public whitelist getImei(I)Ljava/lang/String;
    .registers 5
'''
assert old_imei in s
s = s.replace(old_imei, '''.method public whitelist getImei(I)Ljava/lang/String;
    .registers 7
''', 1)

old_body = '''    invoke-direct {p0}, Landroid/telephony/TelephonyManager;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Landroid/telephony/TelephonyManager;->getAttributionTag()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p1, v2, p0}, Lcom/android/internal/telephony/ITelephony;->getImeiForSlot(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_14
'''
new_body = '''    invoke-direct {p0}, Landroid/telephony/TelephonyManager;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Landroid/telephony/TelephonyManager;->getAttributionTag()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, p1, v2, v3}, Lcom/android/internal/telephony/ITelephony;->getImeiForSlot(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    # IMEI_KS_FALLBACK: bos ise diger slotu dene
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_imei_ret

    xor-int/lit8 p1, p1, 0x1

    invoke-interface {v0, p1, v2, v3}, Lcom/android/internal/telephony/ITelephony;->getImeiForSlot(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_imei_ret
    :try_end_14
'''
assert old_body in s
s = s.replace(old_body, new_body, 1)

# --- getDeviceId(I) ---
old_dev = '''.method public whitelist getDeviceId(I)Ljava/lang/String;
    .registers 5
'''
assert old_dev in s
s = s.replace(old_dev, '''.method public whitelist getDeviceId(I)Ljava/lang/String;
    .registers 7
''', 1)

old_devbody = '''    iget-object p0, p0, Landroid/telephony/TelephonyManager;->mContext:Landroid/content/Context;

    .line 3017
    invoke-virtual {p0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object p0

    .line 3016
    invoke-interface {v1, p1, v2, p0}, Lcom/android/internal/telephony/IPhoneSubInfo;->getDeviceIdForPhone(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_18
'''
new_devbody = '''    iget-object p0, p0, Landroid/telephony/TelephonyManager;->mContext:Landroid/content/Context;

    .line 3017
    invoke-virtual {p0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object p0

    .line 3016
    invoke-interface {v1, p1, v2, p0}, Lcom/android/internal/telephony/IPhoneSubInfo;->getDeviceIdForPhone(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    # IMEI_KS_FALLBACK: bos ise diger slotu dene
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_dev_ret

    xor-int/lit8 p1, p1, 0x1

    invoke-interface {v1, p1, v2, p0}, Lcom/android/internal/telephony/IPhoneSubInfo;->getDeviceIdForPhone(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_dev_ret
    :try_end_18
'''
assert old_devbody in s
s = s.replace(old_devbody, new_devbody, 1)

open(F, 'w', encoding='utf-8').write(s)
print('TelephonyManager yamalandi (IMEI slot fallback)')
