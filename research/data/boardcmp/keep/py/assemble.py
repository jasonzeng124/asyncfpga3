#!/usr/bin/env python3
"""assemble.py OUTDIR -- matches.tsv, model_error.tsv, never_on_silicon.tsv from the scans (helper boardcmp, 2026-12-23).
Inputs (all made by this helper's scripts from git, no simulation): board_routes.tsv / board_calls.tsv (scan_board.py,
origin/claude/board), ours_routes.tsv / ours_calls.tsv (scan_ours.py, the kwin requests the table builder reads),
kwin_board.tsv (cmp_kwin.py), judge_grep.txt (git grep of every board sdf over claude/cluster results/*/*/result.txt),
kt/ (research/tools/static/mk_kernel_table.sh without its fetch), research/data/boardtool/board_vs_model_rows.txt,
research/data/dynsil/board/edges.tsv + item 64's DYNEDGE_SUMMARY lines, research/data/suite/board/v32s234/."""
import csv, collections, math, re, statistics as st, sys, os, subprocess
sys.path.insert(0, os.path.dirname(__file__))
from gitcat import Cat
B = "/tmp/bot/tmp/boardcmp/"; O = sys.argv[1]; R = "/tmp/bot/repo/"
cat = Cat()
rd = lambda p: list(csv.DictReader(open(p), delimiter="\t"))
board = rd(B + "board_routes.tsv"); ours = rd(B + "ours_routes.tsv"); kb = rd(B + "kwin_board.tsv")
kt = {r["kernel"]: r for r in rd(B + "kt/kernel_table.tsv")}
same = {"digitsum": "digitdiv"}
# ---- farm judge by sdf
judge = collections.defaultdict(list)
for l in open(B + "judge_grep.txt"):
    m = re.match(r"[^:]+:results/([^/]+)/([^/]+)/result.txt:(\S+) (\d+) status=(\S+).*?\bsdf=([0-9a-f]{8})", l)
    if m: judge[m.group(6)].append((f"{m.group(1)}/{m.group(2)}", m.group(3), m.group(4), m.group(5)))
# ---- item 79 specs by sdf
i79 = {}
for part in ("PART1", "PART2"):
    for nm in (cat.show("origin/claude/research", f"research/data/suite/board/v32s234/{part}.txt") or "").split("\n"):
        nm = nm.strip()
        if nm and not nm.startswith("#"):
            sp = cat.show("origin/claude/research", f"research/data/suite/board/v32s234/{nm}.spec") or ""
            g = dict(re.findall(r"^(SDF|FASM)=(\S+)", sp, re.M))
            i79[g.get("SDF")] = (part, nm, g.get("FASM"))
left = {}
for l in (cat.show("origin/claude/research", "research/data/suite/board/v32s234/LEFT_OUT.tsv") or "").split("\n"):
    if l and not l.startswith("#"):
        f = l.split("\t"); left[f[2]] = (f[0], f[4], f[5][:90])
V32OWN = {"if_convert_s2", "if_convert_s3", "if_convert_s4", "loop_path_s3", "loop_path_s4", "nested_loop_s2", "nested_loop_s3",
          "nested_loop_s4", "single_loop_s2", "single_loop_s3", "single_loop_s4"}
def first_form(b, form):
    if "item79" not in b["item"]:
        return "-"
    if b["name"] in V32OWN:
        return "FIRST ON SILICON: v32 store-only / if-converted x2 (a21)"
    if form in ("p8", "x8"):
        return f"FIRST ON SILICON: form {form}"
    return "-"
# ---- kwin match per board dir
kbd = collections.defaultdict(list)
for r in kb: kbd[r["board_dir"]].append(r)
# ---- matches.tsv
H = ["item", "board_dir", "route_name", "kernel", "seed", "sdf", "trimmed_fasm", "bit", "board_verdict", "board_calls",
     "match_kind", "matched_to", "how", "confidence", "today_table", "farm_judges_same_sdf", "form_note"]
mo = open(O + "/matches.tsv", "w"); mo.write("\t".join(H) + "\n")
cnt = collections.Counter()
for b in board:
    m = re.search(r"board_rebuild: (\S+) seed (\d+)", b["rebuild_line"])
    k, s = (m.group(1), m.group(2)) if m else (re.sub(r"_s\d+$", "", b["name"]), (re.search(r"_s(\d+)$", b["name"]) or [None, "?"])[1])
    js = judge.get(b["sdf"], [])
    jtxt = ",".join(sorted({j[0] for j in js})[:4]) + (f" (+{len({j[0] for j in js}) - 4})" if len({j[0] for j in js}) > 4 else "") if js else "-"
    row = dict(item=b["item"], board_dir=b["dir"], route_name=b["name"], kernel=k, seed=s, sdf=b["sdf"], trimmed_fasm=b["fasm"],
               bit=b["bit"], board_verdict=b["verdict"], board_calls=b["ncalls"], farm_judges_same_sdf=jtxt)
    if b["dir"] in kbd:
        x = kbd[b["dir"]][0]
        row.update(match_kind="kwin-route", matched_to=f"{x['kwin_route']} (result {x['kwin_res']}, {x['kernel']} s{x['seed']} {x['form']}, kwin {x['kwin_status']})",
                   how=(b["rebuild_line"] + " = kwin spec SDF / kwin rebuild sdf; " if "SHIPPED" in b["rebuild_line"] else "board rebuild.txt sdf = kwin spec SDF = kwin rebuild sdf; ") + x["match"].split(", ", 1)[1],
                   form_note=first_form(b, x["form"]),
                   confidence="exact (sdf + trimmed fasm md5)" if "DIFF" not in x["match"] else "sdf only (fasm differs)", today_table=x["table"])
    elif b["sdf"] != "NA" and js:
        row.update(match_kind="farm-judge", matched_to=",".join(sorted({j[0] for j in js})), form_note=first_form(b, "x2"),
                   how=(b["rebuild_line"] + "; = farm judge result.txt sdf=" if "SHIPPED" in b["rebuild_line"] else "board rebuild.txt sdf = farm judge result.txt sdf= (trimmed fasm not in result.txt)"),
                   confidence=("BITCFG (desk) + SHIPPED.tsv sdf/fasm" if "SHIPPED" in b["rebuild_line"] else "sdf md5 (8 hex) only"),
                   today_table=("v32's own route, shipped; no kwin re-time (table NO-REQUEST): no model figure" if b["name"] in V32OWN else "older route (not a kwin/table route: no kwin spec has this sdf)"))
    elif b["sdf"] != "NA":
        row.update(match_kind="rebuild-md5-only", matched_to="-", how="board rebuild.txt sdf / trimmed fasm; no farm result line names this sdf",
                   confidence="route identity = md5s only", today_table="older route (no kwin spec has this sdf)")
    else:
        row.update(match_kind="no-md5", matched_to="-", how="no rebuild.txt in this dir (a ladder rung, a wide-vector rerun of the same bits, or a hand run): named by the item README only",
                   confidence="none from md5", today_table="older route / experiment")
    cnt[row["match_kind"]] += 1
    mo.write("\t".join(str(row.get(h, "-")) for h in H) + "\n")
# Dynamatic item 64
D64 = "results/2026-12-03-item64-dynamatic-collatz-edge"
dfasm = {"1": "e0efc16f", "2": "c3ead2da", "3": "3af280ef", "4": "1dabd349"}; dbit = {"1": "a7755a80", "2": "7631d30a", "3": "660402af", "4": "ee053780"}
for s in "1234":
    mo.write("\t".join([D64.split("/")[1], f"{D64}/seed{s}", f"dynb_s{s}", "collatz", s, "NA", dfasm[s], dbit[s], "DYNEDGE_PASS", "330x16 freq",
                        "dynamatic-board-route", f"research/data/dynsil/board/s{s}/dynb_top.bit (Dynamatic collatz x2, hw.mlir c51ac076, nextpnr 6e5d224472232d5d, --freq 250)",
                        "item 64 README: rebuild BIT OK + REBUILD OK, fasm md5 as listed; bit md5 from the sync word (sS/md5.txt)",
                        "exact (fasm + bit md5)", "older route: today's Dynamatic collatz pick is p8/front_p8 on npnr_a21 (dynsta_a21a 20-23); item 64's are the board-wrapper top on 6e5d", "-", "-"]) + "\n")
cnt["dynamatic-board-route"] += 4
print("matches:", dict(cnt))
# ---- model_error.tsv (long format)
ME = ["row_type", "side", "basis", "kernel", "seed", "form", "item", "route", "table_state", "n_calls", "silicon", "model", "unit",
      "ratio", "ratio_lo", "ratio_hi", "samples", "src", "form_note"]
me = open(O + "/model_error.tsv", "w"); me.write("\t".join(ME) + "\n")
def w(**d): me.write("\t".join(str(d.get(h, "-")) for h in ME) + "\n")
per = collections.defaultdict(list)
for x in kb:
    if x["r_konly_meas"] == "NA": continue
    rt = f"sdf {x['sdf']} fasm {x['board_fasm']}"
    src = f"claude/board:{x['board_dir']}/board.log BENCHRES; claude/cluster:results/{x['kwin_res']}/kwin_meas.tsv + kwin_smax.tsv (per batch, same op0/op1)"
    base = dict(row_type="route", side="ours", kernel=x["kernel"], seed=x["seed"], form=x["form"], item=x["item"].split("-")[3] if x["item"].count("-") >= 3 else x["item"],
                route=rt, table_state=x["table"], n_calls=x["n_common"] + ("" if x["check_sum_kwin"] == "ok" else " (subset of the GLS call set: calls with identical inputs)"),
                samples=("1 board run, 64 runs/call (latmin of 64; GLS latmin of 2)" if "item79" in x["item"] else "1 board run (2 runs/call, latmin)"), src=src,
                form_note=("FIRST ON SILICON: form " + x["form"]) if "item79" in x["item"] and x["form"] in ("p8", "x8") else "-")
    kk = same.get(x["kernel"], x["kernel"])
    w(basis="konly_meas: silicon kernel-only est. (board - GLS bench share) / kwin_meas", silicon=x["si_konly_est_ns"], model=x["gls_kwin_meas_ns"], unit="ns (call-set sum)",
      ratio=x["r_konly_meas"], ratio_lo=x["r_konly_meas_lo"], ratio_hi=x["r_konly_meas_hi"], **base)
    w(basis="bench_meas: board latmin x 12 / GLS latmin x 12 at meas (like for like, bench incl.)", silicon=x["board_bench_ns"], model=x["gls_bench_meas_ns"], unit="ns (call-set sum)",
      ratio=x["r_bench_meas"], ratio_lo=x["r_bench_meas"], ratio_hi=x["r_bench_meas"], **base)
    w(basis="konly_smax: silicon kernel-only est. / kwin_smax (the table's SLOW_MAX headline)", silicon=x["si_konly_est_ns"], model=x["gls_kwin_smax_ns"], unit="ns (call-set sum)",
      ratio=x["r_konly_smax"], ratio_lo="%.4f" % ((float(x["si_konly_est_ns"]) - float(x["konly_bound_ns"])) / float(x["gls_kwin_smax_ns"])),
      ratio_hi="%.4f" % ((float(x["si_konly_est_ns"]) + float(x["konly_bound_ns"])) / float(x["gls_kwin_smax_ns"])), **base)
    w(basis="bench_smax: board / GLS latmin x 12 at SLOW_MAX (bench incl.)", silicon=x["board_bench_ns"], model=x["gls_bench_smax_ns"], unit="ns (call-set sum)",
      ratio=x["r_bench_smax"], ratio_lo=x["r_bench_smax"], ratio_hi=x["r_bench_smax"], **base)
    for c in ("r_konly_meas", "r_bench_meas", "r_konly_smax", "r_bench_smax"):
        per[("K:" + c, kk)].append((float(x[c]), x["table"].startswith("PICK"), f"s{x['seed']}{x['form']}" + ("@79" if "item79" in x["item"] else "")))
# basis E: boardtool rows (older + item 75), with file line numbers
fam = {"67s1": "v20", "67s2": "v20", "73": "v28", "73b-s2": "v28", "74": "tf", "68a": "v22", "69": "v24", "71": "u4", "75": "v29", "68b": "tree"}
P = "research/data/boardtool/board_vs_model_rows.txt"
for ln, l in enumerate(open(R + P), 1):
    if l.startswith("#") or l.startswith("item\t"): continue
    f = l.rstrip("\n").split("\t")
    if len(f) < 15: continue
    item, route, form, n, bns, dns, bd, mns, bm, ko, sl, sns, bs = f[:13]
    k = route.rsplit("_s", 1)[0]; s = route.rsplit("_s", 1)[1]
    for basis, mod, rat in (("edge_meas: board / edge-task SHIP rung GLS at meas (bench incl.)", mns, bm), ("edge_smax: board / smax_ours SHIP rung at SLOW_MAX (bench incl.)", sns, bs),
                            ("draws: board / farm judge (median over band-corner draws; bench incl.)", dns, bd)):
        if rat == "NA": continue
        w(row_type="route", side="ours", basis=basis, kernel=k, seed=s, form=form, item=item, route=route, table_state="older (flow " + fam.get(item, "?") + ")" if item != "75" else "item 75 (see konly rows)",
          n_calls=n, silicon=bns, model=mod.split("(")[0], unit="ns (call-set sum)", ratio=rat, ratio_lo=rat, ratio_hi=rat, samples="1 board run", src=f"{P}:{ln}")
        per[("E:" + basis.split(":")[0], same.get(k, k))].append((float(rat), False, f"{item}/s{s}"))
# basis M: item 63 (v16) and item 62 (v14 s2-4) measured-band GLS per route
for lab, p in (("M16 item63 v16", "research/data/corner/measband_v16/cmp.txt"), ("M14 item62 v14s234", "research/data/corner/measband_v14s234/cmp.txt")):
    for ln, l in enumerate(open(R + p), 1):
        f = l.split()
        if len(f) == 3 and f[1].isdigit():
            w(row_type="route", side="ours", basis=f"{lab}: board / GLS at meas, summed cycles= (bench incl.)", kernel=f[0], seed=f[1], form="x2", item=lab.split()[1],
              route=f"{f[0]}_s{f[1]}", table_state="older (flow " + lab.split()[2] + ")", n_calls="-", silicon="-", model="-", unit="ratio of sums",
              ratio=f[2], ratio_lo=f[2], ratio_hi=f[2], samples="1 board run", src=f"{p}:{ln}")
            per[("M:" + lab.split()[0], same.get(f[0], f[0]))].append((float(f[2]), False, f"s{f[1]}"))
# Dynamatic item 64
E64 = "research/data/dynsil/board/edges.tsv"
ed = rd(R + E64)
summ = {}
for s in "1234":
    t = cat.show("origin/claude/board", f"{D64}/seed{s}/dynb_s{s}.log") or ""
    for i, l in enumerate(t.splitlines(), 1):
        if l.startswith("DYNEDGE_SUMMARY"):
            g = dict(re.findall(r"(\w+)=(\S+)", l)); summ[s] = (float(g["edge_mhz"]), float(g["lowest_fail_mhz"]), i)
for i, e in enumerate(ed, 2):
    s = e["seed"]; fe, ff, li = summ[s]; pe, pf = 1e6 / fe, 1e6 / ff
    src = f"claude/board:{D64}/seed{s}/dynb_s{s}.log:{li} (DYNEDGE_SUMMARY); {E64}:{i}"
    for basis, mod in (("dyn_edge_vs_sta_meas: silicon edge period / dyn_sta period at the measured band (sta_meas_gls_ps)", e["sta_meas_gls_ps"]),
                       ("dyn_edge_vs_sta_smax: silicon edge period / dyn_sta period at SLOW_MAX", e["sta_slowmax_ps"]),
                       ("dyn_edge_vs_gls_edge: silicon edge period / routed GLS edge at meas", e["edge_ps"])):
        m = float(mod)
        w(row_type="route", side="dynamatic", basis=basis, kernel="collatz", seed=s, form="x2 (board wrapper, 6e5d)", item="64", route=f"fasm {dfasm[s]} bit {dbit[s]}",
          table_state="older (not today's a21 p8 pick)", n_calls="330 per freq", silicon="%.1f" % pe, model="%.1f" % m, unit="ps period",
          ratio="%.4f" % (pe / m), ratio_lo="%.4f" % (pf / m), ratio_hi="%.4f" % (pe / m), samples="1 sweep (grid step 3-7 %: true edge in [lo, hi])", src=src)
        per[("D:" + basis.split(":")[0], "collatz")].append((pe / m, False, f"s{s}"))
# kernel summaries
for (basis, k), v in sorted(per.items()):
    x = [a for a, _, _ in v]; l = [math.log(a) for a in x]
    w(row_type="kernel", side="dynamatic" if basis.startswith("D:") else "ours", basis=basis, kernel=k, seed=",".join(c for _, _, c in v), n_calls="-",
      ratio="%.4f" % math.exp(st.mean(l)), ratio_lo="%.4f" % min(x), ratio_hi="%.4f" % max(x), samples=f"n={len(x)} routes (geomean, min, max)",
      table_state="picks: %d of %d" % (sum(p for _, p, _ in v), len(v)) if basis.startswith("K:") else "-", src="the route rows above")
# suite-level summaries
agg = collections.defaultdict(list)
for (basis, k), v in per.items():
    for a, p, c in v: agg[basis].append(a); (agg[basis + " [today's picks only]"].append(a) if p else None)
for basis, x in sorted(agg.items()):
    l = [math.log(a) for a in x]
    w(row_type="summary", side="dynamatic" if basis.startswith("D:") else "ours", basis=basis, kernel="ALL", n_calls="-", ratio="%.4f" % math.exp(st.mean(l)),
      ratio_lo="%.4f" % min(x), ratio_hi="%.4f" % max(x), samples=f"n={len(x)} routes; median {st.median(x):.4f}; sd(log) {st.pstdev(l):.4f}", src="the route rows above")
    print("summary", basis, len(x), "%.4f" % math.exp(st.mean(l)), "%.4f..%.4f" % (min(x), max(x)))
# ---- never_on_silicon.tsv: today's picks (ours) and Dynamatic's picks
NO = ["side", "kernel", "set", "table_status", "form", "seed", "route", "sdf", "on_silicon", "model_error_from_board", "board_item_that_would_cover", "note"]
no = open(O + "/never_on_silicon.tsv", "w"); no.write("\t".join(NO) + "\n")
merged = {}
for lab in ("kwin_ship", "kwin_ship_x8", "kwin_ship_cmp", "kwin_ship_cpl"):
    for r in ours:
        if r["label"] != lab or r["set"] not in ("h", "v"): continue
        key = (r["kernel"], r["seed"], r["form"]); old = merged.get(key)
        if old is None or r["status"] == "OK" or (old["status"] != "OK" and r["status"] != "MISSING"): merged[key] = r
onsil = collections.defaultdict(list)
for x in kb: onsil[x["sdf"]].append(x)
stat = collections.Counter(); kern = collections.defaultdict(set)
for k, t in kt.items():
    if t["status"] in ("NO-ROUTE",): continue
    if t["ours_form"] in ("-", "NA", ""):
        no.write("\t".join(["ours", k, t["set"], t["status"], "-", "-", "-", "-", "no table figure", "-", "-", (t["why"] or t["notes"])[:160]]) + "\n")
        stat["ours: kernel with no pick"] += 1; continue
    picks = [r for (kk, s, f), r in merged.items() if same.get(kk, kk) == k and f == t["ours_form"] and r["status"] == "OK"]
    for r in sorted(picks, key=lambda r: (r["kernel"], int(r["seed"]) if r["seed"].isdigit() else 0)):
        xs = [x for x in onsil.get(r["spec_sdf"], []) if x["board_fasm"] in (r["spec_fasm"], r["rebuild_fasm"]) and x["kwin_route"] == f"{r['label']}:{r['line']}"]
        on = "YES: " + "; ".join(f"{x['item']} ({x['board_verdict']})" for x in xs) if xs else "no"
        mea = "; ".join(f"{x['item'][11:17]} konly_meas {x['r_konly_meas']} smax {x['r_konly_smax']} n={x['n_common']}" if x["r_konly_meas"] != "NA" else f"{x['item'][11:17]}: none (no call with the GLS's inputs)" for x in xs) or "-"
        cov = "-"
        if on == "no":
            if r["spec_sdf"] in i79:
                p, nm, fa = i79[r["spec_sdf"]]
                cov = f"item 79 {p.lower()} ({nm}; fasm {'=' if fa in (r['spec_fasm'], r['rebuild_fasm']) else '!='} kwin's)"
            elif r["spec"] in left:
                cov = f"none: item 79 LEFT_OUT ({left[r['spec']][1]})"
            else:
                cov = "none filed"
        no.write("\t".join(["ours", r["kernel"], t["set"], t["status"], r["form"], r["seed"], f"{r['label']}:{r['line']} {r['spec']}", r["spec_sdf"], on, mea, cov, f"kwin {r['res_src']}"]) + "\n")
        stat[("ours on silicon" if on != "no" else "ours never: " + cov.split(" (")[0].split(":")[0])] += 1
        kern[on != "no"].add(k)
# Dynamatic picks
di = rd(B + "kt/dyn_route_info.tsv")
for k, t in kt.items():
    if t["status"] in ("NO-ROUTE",) or t["dyn_form"] in ("-", "NA", ""): continue
    fm, fr = (t["dyn_form"].split("/") + [""])[:2]
    rs = [r for r in di if r["kernel"] == k and r["form"] == fm and r["front"] == fr and r["status"] == "OK" and r["nextpnr"] == "e5015ac1c00ecc25"]
    for r in rs:
        no.write("\t".join(["dynamatic", k, t["set"], t["status"], t["dyn_form"], r["seed"], f"{r['req']}/{r['task']}", "-", "no", "-",
                            "none filed (item 64 ran collatz x2 on 6e5d only)", f"cycles {r['cycles']}; hold at the fast corner per table: {t['dyn_hold']}"]) + "\n")
        stat["dynamatic never"] += 1
print(dict(stat))
print("kernels with >= 1 pick on silicon:", len(kern[True]), sorted(kern[True]))
print("kernels with a pick never on silicon:", len(kern[False] - kern[True]), sorted(kern[False] - kern[True]))
