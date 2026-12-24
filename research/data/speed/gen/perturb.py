#!/usr/bin/env python3
"""perturb.py NETLIST DELAYS_IN DELAYS_OUT WNET DPS -- negative control: add DPS ps to the D of the ICBUF driving WNET.
The structure hash is kept, so the compiled simulator accepts the table: only the one arc differs."""
import sys, struct, re
net, din, dout, wnet, dps = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4], int(sys.argv[5])
# ICBUF k = the k-th ICBUF instance in netlist order (gen_sim.build: D[k] is ICBUF k's D)
k = -1; idx = None
for line in open(net):
    if line.lstrip().startswith('ICBUF'):
        k += 1
    m = re.search(r'\.O\((\w+)\)', line) if k >= 0 else None
    if m and line.lstrip().startswith('ICBUF') and m.group(1) == wnet:
        idx = k
if idx is None:
    raise SystemExit('no ICBUF drives %s on one line; check the netlist format' % wnet)
b = bytearray(open(din, 'rb').read())
n = struct.unpack_from('<I', b, 64)[0]
v = struct.unpack_from('<i', b, 68 + 4 * idx)[0]
struct.pack_into('<i', b, 68 + 4 * idx, v + dps)
open(dout, 'wb').write(b)
print('ICBUF #%d (-> %s): D %d -> %d ps' % (idx, wnet, v, v + dps))
