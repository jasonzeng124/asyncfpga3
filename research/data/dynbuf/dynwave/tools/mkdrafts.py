#!/usr/bin/env python3
"""mkdrafts.py BODY_SRC PART_TIMES.tsv OUTDIR -- the v34.1b re-judge drafts dynrj341b_*: the dynbuf wave body (BODY_SRC =
research/cluster/requests/dynbuf_f22c.sh: every dynbuf_* body has the same executable lines but NAME / RT) with NAME / RT
replaced and four guard lines after the patch loop; array / mem / time per part (PART_TIMES.tsv from part_times.py)."""
import sys, re, csv
SRC, PT, OUT = sys.argv[1:4]
body = open(SRC).read().split("\n")
i0 = next(i for i, l in enumerate(body) if l.startswith("NAME=dynbuf_f22c"))
body = body[i0:]
assert body[1].startswith("RT=research/data/dynbuf/routes_f22.tsv")
j = next(i for i, l in enumerate(body) if l.startswith("PMD5=$(cat $PS/*.patch"))
GUARDS = [
    'grep -q "driven on the board by a LUT whose function is that" cells/gls/fid/fasm2net.py || fail "fasm2net-constlut-fix-not-in-checkout"',
    'grep -q -- "--clock band" research/tools/static/dynsta_cols.sh || fail "dynsta-clock-band-not-in-patch-set"',
    'grep -q "def carry_di_lines" cells/gls/fid/xray_delay.py || fail "carry4-di-arcs-not-in-checkout"',
    'grep -qF \'.WRITE_MODE_B(\\"READ_FIRST\\")\' research/tools/dyn38/wrap38.py || fail "portb-read-first-not-in-checkout"',
]
body = body[:j] + GUARDS + body[j:]
k = body.index("set -uo pipefail")
body = body[:k + 1] + [
    "export LC_ALL=C   # the patch loop's glob order and PMD5 depend on collation (en_US sorts dyn_sta_check.patch before",
    "                  # dyn_sta.patch); the farm runs C, so every start-test must too (helper dynfair's finding, 12-23)"] + body[k + 1:]
pt ={r["part"]: r for r in csv.DictReader((l for l in open(PT) if not l.startswith("#")), delimiter="\t")}
# (name, routes file, part key in part_times, array, mem, priority note)
PARTS = [
    ("dynrj341b_1oma", "om", "oma", "1-35", "32G"), ("dynrj341b_1omb", "om", "omb", "36-275", "16G"),
    ("dynrj341b_1omc", "om", "omc", "276-385", "16G"),
    ("dynrj341b_2f20a", "f20", "f20a", "1-71", "32G"), ("dynrj341b_2f22a", "f22", "f22a", "1-29,31-71", "32G"),
    ("dynrj341b_2f22x", "f22", None, "30", "32G"),
    ("dynrj341b_3edn22", "edn22", "edn22", "1-20", "16G"),
    ("dynrj341b_3f20b", "f20", "f20b", "72-311", "16G"), ("dynrj341b_3f20c", "f20", "f20c", "312-551", "16G"),
    ("dynrj341b_3f20d", "f20", "f20d", "552-625", "16G"),
    ("dynrj341b_3f22b", "f22", "f22b", "72-311", "16G"), ("dynrj341b_3f22c", "f22", "f22c", "312-551", "16G"),
    ("dynrj341b_3f22d", "f22", "f22d", "552-719", "16G"),
    ("dynrj341b_4ompb", "ompb", "ompb", "1-84", "16G"),
    ("dynrj341b_5alta", "alt", "alta", "1-4", "32G"), ("dynrj341b_5altb", "alt", "altb", "5-128", "16G"),
]
OLD = {"om": "dynbuf_oma/omb/omc (+ dynbuf_omarc)", "f20": "dynbuf_f20a-d (+ dynbuf_f20cr, dynbuf_f20arc)",
       "f22": "dynbuf_f22a-d (+ dynbuf_f22arc)", "edn22": "dynbuf_edn22 (+ dynbuf_ednarc)", "ompb": "dynbuf_ompb",
       "alt": "dynbuf_alta/altb"}
def ntasks(a):
    n = 0
    for x in a.split(","):
        if "-" in x: s, e = x.split("-"); n += int(e) - int(s) + 1
        else: n += 1
    return n
for name, rt, key, arr, mem in PARTS:
    if key:
        r = pt[key]; t = int(r["time_min"])
        tline = ("TIME %d: 3 x the projected slowest row of this part (%s s, row %s), rounded up to 15 min; history = status.txt of "
                 "%s (keep/tools/part_times.py)." % (t, r["proj_max_s"], r["proj_max_row"], OLD[rt]))
        if rt == "om":
            tline += (" om rows never ran controls (oma / omb / omc at f095e385ee / f1a2454308, before 22c1cfb598): projected = om "
                      "seconds + the full GLS image (200 s, u8 400 s) + the slowest ctl wall of the same kernel / form in the "
                      "controlled waves, at least the slowest controlled row of the same kernel / form.")
    else:
        t = 720
        tline = ("TIME 720 (max): f22 row 30 (iterative_sqrt u8 front_u8b__fpl22_8) was still RUNNING in dynbuf_f22a at 18:47Z "
                 "12-23 after 4 h 26 min (its 70 peers: max 1228 s); no history, so the maximum, in its own request so that "
                 "dynrj341b_2f22a keeps a history-based limit.")
    hdr = [
        "#!/bin/bash",
        "#CLUSTER array=%s cores=2 mem=%s time=%d" % (arr, mem, t),
        "# %s: v34.1b RE-JUDGE of rows %s of research/data/dynbuf/routes_%s.tsv (%d tasks; task N = row N), DRAFTED by helper dynwave of" % (name, arr, rt, ntasks(arr)),
        "# cluster-research-34200543-1 (2026-12-23). FILE ONLY AT v34.1b (the four guards below refuse without it). REPLACES the rows of",
        "# %s: pass 2 collects results/dynrj341b_* ONLY (keep/README.md 'Collect'), never next to the old requests." % OLD[rt],
        "# WHY: v34.1b changes every Dynamatic period column: (a) dyn_sta --clock band (dyntool dd6d3965) moves sta_meas, the GLS",
        "# check's P, by -40..+29 ps on every row; (b) CARRY4 DI arcs in xray.sdf (dyntool a2e9ef93 / carrydi) raise sta_meas,",
        "# sta_so_slow and sta_so_crpr_u by 40-300 ps on ~200 of the 1242 CARRY4-critical rows and change the GLS image of every",
        "# route with a used DI pin; (c) port-B READ_FIRST (dyntool b716482e) changes the netlist, fasm and DIB window of every",
        "# WRAP38_PORTB=1 row. No Dynamatic route is cached (the farm keeps no SDF / fasm; \\$SHARED/rcache holds ours only), so",
        "# each row is rebuilt (deterministic: fasm_md5 must equal the old row's on non-port-B rows) and re-judged with its",
        "# controls (GLS at P = ceil(sta_meas/10)*10 PASS, at P/2 FAIL, flip): P moves on nearly every row (both ways), and the",
        "# old controls ran with pre-ctlfix tools (om rows: none at all).",
        "# BODY: dynbuf_f22c's executable lines, unchanged except NAME / RT, `export LC_ALL=C` after `set -uo pipefail` (as",
        "# research/tools/dynbuf/req/route_body.sh with dynwave_route_body_lc_all.patch), and four guard lines after the patch loop:",
        "# the fasm2net const-LUT fix (v34.1a), --clock band in the patched dynsta_cols.sh, carry_di_lines in xray_delay.py,",
        "# WRITE_MODE_B(\"READ_FIRST\") in wrap38.py -> status=FLOW-FAILED reason=<guard> without them. The DI part is carrydi's",
        "# (53b88ac2 or its landed version; 'def carry_di_lines' is in it and in dyntool's a2e9ef93) and lands with",
        "# dynwave_dynsta_xray_delay_recut.patch; without the re-cut the patch loop refuses (xray_delay.patch neither applies nor",
        "# is present). dynsta set md5 at v34.1b (C): 902edb1d502b if nothing else in research/data/static/patches/dynsta moves.",
        "# CHECK AT FILING: the guard tokens against the LANDED v34.1b; research/cluster/requests has no other dynrj341b_* file.",
        "# MEM %s (the original part's). %s" % (mem, tline),
        "# PREDICTION: keep/README.md 'PREDICTION' (per request; from dyntool's measured rows and the farm rows).",
        "# START-TEST: keep/README.md 'Start-tests' (the same executable lines on every part; S1 f22c 345, S2 f20c 408, S3 f22d 672, S4 om 196).",
    ]
    b = [l.replace("NAME=dynbuf_f22c", "NAME=%s" % name).replace("routes_f22.tsv", "routes_%s.tsv" % rt) for l in body]
    open("%s/%s.sh" % (OUT, name), "w").write("\n".join(hdr + b))
    print(name, arr, ntasks(arr), mem, t)
