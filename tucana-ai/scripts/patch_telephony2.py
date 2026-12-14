#!/usr/bin/env python3
# TelephonyManager: "0" / 15 sifir IMEI degerlerini gecersiz say + no-arg getDeviceId -> slot IMEI
F = '/tmp/fwj/smali_classes4/android/telephony/TelephonyManager.smali'
s = open(F, encoding='utf-8').read()

if 'IMEI_KS_FALLBACK2' in s:
    print('zaten yamali')
    raise SystemExit(0)

# ---------- 1) getImei(I): "0" / 15 sifir da fallback tetiklesin ----------
old_imei = '''    # IMEI_KS_FALLBACK: bos ise diger slotu dene
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_imei_ret

    xor-int/lit8 p1, p1, 0x1

    invoke-interface {v0, p1, v2, v3}, Lcom/android/internal/telephony/ITelephony;->getImeiForSlot(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_imei_ret
'''
new_imei = '''    # IMEI_KS_FALLBACK2: bos / "0" / 15 sifir ise diger slotu dene
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :imei_do_fallback

    const-string v4, "0"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :imei_do_fallback

    const-string v4, "000000000000000"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_imei_ret

    :imei_do_fallback
    xor-int/lit8 p1, p1, 0x1

    invoke-interface {v0, p1, v2, v3}, Lcom/android/internal/telephony/ITelephony;->getImeiForSlot(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_imei_ret
'''
assert s.count(old_imei) == 1, 'getImei(I) blogu bulunamadi'
s = s.replace(old_imei, new_imei, 1)

# ---------- 2) getDeviceId(I): ayni kontrol + attribution tag'i koru ----------
old_reg = '''.method public whitelist getDeviceId(I)Ljava/lang/String;
    .registers 7
'''
new_reg = '''.method public whitelist getDeviceId(I)Ljava/lang/String;
    .registers 8
'''
assert s.count(old_reg) == 1, 'getDeviceId(I) method basligi bulunamadi'
s = s.replace(old_reg, new_reg, 1)

old_tag = '''    .line 3017
    invoke-virtual {p0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object p0

    .line 3016
    invoke-interface {v1, p1, v2, p0}, Lcom/android/internal/telephony/IPhoneSubInfo;->getDeviceIdForPhone(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
'''
new_tag = '''    .line 3017
    invoke-virtual {p0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object p0

    move-object v4, p0

    .line 3016
    invoke-interface {v1, p1, v2, p0}, Lcom/android/internal/telephony/IPhoneSubInfo;->getDeviceIdForPhone(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
'''
assert s.count(old_tag) == 1, 'getDeviceId(I) attribution blogu bulunamadi'
s = s.replace(old_tag, new_tag, 1)

old_dev = '''    # IMEI_KS_FALLBACK: bos ise diger slotu dene
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_dev_ret

    xor-int/lit8 p1, p1, 0x1

    invoke-interface {v1, p1, v2, p0}, Lcom/android/internal/telephony/IPhoneSubInfo;->getDeviceIdForPhone(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_dev_ret
'''
new_dev = '''    # IMEI_KS_FALLBACK2: bos / "0" / 15 sifir ise diger slotu dene
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :dev_do_fallback

    const-string v5, "0"

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :dev_do_fallback

    const-string v5, "000000000000000"

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_dev_ret

    :dev_do_fallback
    xor-int/lit8 p1, p1, 0x1

    invoke-interface {v1, p1, v2, v4}, Lcom/android/internal/telephony/IPhoneSubInfo;->getDeviceIdForPhone(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_dev_ret
'''
assert s.count(old_dev) == 1, 'getDeviceId(I) fallback blogu bulunamadi'
s = s.replace(old_dev, new_dev, 1)

# ---------- 3) no-arg getDeviceId(): slot IMEI yoluna yonlendir ----------
start = s.index('.method public whitelist getDeviceId()Ljava/lang/String;')
end = s.index('.end method', start) + len('.end method')
new_method = '''.method public whitelist getDeviceId()Ljava/lang/String;
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    # IMEI_KS_FALLBACK2: no-arg getDeviceId -> slot IMEI (diger slot yedekli)
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getSlotIndex()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/telephony/TelephonyManager;->getImei(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method'''
s = s[:start] + new_method + s[end:]

open(F, 'w', encoding='utf-8').write(s)
print('TelephonyManager IMEI_KS_FALLBACK2 yamasi uygulandi')
