#!/usr/bin/env bash
# p10.sh -- part 10 (station_row_report: one report-only field) check: B (signoff_verdict.sh, both corners, every vertex
# run's result.json) on the shipped mul_s1 route (2 station rows S per vertex) with parts 1-9 (wt_l34g) and with the v3
# stack (wt_l34n: + part 10; its other code differences are outside B). Every TSV / summary / gate file must be
# byte-identical and every result.json equal once the key "parts_terms" is dropped; parts_terms must appear on S rows only.
set -uo pipefail
. /tmp/bot/tmp/l34/tools/so_env.sh
RD=/tmp/bot/tmp/l34/so/routes/mul_s1/seed1; O=/tmp/bot/tmp/l34/p10
for t in wt_l34g wt_l34n; do rm -rf $O/$t; mkdir -p $O/$t
  /usr/bin/time -o $O/$t.time -f "%e s wall" taskset -c 19-21 /tmp/bot/tmp/$t/research/tools/verdict/signoff_verdict.sh $RD/pnr/soak_routed.json $RD/pnr/soak_xray.sdf $O/$t/B > $O/$t/B.txt 2>&1
  echo "$t B: $(tail -1 $O/$t/B.txt) | $(cat $O/$t.time)"; done
python3 - $O/wt_l34g/B $O/wt_l34n/B <<'PY'
import json, os, sys, filecmp
a, b = sys.argv[1:3]; nf = ne = 0; bad = []; pt = {}
def strip(o):
    if isinstance(o, dict): return {k: strip(v) for k, v in o.items() if k != "parts_terms"}
    if isinstance(o, list): return [strip(v) for v in o]
    return o
def count_pt(o, rules):
    if isinstance(o, dict):
        if "parts_terms" in o: rules[o.get("rule")] = rules.get(o.get("rule"), 0) + 1
        for v in o.values(): count_pt(v, rules)
    elif isinstance(o, list):
        for v in o: count_pt(v, rules)
for root, _, files in os.walk(a):
    for f in files:
        p = os.path.join(root, f); q = os.path.join(b, os.path.relpath(p, a))
        if f.endswith((".time", ".log")) or f == "time.txt": continue
        if not os.path.exists(q): bad.append("missing " + q); continue
        if f.endswith(".json"):
            ja, jb = json.load(open(p)), json.load(open(q))
            # the vertex cache records the code it ran (CODE): it differs by construction
            for j in (ja, jb):
                if isinstance(j, dict): j.pop("code", None)
            r = {}; count_pt(ja, {}); count_pt(jb, r)
            for k, v in r.items(): pt[k] = pt.get(k, 0) + v
            ne += 1
            if strip(ja) != strip(jb): bad.append("json differs beyond parts_terms: " + os.path.relpath(p, a))
        else:
            nf += 1
            if not filecmp.cmp(p, q, shallow=False): bad.append("differs: " + os.path.relpath(p, a))
print("p10: %d files byte-compared, %d json compared without parts_terms; parts_terms on rows by rule (v3): %s; differences: %d %s" % (nf, ne, pt, len(bad), bad[:6]))
print("p10 %s" % ("PASS" if not bad and set(pt) == {"S"} else "FAIL"))
PY
