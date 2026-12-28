#!/bin/bash
# dyn_local_check.sh -- after dyn_local.sh: (1) the patched search's edge.txt row against the farm's (results/dynedge38_a3/56),
# (2) every row of its sweep against the farm row of the same (period, META_SEED), (3) up to 3 runs the stop ended, rerun
# with 8acc13adfc's sweep38.sh (no stop): same verdict, the stopped log's DYNRES lines a prefix of the full log's, and the
# full judge's first wrong call among the stopped run's calls; (4) the negative control: the stop rule made defective
# (its judge run with --flip 0, so it sees a wrong call where there is none) on EDGE's META_SEED-0 period, which the farm
# recorded PASS -- the stopped verdict must differ from the record (the check must catch it).
set -uo pipefail
chmod +x /tmp/bot/edgesave/basesw/sweep38.sh /tmp/bot/edgesave/negsw/sweep38.sh 2>/dev/null
WD=$SHARED/helpers/edgesave; L=/tmp/bot/edgesave; W=$L/dl/dyn38/varshift_s4; REC=$L/tasks/dynedge38_a3_56
export TMPDIR=$L/tmp
echo "== (1) edge.txt row: farm (J=4, 8acc13adfc) vs local (J=3, edge38_scan.patch + sweep38_stop.patch)"
cat $REC/edge_row.txt; tail -1 $W/edge/edge.txt; head -1 $W/edge/edge.txt
a=$(cut -f1-11,13,14,17 $REC/edge_row.txt); b=$(tail -1 $W/edge/edge.txt | cut -f1-11,13,14,17)
[ "$a" = "$b" ] && echo "SAME: kernel seed nextpnr STA x4 EDGE FIRST_FAIL ratio calls negctl flipctl cycles" || echo "DIFFERENT"
echo "== (2) rows: local vs farm at the same (period, META_SEED)"
python3 - $W/edge/sweep/sweep.tsv $REC/rec.tsv <<'PY'
import sys
loc = [l.rstrip("\n").split("\t") for l in open(sys.argv[1]) if l.strip()]
rec = {(f[0], f[1]): f for f in (l.rstrip("\n").split("\t") for l in open(sys.argv[2]) if l.strip())}
n = same_v = same_pass = fail_prefix = notrec = 0; bad = []
for f in loc:
    r = rec.get((f[0], f[1]))
    if r is None:
        notrec += 1; print("  not in the farm record:", " ".join(f[:3]), "(ran %s of %s calls)" % (f[11], f[3])); continue
    n += 1
    if f[2] != r[2]:
        bad.append((f, r)); continue
    same_v += 1
    if f[2] == "PASS":
        same_pass += (f[2:12] == r[2:12])
    else:
        fail_prefix += (f[3] == r[3] and int(f[11]) <= int(r[11]) and int(f[4]) <= int(r[4]))
        print("  FAIL %s m%s: local ran %s right %s (wall %s s) | farm ran %s right %s (wall %s s)" % (f[0], f[1], f[11], f[4], f[12], r[11], r[4], r[12]))
print("rows %d (+%d not recorded): same verdict %d; PASS rows identical in columns 3-12: %d; FAIL rows with calls equal and ran / right <= the farm's: %d; verdict differs: %d" % (n, notrec, same_v, same_pass, fail_prefix, len(bad)))
for f, r in bad: print("  DIFFERS", f, r)
PY
echo "== (3) stopped runs rerun without the stop (8acc13adfc's sweep38.sh)"
st=$(grep -l "stopped=1" $W/edge/sweep/p*_m*.log 2>/dev/null | head -3)
echo "runs the stop ended: $(grep -l "stopped=1" $W/edge/sweep/p*_m*.log 2>/dev/null | wc -l)"
for lg in $st; do
  b=$(basename $lg .log); p=${b#p}; p=${p%_m*}; m=${b##*_m}
  F=$L/full/$b; rm -rf $F; mkdir -p $F
  DYN38_META_SEED=$m DYN38_J=1 $L/basesw/sweep38.sh $W $F $p > /dev/null
  python3 - $lg $F/$b.log $W/edge/sweep/$b.judge $F/$b.judge <<'PY'
import re, sys
s, f, sj, fj = (open(x, errors="replace").read() for x in sys.argv[1:5])
ds = re.findall(r"^DYNRES .*$", s, re.M); df = re.findall(r"^DYNRES .*$", f, re.M)
first_bad = min(int(x) for x in re.findall(r"^  call (\d+) ", fj, re.M))
ts = int(re.search(r"t_end=(\d+)", s).group(1)); tf = int(re.search(r"t_end=(\d+)", f).group(1))
print("  %s: stopped run %d DYNRES lines, a prefix of the full run's %d: %s; verdicts %s / %s; full judge's first wrong call %d is among the stopped run's calls (last %d; the stop polls every 5 s, so it may end a few calls later): %s; simulated %.3g of %.3g ps (%.0f%% cut)" % (
    sys.argv[1].split("/")[-1], len(ds), len(df), ds == df[:len(ds)], re.search(r"VERDICT (\w+)", sj).group(1), re.search(r"VERDICT (\w+)", fj).group(1),
    first_bad, len(ds) - 1, first_bad <= len(ds) - 1, ts, tf, 100.0 * (tf - ts) / tf))
PY
done
echo "== (4) negative control: a defective stop rule on EDGE's period (farm: PASS)"
E=$(tail -1 $W/edge/edge.txt | cut -f8); N=$L/negrun; rm -rf $N; mkdir -p $N
DYN38_META_SEED=0 DYN38_J=1 $L/negsw/sweep38.sh $W $N $E > /dev/null
echo "  farm row: $(awk -F'\t' -v p=$E '$1 == p && $2 == 0' $REC/rec.tsv | cut -f1-12 | tr '\t' ' ')"
echo "  defective-stop row: $(cut -f1-12 $N/sweep.tsv | tr '\t' ' ')"
v=$(cut -f3 $N/sweep.tsv 2>/dev/null); case "$v" in PASS) echo "  NOT CAUGHT";; FAIL) echo "  CAUGHT: the verdict (FAIL) differs from the farm's PASS";; *) echo "  NO RESULT (the control did not run)";; esac
