#!/usr/bin/env python3
"""mkroutes_x8.py -- writes research/data/kwin/routes_x8.tsv (run at the repo root): the x8 routes flow v32 ships, one line per
(kernel, seed) of research/data/headline38/u8m_rule.txt's "x8 ships on N (kernel, seed): ..." line, in routes_kw.tsv's
columns (kw_body.sh reads them): n set kernel seed form spec ref lat_ship_rec src est_min cost_src.
  spec  research/data/unroll8/specs/K_sS.spec (the x8 route; board_rebuild.sh rebuilds it, INPLACE)
  ref   research/data/speed/gen/suite/ref/K_sS_u8.ref (the packed vvp reference of its x8 edge: u8edge farm results, or a
        local edge's rows only -> kw_task.sh v3's rows-only path); none -> n '-' (not tasked), src says why
  lat_ship_rec  the reference's lat_ship; src  the reference's source dir (its first line); est_min NA (kwin_ship_x8's time
        is one figure from the x8 farm history, mkreq_x8.py)
Then ONE negative-control line (set neg): xorshift s2 x8 (the cheapest x8 rebuild: 7 min in ship_v32s234x8) with
research/data/kwin/neg/xorshift_s2_x8_negtrims.spec -- the shipped spec (TRIMS=-) but TRIMS = neg/xorshift_s2_x8_negtrims.txt,
one line that trims one delay line 4 taps below the rebuilt route's size (BD_SZ_BRIDGE_I_UDUT_UCMPI0 = 5: the rebuild's
sizer ends it at 9, chains_final.tsv; a trim can only shorten, mkrung.sh refuses 13); its reference is rows-only ("trims ship NONE"), so
ship's trims come from that spec and the bits must miss rungmd5 ship 1343aab2: expected NO-CHECK (gs: "rung ship bits fasm
X, the reference judged 1343aab2").  Not a table row."""
import os, re
D = "research/data/kwin"
line = [l for l in open("research/data/headline38/u8m_rule.txt") if l.startswith("x8 ships on ")][0]
pairs = line.split(":", 1)[1].split()
out = ["# n\tset\tkernel\tseed\tform\tspec\tref\tlat_ship_rec\tsrc\test_min\tcost_src (mkroutes_x8.py; v32's x8 ship list = "
       "research/data/headline38/u8m_rule.txt; n = the task number in kwin_ship_x8; ref '-' = not tasked)"]
n = 0
for p in pairs:
    k, s = re.match(r"(.+)_s(\d+)$", p).groups()
    spec = "research/data/unroll8/specs/%s_s%s.spec" % (k, s)
    ref = "research/data/speed/gen/suite/ref/%s_s%s_u8.ref" % (k, s)
    if not os.path.exists(spec):
        raise SystemExit("no spec " + spec)
    if os.path.exists(ref):
        t = open(ref).read()
        m = re.search(r"^result .*?lat_ship=(\S+)", t, re.M)
        h = t.splitlines()[0].split(" from ", 1)[1]   # "dir PATH" or "TREE:PATH @ SHA"
        src = os.path.basename(h.split(" @ ")[0].split(":")[-1].split()[-1])
        n += 1
        rows_only = "rows-only" if re.search(r"^run ship_m0 verdict_md5 NONE ", t, re.M) else "full"
        out.append("\t".join([str(n), "h", k, s, "x8", spec, ref, m.group(1) if m else "NA", "%s(%s)" % (src, rows_only), "NA", "x8-history"]))
    else:
        out.append("\t".join(["-", "h", k, s, "x8", spec, "-", "NA", "no-x8-reference(no-edge-ran-on-this-route)", "NA", "-"]))
n += 1
out.append("\t".join([str(n), "neg", "xorshift", "2", "x8", D + "/neg/xorshift_s2_x8_negtrims.spec",
                      "research/data/speed/gen/suite/ref/xorshift_s2_u8.ref", "NA", "NEG(TRIMS-one-line-added:expect-NO-CHECK)", "NA", "x8-history"]))
open(D + "/routes_x8.tsv", "w").write("\n".join(out) + "\n")
print("routes_x8.tsv: %d tasks (%d routes + 1 NEG), %d not tasked" % (n, n - 1, len(pairs) - (n - 1)))
