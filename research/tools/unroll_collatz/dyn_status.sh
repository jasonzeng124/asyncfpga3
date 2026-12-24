#!/usr/bin/env bash
# dyn_status.sh ROOT -- one line per research/tools/dyn38/run38.sh route under ROOT: phases done, nextpnr period, STA at
# the GLS band, the sweep so far (runs; the edge.sh-definition bracket: shortest period with every run PASS above any
# failure, and the longest failing period below it), and result.txt when finished.
RT=${1:?ROOT}
for W in "$RT"/*_s*/; do
  W=${W%/}; n=$(basename "$W")
  ph=$(tr '\n' ' ' < "$W/phases.txt" 2>/dev/null)
  pn=$(grep -oP 'period \K[0-9.]+' "$W/route/route.txt" 2>/dev/null)
  mb=$(grep -oP 'meas \(GLS band\) \K[0-9.]+' "$W/edge/sta.txt" 2>/dev/null)
  S=$W/edge/sweep/sweep.tsv; br="-"
  if [ -s "$S" ]; then
    br=$(python3 - "$S" <<'PY'
import sys, collections
ok = collections.defaultdict(lambda: True); n = 0
for ln in open(sys.argv[1]):
    f = ln.split("\t"); ok[int(f[0])] &= (f[2] == "PASS"); n += 1
ps = sorted(ok, reverse=True); e = ff = None
for p in ps:
    if ok[p]: e = p
    else: ff = p; break
print("runs %d, edge so far %s, first fail %s" % (n, e, ff))
PY
)
  fi
  echo "$n | phases: ${ph:-building} | nextpnr ${pn:-?} ns | STA(GLS band) ${mb:-?} ps | $br | $(cat "$W/result.txt" 2>/dev/null | cut -c1-60)"
done
