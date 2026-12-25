#!/usr/bin/env bash
# if3cmp.sh -- P3 / P7: rule F's rows on research's evidence route if_loop_3 x2 s1 round 1 (runs/polf/ref/if3_r1: the
# tarball's routed.json / xray.sdf, sizes = size_io.py cur at the spec's start) against research's own table
# research/data/signoff/polf/evidence/if3_r1/f_{slow,fast}.tsv (margin_pol = polf, margin_head = the blind walk), from
# rulec_size --signoff C --base-only: polf (--no-fprime --no-elem-arc), blind (--no-polf ...), and elem_arc on.
# Out runs/polf/if3cmp/ (rows) and scratch/polf/if3cmp.txt (summary).  CPUs 6-7, nice 10.
set -u
N=$HOME/dev2/proj/afpga-npnr; R=$N/runs/polf/ref/if3_r1; O=$N/runs/polf/if3cmp; B=$N/runs/polf/npnr/xilinx/rulec/rulec_size
E=$N/runs/polf/res/research/data/signoff/polf/evidence/if3_r1
mkdir -p $O
for c in slow fast; do
  for m in pol blind elem; do
    case $m in pol) X="--no-fprime --no-elem-arc";; blind) X="--no-polf --no-fprime --no-elem-arc";; elem) X="--no-fprime";; esac
    D=$O/${m}_$c; rm -rf $D; mkdir -p $D
    nice -n 10 taskset -c 6,7 $B --signoff $c --xray $R/route/pnr/soak_xray.sdf --json $R/route/pnr/soak_routed.json \
      --sizes $R/route/pnr/sizes.vh --out $D/out --netsplit $R/rule_$c/netsplit.json --so-dump $D/dump --py-round \
      --line-order cpython --set-order cpython --route $R/route --prefix bridge_i.udut. --pad-stall 10 --base-only $X > $D/log 2>&1 \
      || echo "rulec_size $m $c rc=$?" >> $O/err
    grep "^F " $D/dump/base.tsv | awk -F'\t' '{sub(/^F /,"",$1); print $1"\t"$5}' | sort > $O/${m}_$c.tsv
    rm -rf $D/out/signoff_m*.sdf
  done
done
python3 - $O $E > $N/scratch/polf/if3cmp.txt <<'PY'
import sys
O, E = sys.argv[1:3]
def rd(p): return dict(l.rstrip("\n").split("\t") for l in open(p))
for c in ("slow", "fast"):
    res = {}
    for ln in open("%s/f_%s.tsv" % (E, c)):
        if ln.startswith("#"): continue
        w = ln.rstrip("\n").split("\t")
        res[w[1]] = (int(w[6]), int(w[7]))          # margin_head, margin_pol
    pol, bl, el = (rd("%s/%s_%s.tsv" % (O, m, c)) for m in ("pol", "blind", "elem"))
    def cnt(mine, k):
        eq = [b for b in res if b in mine and int(float(mine[b])) == res[b][k]]
        ne = [(b, res[b][k], mine.get(b)) for b in res if b not in eq]
        return eq, ne
    pe, pn = cnt(pol, 1); be, bn = cnt(bl, 0)
    moved = sum(1 for b in res if res[b][0] != res[b][1])
    print("%s: research F rows %d (pol != head on %d); C++ rows polf %d / blind %d" % (c, len(res), moved, len(pol), len(bl)))
    print("  polf    = research margin_pol  on %d/%d %s" % (len(pe), len(res), pn[:4] if pn else ""))
    print("  blind   = research margin_head on %d/%d %s" % (len(be), len(res), bn[:4] if bn else ""))
    print("  extra C++ rows not in research's table: polf %s" % sorted(set(pol) - set(res))[:4])
    d = [(b, pol[b], el[b]) for b in pol if b in el and pol[b] != el[b]]
    sg = [x for x in d if (int(float(x[1])) < 0) != (int(float(x[2])) < 0)]
    print("  elem_arc on: %d/%d rows move (%s), sign changes %d; min margin polf %d, elem %d" % (
        len(d), len(pol), ", ".join("%s %s->%s" % (b.replace("bridge_i.udut.", ""), x, y) for b, x, y in d[:6]), len(sg),
        min(int(float(v)) for v in pol.values()), min(int(float(v)) for v in el.values())))
PY
cat $N/scratch/polf/if3cmp.txt; [ -s $O/err ] && cat $O/err
