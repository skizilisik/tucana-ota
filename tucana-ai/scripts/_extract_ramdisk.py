#!/usr/bin/env python3
# boot img ramdisk bolumunu cikar
import struct, sys

src, out = sys.argv[1], sys.argv[2]
data = open(src, 'rb').read()
assert data[:8] == b'ANDROID!'
kernel_size, = struct.unpack_from('<I', data, 8)
ramdisk_size, = struct.unpack_from('<I', data, 16)
page_size, = struct.unpack_from('<I', data, 36)
def pages(n): return (n + page_size - 1) // page_size
off = page_size + pages(kernel_size) * page_size
open(out, 'wb').write(data[off:off+ramdisk_size])
print('ramdisk yazildi', out, ramdisk_size)
