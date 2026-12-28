#!/usr/bin/env python3
# bitbody.py BIT... -- md5 of a .bit's payload (from the 0xAA995566 sync word on) and its header fields: the header holds
# the frames file's PATH (xc7frames2bit 'a' field), so the whole-file md5 differs between build directories.
import hashlib, sys
for p in sys.argv[1:]:
    b = open(p, 'rb').read(); i = b.find(b'\xaa\x99\x55\x66')
    h = b[:i]; a = h.find(b'\x00a'); n = int.from_bytes(h[a + 2:a + 4], 'big') if a >= 0 else 0
    print(hashlib.md5(b[i:]).hexdigest(), 'payload_from', i, 'size', len(b), 'a_field', h[a + 4:a + 4 + n].rstrip(b'\0').decode(errors='replace'), p)
