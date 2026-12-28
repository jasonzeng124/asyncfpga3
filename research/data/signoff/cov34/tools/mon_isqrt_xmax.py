#!/usr/bin/env python3
# PS_MON_GEN wrapper (trace only, no monitor): where does the x that iterative_sqrt s1 FAST_MIN shows first at
# umux3.sel[16]'s decode top LUT (2161911 ps, window 0) come from?  Trace the decode cones of sel[16], sel[1], sel[3]
# (top LUT pins / output and the drivers' pins, trace_gen depth 2) from t = 0 to 3520000 ps (SLOW_MAX copy): were the index pins x since
# startup, or defined and then late?
import pathlib, sys
sys.path.insert(0, '/tmp/bot/tmp/cov34/scripts')
sys.path.insert(0, '/tmp/bot/tmp/wt_cov34q/cells/verify')
import tighten, trace_gen
sites, notes = tighten.muxn_decode_sites(pathlib.Path(sys.argv[1]))
tops = [s_[1] for s_ in sites if s_[0] == "bridge_i.udut.umux3"]
if len(tops) != 17:
    sys.exit("mon_isqrt_x: %d decodes of umux3, 17 expected" % len(tops))
L = ["`timescale 1ps/1ps"] + trace_gen.trace_lines(sys.argv[1], [tops[16], tops[1], tops[3]], 0, 3520000)
open(sys.argv[3], "w").write("\n".join(L) + "\n")
