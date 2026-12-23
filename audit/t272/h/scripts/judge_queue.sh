#!/bin/bash
# judge_queue.sh QUEUE_TSV OUT_TSV -- for every finished rebuild of the queue: farm fasm md5 vs mine, my hold STA vs the
# farm's hold_exact / nfail, per-pin classes and the DS187 / lead-225 re-judgement (hold_mine.py), one line per row
H=/tmp/bot/t272/h; CL=/tmp/bot/t272/cl/results
echo -e "tag\tkernel\tform\tsame_route\tfarm_exact\tmine_exact\tfarm_nfail\tmine_nfail\tD_pins\tLUT\tbypass\tother\tds187_row\tds187_worst\tlead225_row\tds187B_row\tcqfix_nfail\tcqfix_worst\tclasses" > "$2"
while IFS=$'\t' read -r RT N TAG K F FR ENV _ _; do
  O=$H/runs/$TAG/out; [ -f "$O/result.txt" ] || { echo -e "$TAG\t$K\t$F\tNOT-BUILT" >> "$2"; continue; }
  W=${TAG%_*}; FD=$CL/dynbuf_$W/$N/result.txt
  B=$(ls -d $O/dyn38/*_s* 2>/dev/null | head -1)
  if ! grep -q "^status=OK" $O/result.txt || [ -z "$B" ]; then echo -e "$TAG\t$K\t$F\tREBUILD:$(cut -c1-60 $O/result.txt)" >> "$2"; continue; fi
  m=$(python3 -I $H/scripts/hold_mine.py "$B" "$O/crpr.json" "$H/out/pins/$TAG.tsv" 2>&1)
  python3 -I - "$TAG" "$K" "$F" "$O/result.txt" "$FD" "$H/out/pins/$TAG.tsv" "$m" >> "$2" <<'PY'
import csv, re, sys
tag, k, f, mine_r, farm_r, pins, m = sys.argv[1:8]
kv = lambda p: dict(re.findall(r"(\S+?)=(\S*)", open(p).read()))
a, b = kv(mine_r), kv(farm_r)
mm = re.search(r"worst exact (\S+) at \S+; fail by pin: (\{[^}]*\}); classes: (\{.*\}); cqfix: launches \d+, nfail (\d+), worst (\S+)", m)
P = list(csv.DictReader(open(pins), delimiter="\t"))
d = [p for p in P if p["class"] != "non-FF"]
ds = [float(p["slack_ds187"]) for p in d if p["slack_ds187"] != "-"]
und = [p for p in d if p["slack_ds187"] == "-"]
ds_row = "FAIL" if any(x < 0 for x in ds) else ("UNDECIDED" if und else "PASS")
dsB = [p for p in d if p["slack_ds187_B"] != "-"]
dsB_row = "FAIL" if any(float(p["slack_ds187_B"]) < 0 for p in dsB) or any(p["class"] == "non-FF" for p in P) else ("UNDECIDED" if len(dsB) < len(d) else "PASS")
lead_row = "FAIL" if any(float(p["slack_lead225"]) < 0 for p in d) or any(p["class"] == "non-FF" for p in P) else "PASS"
c = {}
for p in d:
    c[p["class"]] = c.get(p["class"], 0) + 1
print("\t".join(map(str, [tag, k, f, a.get("fasm_md5") == b.get("fasm_md5"), b.get("hold_exact_ps"), mm.group(1) if mm else "?",
                          b.get("hold_nfail_exact"), sum(eval(mm.group(2)).values()) if mm else "?", len(d), c.get("LUT", 0),
                          c.get("bypass", 0), len(d) - c.get("LUT", 0) - c.get("bypass", 0), ds_row,
                          "%.0f" % min(ds) if ds else "-", lead_row, dsB_row, mm.group(4) if mm else "?", mm.group(5) if mm else "?", mm.group(3) if mm else m[-200:]])))
PY
done < "$1"
