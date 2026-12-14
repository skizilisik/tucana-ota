import io
p = r'D:\MiNote10\OneUI8\docs\ROM_CHANGES.md'
s = io.open(p, encoding='utf-8', errors='replace').read()
old = '| APatch Manager kimlik dogrulama | ? COZULDU (G10)'
new = '| APatch Manager kimlik dogrulama | \u2705 COZULDU (G10)'
if old in s:
    s = s.replace(old, new)
    io.open(p, 'w', encoding='utf-8', newline='').write(s)
    print('DUZELTILDI')
elif new in s:
    print('zaten dogru')
else:
    print('satir bulunamadi')
