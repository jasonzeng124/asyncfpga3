#!/usr/bin/env python3
"""neg_checks.py -- helper h13d's negative controls: each check this helper relies on, shown failing on an input that is
wrong by construction.
  N1  the flow row's reproduction of the farm's auto/search.txt (s13d_storage.py --farm-search): dot2 s1's graph against
      dot2 s2's search.txt must DIFFER (base 20646 vs 20885); against its own must REPRODUCE.
  N2  graph = measured period: a check.txt whose measured period is moved by +1 ps must no longer equal the graph's
      max cycle ratio (the comparison collect.py / analyze.sh read).
  N3  the A/B rule (ab.sh): a knob arm that changed nothing (measured = the base arm's P) must FAIL the rule.
"""
import sys, os, re, shutil, tempfile
sys.argv = [sys.argv[0]]
sys.path.insert(0, "/tmp/bot/tmp/s13d/scripts")
import s13d_storage as S  # noqa: E402
from whatif import G  # noqa: E402

B = "/tmp/bot/tmp/s13d"
res = []


def flow_row(d, sizes, farm):
    s = S.load_search(["--all-sites", "--buildable-only", "--wire", "1000"])
    g = G(d); g.use_aliases = True; g.stage_wire = 1000
    base = g.period()[0]
    cands = S.cands_of(s, g, sizes, ["--all-sites", "--buildable-only", "--wire", "1000"])
    ch, cur = S.greedy(s, g, cands, pairs=False)
    ft = open(farm).read()
    fb = int(re.search(r"^base (\d+) ps", ft, re.M).group(1))
    mc = re.search(r"^chosen: (.*) -> (\d+) ps", ft, re.M)
    fe = [] if mc.group(1).strip() == "-" else mc.group(1).split()
    return fb == round(base) and fe == ch and int(mc.group(2)) == round(cur)


d1 = B + "/eg_h13b/dot2_s1"
ok_own = flow_row(d1, B + "/farm/dot2_s1/sizes_0.vh", B + "/farm/dot2_s1/search.txt")
ok_other = flow_row(d1, B + "/farm/dot2_s1/sizes_0.vh", B + "/farm/dot2_s2/search.txt")
res.append(("N1 own search.txt reproduces", ok_own, True))
res.append(("N1 other seed's search.txt reproduces (must be False)", ok_other, False))

tmp = tempfile.mkdtemp(dir=B + "/t")
for f in ("nodes.tsv", "arcs.tsv", "kernel.v", "check.txt"):
    shutil.copy(os.path.join(d1, f), tmp)
c = open(tmp + "/check.txt").read()
m = re.search(r"period P = (\d+)", c)
open(tmp + "/check.txt", "w").write(c.replace(m.group(0), "period P = %d" % (int(m.group(1)) + 1)))
g = G(tmp); res.append(("N2 graph period == check.txt period (shifted +1 ps, must be False)", round(g.period()[0]) == g.P, False))
g = G(d1); res.append(("N2 graph period == check.txt period (as built)", round(g.period()[0]) == g.P, True))
shutil.rmtree(tmp)


def ab_rule(base, p0, p1000, meas):
    return (p0 - 1500 <= meas <= p1000 + 1500) and meas < base


res.append(("N3 A/B rule, knob arm = base arm (must be False)", ab_rule(20817, 19418, 19418, 20817), False))
res.append(("N3 A/B rule, dot2 s1 as measured", ab_rule(20817, 19418, 19418, 20278), True))
res.append(("N3 A/B rule, dot2 s2 as measured", ab_rule(21084, 19688, 19688, 18823), True))
res.append(("N3 A/B rule, dot2 s2 knob arm 1.6 ns slower than predicted (must be False)", ab_rule(21084, 19688, 19688, 19688 + 1600), False))
res.append(("N3 A/B rule, share_test_2 s3 as measured", ab_rule(35847, 25407, 25407, 24431), True))
res.append(("N3 A/B rule, share_test_2 s3 knob arm = the farm's single-step build 39453 (must be False)", ab_rule(35847, 25407, 25407, 39453), False))
bad = 0
for name, got, want in res:
    print("%-70s %-5s %s" % (name, got, "ok" if got == want else "UNEXPECTED"))
    bad += got != want
print("negative controls: %d / %d as required" % (len(res) - bad, len(res)))
sys.exit(1 if bad else 0)
