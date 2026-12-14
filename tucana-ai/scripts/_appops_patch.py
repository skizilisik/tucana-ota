#!/usr/bin/env python3
import os
F = os.path.expanduser('~/rebuild_work/fw/smali1/com/android/server/appop/AppOpsCheckingServiceImpl.smali')
s = open(F, encoding='utf-8').read()

anchor = '''.method public final getPackageMode(IILjava/lang/String;)I
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/appop/AppOpsCheckingServiceImpl;->mLock:Lcom/android/server/appop/AppOpsService;
'''
assert anchor in s, 'getPackageMode basi bulunamadi'

if ':cond_ksu' in s:
    print('zaten yamali')
else:
    patched = '''.method public final getPackageMode(IILjava/lang/String;)I
    .registers 6

    const-string v0, "com.samsung.android.app.smartcapture"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ksu

    const/4 v0, 0x0

    return v0

    :cond_ksu
    .line 1
    iget-object v0, p0, Lcom/android/server/appop/AppOpsCheckingServiceImpl;->mLock:Lcom/android/server/appop/AppOpsService;
'''
    s = s.replace(anchor, patched, 1)
    open(F, 'w', encoding='utf-8').write(s)
    print('getPackageMode yamalandi (smartcapture -> MODE_ALLOWED)')
