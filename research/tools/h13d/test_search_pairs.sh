#!/bin/bash
# test_search_pairs.sh [SEARCH_PY] -- the pair look-ahead in the flow's storage search (research/data/h13d/pair_search/
# search_pairs.patch) against helper h13d's reference rows: SEARCH_PY (default research/tools/eventgraph/search.py), run as
# auto_size.sh runs it (--all-sites --buildable-only --wire 1000), on helper h13b's graphs of dot2 s1-4 / memsum s1, s3, s4
# (research/data/h13b/loops/graphs, flow column; stride-2 graphs folded with fold_stride.py as auto_size.sh does) with each
# farm row's sizes (pair_search/sizes/), must choose exactly the edits and period of h13d's pair_b1000 row
# (research/data/h13d/analyses/K_sS.s13d.json).  Exit 0 = 7 / 7 equal.  NEG: the unpatched search.py fails on 3 / 7 (dot2
# s1 / s2 / s4, where no single edit gains 300 ps and a pair does).  Run from the top of a checkout.  main, 2026-12-25.
R=$PWD; SP=${1:-$R/research/tools/eventgraph/search.py}; T=$(mktemp -d); bad=0
for ks in dot2_s1 dot2_s2 dot2_s3 dot2_s4 memsum_s1 memsum_s3 memsum_s4; do
  D=$R/research/data/h13b/loops/graphs/${ks}_flow; GD=$D
  if grep -q "stride [2-9]" "$D/check.txt"; then GD=$T/fold_$ks; python3 "$R/research/tools/eventgraph/fold_stride.py" "$D" "$GD" > /dev/null 2>&1 || GD=$D; fi
  python3 "$SP" "$GD" "$R/research/data/h13d/pair_search/sizes/$ks.vh" --all-sites --buildable-only --wire 1000 > "$T/$ks.txt" 2>&1
  python3 - "$R/research/data/h13d/analyses/$ks.s13d.json" "$T/$ks.txt" "$ks" <<'PY' || bad=$((bad + 1))
import json, re, sys
r = [x for x in json.load(open(sys.argv[1]))["rows"] if x["row"] == "pair_b1000"][0]
m = re.search(r"^chosen: (.*) -> (\d+) ps", open(sys.argv[2]).read(), re.M)
ch = [] if not m or m.group(1).strip() == "-" else m.group(1).split()
ok = bool(m) and ch == r["edits"] and int(m.group(2)) == round(r["period"])
print("%-10s %s: chosen %d edits -> %s ps; h13d pair_b1000 %d edits -> %.0f ps" % (sys.argv[3], "ok  " if ok else "DIFF",
      len(ch), m.group(2) if m else "?", len(r["edits"]), r["period"]))
sys.exit(0 if ok else 1)
PY
done
rm -rf "$T"; echo "test_search_pairs: $((7 - bad)) / 7 equal"; [ $bad = 0 ]
