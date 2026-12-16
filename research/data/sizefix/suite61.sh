#!/bin/bash
# suite61.sh -- the sizing rule of wt_sz (step 2b) on rv5's 61 route inputs, both bands, under ruleval.sh's environment;
# compared with rv5's new/ (wt_rvn5, the checked tree): per band, the lines whose proposal differs, elements, wall.
O=/tmp/bot/runs/szfix/s61; mkdir -p $O
one() { d=$1; n=$(basename $d); C=$d/in/seed1; [ -d $C ] || return
  for b in 0.20 0.31; do t0=$(date +%s)
    BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 \
    CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_JOBS=2 \
      python3 /tmp/bot/wt_sz/research/tools/corner_audit.py "$C" --prefix bridge_i.udut. --band $b --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' \
        --guard-lo 0.90 --guard-hi 1.10 --out $O/$n/rule_$b > $O/$n.stdout_$b.txt 2>&1 < /dev/null
    echo $(( $(date +%s) - t0 )) > $O/$n.t_$b
  done
  python3 - "$d" "$O/$n" "$n" >> $O/rows.tsv <<'PY'
import sys
d, o, n = sys.argv[1:]
def rd(p):
    r = {}
    try:
        for l in open(p):
            f = l.rstrip("\n").split("\t")
            if len(f) > 2 and f[0].startswith("BD_SZ"):
                r[f[0]] = (int(f[2]), f[-1])
    except FileNotFoundError:
        return None
    return r
out = [n]
for b in ("0.20", "0.31"):
    a, z = rd("%s/new/rule_%s/lines.tsv" % (d, b)), rd("%s/rule_%s/lines.tsv" % (o, b))
    if a is None or z is None:
        out += ["NA", "", ""]; continue
    ch = [(m, a[m][0], z[m][0]) for m in a if m in z and a[m][0] != z[m][0]]
    out += [str(len(ch)), str(sum(x[2] - x[1] for x in ch)), " ".join("%s:%d->%d" % (m.replace("BD_SZ_BRIDGE_I_UDUT_", ""), x, y) for m, x, y in ch)[:300]]
    neg = sum(1 for l in open("%s/rule_%s/negative_sized.tsv" % (o, b))) - 1
    out += [str(neg)]
print("\t".join(out))
PY
}
export -f one; export O
ls -d /tmp/bot/runs/rv5/*/ | sed 's#/$##' | xargs -P 2 -I{} bash -c 'one {}'
echo done > $O/DONE
