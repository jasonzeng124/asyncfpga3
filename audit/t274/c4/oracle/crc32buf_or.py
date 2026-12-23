#!/usr/bin/env python3
"""auditor c4: crc32buf oracle from kernels/crc32buf/crc32buf.c / .h read by hand: per call the words lo, hi (len =
hi:lo), buf[256] (BYTE = low 8 bits), crc_32_tab[256]; crc = 0xFFFFFFFF; crc = tab[(crc ^ b) & 0xff] ^ (crc >> 8);
the return (int)(~crc ^ (~crc >> 32)) on a 64-bit DWORD whose upper half is 0 is crc itself."""
import sys
w = [int(x, 16) for ln in open(sys.argv[1]) if not ln.startswith("//") for x in ln.split()]
assert len(w) % 514 == 0, len(w)
for k in range(len(w) // 514):
    c = w[514 * k: 514 * (k + 1)]
    n = c[0] | (c[1] << 32)
    buf, tab = c[2:258], c[258:514]
    crc = 0xFFFFFFFF
    for i in range(n):
        crc = tab[(crc ^ (buf[i] & 0xFF)) & 0xFF] ^ (crc >> 8)
    lo = (~crc) & 0xFFFFFFFFFFFFFFFF
    print("%08x" % ((lo ^ (lo >> 32)) & 0xFFFFFFFF))
