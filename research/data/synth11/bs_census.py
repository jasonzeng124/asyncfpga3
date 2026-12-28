#!/usr/bin/env python3
"""bs_census.py RC... -- per routed-file cache entry ($SHARED/rcache/o_*.rc): cells whose nextpnr name contains a backslash
(the names cells/gls/fid/xray_delay.py and fasm2net.py un-escape wrongly before keep/sdf_unescape.patch), split into
kernel (bridge_i.udut.*) and harness, by cell type.  Reads only the routed JSON member."""
import json, subprocess, sys, collections, os
for rc in sys.argv[1:]:
    name = os.path.basename(rc)[:-3]
    lst = subprocess.run(['bash', '-c', 'zstd -dc "%s" | tar -t' % rc], capture_output=True, text=True).stdout.split()
    rj = [x for x in lst if x.endswith('_routed.json') and x.startswith('hw/')]
    if not rj: print(name, 'no routed json'); continue
    out = subprocess.run(['bash', '-c', 'zstd -dc "%s" | tar -xO "%s"' % (rc, rj[0])], capture_output=True).stdout
    d = json.loads(out)
    k = collections.Counter(); h = collections.Counter()
    for m in d['modules'].values():
        for cn, c in m['cells'].items():
            if '\\' in cn:
                (k if 'udut' in cn else h)[c['type']] += 1
    print('%-60s kernel %-40s harness %s' % (name[:60], dict(k) or '-', dict(h) or '-'))
