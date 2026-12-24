#!/usr/bin/env python3
"""route_key.py ROUTED_JSON FILE... -- 16 hex naming what research/../cells/gls/fid/xray_delay.py reads of one route: the
routed JSON with every SLICE_LUTX's INIT parameter and BD_TRIM_WAS attribute dropped, then each FILE byte for byte (the
caller passes the SDF and xray_delay.py itself).  genfast, 2026-12-23: the rungs of an edge (research/tools/ouredge/
mkrung.sh -> research/tools/auto/trim_lines.py --partial) differ from one another in exactly those two fields of LUT
cells (checked on digitsum s4: ship vs d4, 19 LUTs, nothing else in the JSON differs), and xray_delay.py reads neither
(it reads NEXTPNR_BEL, the nets' ROUTING, and only DSP48E1 / RAMB18E1 parameters), so every rung of a route has the same
prjxray SDF (byte-identical on the 7 rungs of digitsum s4) while gls_cache.sh's key (the whole JSON) differs per rung.
Any other difference -- a PIP, a placement, a cell, a parameter of another cell type -- gives another key."""
import hashlib
import json
import sys

j = json.load(open(sys.argv[1]))
for m in j.get('modules', {}).values():
    for c in m.get('cells', {}).values():
        if c.get('type') == 'SLICE_LUTX':
            c.get('parameters', {}).pop('INIT', None)
            c.get('attributes', {}).pop('BD_TRIM_WAS', None)
h = hashlib.md5(json.dumps(j, sort_keys=True, separators=(',', ':')).encode())
for f in sys.argv[2:]:
    with open(f, 'rb') as fh:
        h.update(b'\0' + hashlib.md5(fh.read()).digest())
print(h.hexdigest()[:16])
