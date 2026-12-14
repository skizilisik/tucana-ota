#!/usr/bin/env python3
import os
F = os.path.expanduser('~/rebuild_work/fw/smali2/com/android/server/pm/InstallPackageHelper.smali')
s = open(F, encoding='utf-8').read()

anchor = '''    invoke-interface/range {v35 .. v43}, Landroid/content/pm/IASKSManager;->verifyASKStokenForPackage(Ljava/lang/String;Ljava/lang/String;J[Landroid/content/pm/Signature;Ljava/lang/String;Ljava/lang/String;Z)I

    .line 848
    .line 849
    .line 850
    move-result v0
'''
assert anchor in s, 'ASKS cagrisi bulunamadi'
if 'const/4 v0, -0x1\n    :try_end_352' in s or s.count('const/4 v0, -0x1') > 0 and 'ASKStoken' in s and 'move-result v0\n    const/4 v0, -0x1' in s:
    print('zaten yamali')
else:
    patched = anchor + '    const/4 v0, -0x1\n'
    s = s.replace(anchor, patched, 1)
    open(F, 'w', encoding='utf-8').write(s)
    print('ASKS bypass eklendi')
