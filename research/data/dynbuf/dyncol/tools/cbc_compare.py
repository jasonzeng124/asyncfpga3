#!/usr/bin/env python3
"""cbc_compare.py (helper dyncol 12-24; run from /tmp/bot/tmp/dc with cl/results = origin/claude/cluster's results/) -- item 5:
each dynbuf_milp_l3600{a,b} task's <algo>_<cp>.line (CBC 3600 s) against arms_all.tsv's 300 s arm (status, cycles_sum, cbc, hw md5)
-> cbc_l3600_compare.tsv; same_hw DIFF = the longer solve found another placement. pick_front / pick_arm = the v34.1b seed-1 pick."""
import csv, re, glob, os
D = "/tmp/bot/tmp/wt_dc/research/data/dynbuf/"
arms = {}
for l in open(D + "arms_all.tsv"):
    if l.startswith("#"): continue
    f = l.rstrip("\n").split("\t"); arms[(f[0], f[1], f[3])] = f
plc_hw = {}
for l in open(D + "placements.tsv"):
    if l.startswith("#"): continue
    f = l.rstrip("\n").split("\t"); plc_hw.setdefault((f[0], f[1]), {})[f[15][:8]] = f[5]
pk = {r["kernel"]: r for r in csv.DictReader(open("p3/pick_all.tsv"), delimiter="\t")}
tasks = {}
for l in open(D + "milp_tasks_l3600.tsv"):
    if l.startswith("#"): continue
    f = l.rstrip("\n").split("\t"); tasks[int(f[0])] = f
print("n\tkf\talgo_cp\tstatus300\tcyc300\tcbc300\thw300\tstatus3600\tcyc3600\tcbc3600\thw3600\tsame_hw\thw_is_staged_as\tpick_front\tpick_arm")
for d in sorted(glob.glob("cl/results/dynbuf_milp_l3600[ab]/*/"), key=lambda x: int(x.rstrip("/").split("/")[-1])):
    n = int(d.rstrip("/").split("/")[-1]); t = tasks[n]; kf, k, fr, algo, cp = t[1], t[2], t[4], t[6], t[7]
    arm = "%s_%s" % (algo, cp); a = arms.get((k, fr, arm))
    lp = os.path.join(d, arm + ".line"); L = open(lp).read() if os.path.exists(lp) else ""
    st = L.split("|")[2].strip() if L.count("|") > 2 else "no-line"
    cyc = (re.search(r"cycles_sum (\d+)", L) or [None, "-"])[1]; cbc = (re.search(r"cbc (\S+)", L) or [None, "-"])[1]; hw = (re.search(r"\| hw (\w+)", L) or [None, "-"])[1]
    p = pk.get(k, {})
    staged = plc_hw.get((k, fr), {}).get(hw, "-") if hw != "-" else "-"
    print("\t".join(map(str, [n, kf, arm, a[6] if a else "-", a[9] if a else "-", a[11] if a else "-", a[14][:8] if a else "-", st, cyc, cbc, hw,
          "same" if a and hw == a[14][:8] else ("DIFF" if hw != "-" else "-"), staged, p.get("B_pick", "-"), p.get("B_arm", "-")])))
