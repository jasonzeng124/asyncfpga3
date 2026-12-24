#!/usr/bin/env python3
# revhash.py TREE... -- fnv1a64 (rulec_round.cc's) and md5[:8] of every file REV34 hashes, per tree
import sys, hashlib
F = ["research/tools/inplace/size_step.sh","research/tools/inplace/size_io.py","research/tools/corner_audit.py",
     "research/tools/corner_sdf.py","research/tools/ca_fast.py","research/tools/auto/merge_rules.py","cells/verify/tighten.py",
     "cells/verify/skew.py","cells/verify/_walkc.c","cells/verify/arb_fork.py","cells/gls/fid/xray_delay.py",
     "research/tools/station_row.py","research/tools/signoff_size.py","research/tools/signoff_audit.py",
     "research/tools/signoff_joindip.py","research/tools/signoff_netsplit.py","research/tools/auto/auto_size.sh"]
def fnv(b):
    h = 0xcbf29ce484222325
    for c in b:
        h ^= c; h = (h * 0x100000001b3) & 0xffffffffffffffff
    return h
for f in F:
    row = [f]
    for t in sys.argv[1:]:
        try: b = open(t + "/" + f, "rb").read(); row.append("0x%016xull/%s" % (fnv(b), hashlib.md5(b).hexdigest()[:8]))
        except OSError: row.append("missing")
    print("  ".join(row))
