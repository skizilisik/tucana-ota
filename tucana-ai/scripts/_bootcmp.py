#!/usr/bin/env python3
import hashlib, struct, sys

def parse(path):
    with open(path, 'rb') as f:
        data = f.read()
    assert data[:8] == b'ANDROID!', path
    kernel_size, = struct.unpack_from('<I', data, 8)
    ramdisk_size, = struct.unpack_from('<I', data, 16)
    second_size, = struct.unpack_from('<I', data, 24)
    page_size, = struct.unpack_from('<I', data, 36)
    hdr_version, = struct.unpack_from('<I', data, 40)
    dtb_size = 0
    if hdr_version >= 1 and len(data) >= 1640:
        dtb_size, = struct.unpack_from('<I', data, 1632)
    def pages(n): return (n + page_size - 1) // page_size
    off = page_size
    kernel = data[off:off+kernel_size]; off += pages(kernel_size)*page_size
    ramdisk = data[off:off+ramdisk_size]; off += pages(ramdisk_size)*page_size
    second = data[off:off+second_size]; off += pages(second_size)*page_size
    dtb = data[off:off+dtb_size]
    cmdline = data[608:608+512].split(b'\x00')[0].decode(errors='replace')
    print(path)
    print('  page_size:', page_size, 'hdr:', hdr_version)
    print('  kernel :', kernel_size, hashlib.md5(kernel).hexdigest())
    print('  ramdisk:', ramdisk_size, hashlib.md5(ramdisk).hexdigest())
    print('  second :', second_size, hashlib.md5(second).hexdigest())
    print('  dtb    :', dtb_size, hashlib.md5(dtb).hexdigest())
    print('  cmdline:', cmdline[:120])

parse(sys.argv[1])
parse(sys.argv[2])
