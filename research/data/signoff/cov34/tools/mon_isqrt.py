#!/usr/bin/env python3
# PS_MON_GEN wrapper: cov34 monitor on iterative_sqrt's class-D crossing, bdc_muxn umux3 (+ a trace, see the end):
#  rule W: every acknowledge ua<k>.u (bd_c2: I0 a = j_k, I1 b = z_ack, I2 own q): z_ack's rise at its I1 pin (enable)
#          against the last change of its own output at its I2 feedback pin (data); kind=rise = the W margin before the
#          LUT arcs;
#  rule E: every decode top LUT the patched tighten.muxn_decode_sites (part D1) finds: its request pin (enable) against
#          its index / sub-decode pins (data); kind=rise = request after the index settled (E's margin at the pins).
import json, pathlib, re, sys
sys.path.insert(0, '/tmp/bot/tmp/cov34/scripts')
sys.path.insert(0, '/tmp/bot/tmp/wt_cov34q/cells/verify')
import latmon_gen
import tighten
cells = list(json.load(open(sys.argv[1]))["modules"].values())[0]["cells"]
nat = lambda x: [int(t) if t.isdigit() else t for t in re.split(r'(\d+)', x)]
specs = []
for k in sorted(cells, key=nat):
    if re.fullmatch(r"bridge_i\.udut\.umux3\.ua\d+\.u", k):
        ports = {cells[k]["attributes"].get("X_ORIG_PORT_" + p): p for p in cells[k]["connections"]}
        specs.append("cell=%s:%s:%s" % (k, ports["I1"], ports["I2"]))
nw = len(specs)
sites, notes = tighten.muxn_decode_sites(pathlib.Path(sys.argv[1]))
for parent, top, req, idx in sites:
    if parent != "bridge_i.udut.umux3":
        continue
    if top not in cells:
        sys.exit("mon_isqrt: decode cell %s not in the routed JSON" % top)
    specs.append("cell=%s:%s:%s" % (top, req.rsplit("/", 1)[1], "+".join(p.rsplit("/", 1)[1] for p in idx)))
if nw != 17 or len(specs) - nw != 17:
    sys.exit("mon_isqrt: %d acknowledges and %d decodes of umux3, 17 + 17 expected" % (nw, len(specs) - nw))
latmon_gen.main(sys.argv[1:4], specs)
# the FAST_MIN gensim run (2026-12-25 02:04) went x first on umux3.sel[16] at 2161911 ps, then sel[1] / sel[3] / ...:
# trace the decode cones of sel[16], sel[1] and sel[3] (top LUT pins and output, the drivers' pins) over 2150-2165 ns
import trace_gen
tops = [s_[1] for s_ in sites if s_[0] == "bridge_i.udut.umux3"]
lines = trace_gen.trace_lines(sys.argv[1], [tops[16], tops[1], tops[3]], 2150000, 2165000)
with open(sys.argv[3], "a") as f:
    f.write("\n".join(lines) + "\n")
