#!/usr/bin/env python3
"""tie_cmp.py A/result.json B/result.json -- rows of two tie_run.py results: keys only in one, margin changes, rule /
knob changes, text-only changes, rc, gap dispositions.  Prints one summary line."""
import json, sys
a, b = (json.load(open(p)) for p in sys.argv[1:3])
ka, kb = set(a["cons"]), set(b["cons"])
marg = [k for k in ka & kb if a["cons"][k][1] != b["cons"][k][1]]
rk = [k for k in ka & kb if a["cons"][k][1] == b["cons"][k][1] and a["cons"][k][:3:2] != b["cons"][k][:3:2]]
txt = [k for k in ka & kb if a["cons"][k][:3] == b["cons"][k][:3] and a["cons"][k][3] != b["cons"][k][3]]
neg = lambda r: sorted(k for k, c in r["cons"].items() if isinstance(c[1], int) and c[1] < 0)
print(f"rows {len(ka)}/{len(kb)} only_a {len(ka - kb)} only_b {len(kb - ka)} margin_changed {len(marg)} rule_or_knob_changed "
      f"{len(rk)} text_only {len(txt)} rc {a['rc']}/{b['rc']} gaps_same {sorted(map(tuple, a['gaps'])) == sorted(map(tuple, b['gaps']))} "
      f"neg_rows_same {neg(a) == neg(b)}")
for k in sorted(marg)[:5] + sorted(rk)[:3] + sorted(txt)[:3]:
    print("  ", k, a["cons"][k][:3], "|", b["cons"][k][:3])
