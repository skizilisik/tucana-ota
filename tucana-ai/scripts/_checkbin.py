import zipfile, re
z = zipfile.ZipFile(r'D:\MiNote10\OneUI8\oneui8-tucana-XMF4XXXS1AZK9-202611161431-complete.zip')
data = z.read('META-INF/com/google/android/update-binary')
z.close()
for token in [b'run_program', b'package_extract_file', b'set_perm', b'mount', b'unmount']:
    print(token.decode(), '->', token in data)
