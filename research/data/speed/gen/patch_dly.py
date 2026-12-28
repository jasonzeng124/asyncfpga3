#!/usr/bin/env python3
"""patch_dly.py IN.bin OUT.bin IDX=VAL ... -- set delay-table entries (negative controls)."""
import sys, struct
a = bytearray(open(sys.argv[1], 'rb').read())
for kv in sys.argv[3:]:
    i, v = (int(x) for x in kv.split('='))
    struct.pack_into('<i', a, 68 + 4 * i, v)
open(sys.argv[2], 'wb').write(a)
