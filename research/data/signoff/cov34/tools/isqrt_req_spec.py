#!/usr/bin/env python3
"""isqrt_req_spec.py ROUTED_JSON -- the sdf_neg.py LINK spec for the request pins of umux3's 17 decode top LUTs (as the
patched tighten.muxn_decode_sites finds them): cell=<top>:<req pin>,...  Used for rule E's fix control on
iterative_sqrt s1: extra delay on the request INTO the decode (what a sizer pad on that line does), not on the index."""
import pathlib, sys
sys.path.insert(0, '/tmp/bot/tmp/wt_cov34q/cells/verify')
import tighten
sites, notes = tighten.muxn_decode_sites(pathlib.Path(sys.argv[1]))
sp = ["cell=%s:%s" % (top, req.rsplit("/", 1)[1]) for parent, top, req, idx in sites if parent == "bridge_i.udut.umux3"]
if len(sp) != 17:
    sys.exit("isqrt_req_spec: %d decode tops of umux3, 17 expected" % len(sp))
print(",".join(sp))
