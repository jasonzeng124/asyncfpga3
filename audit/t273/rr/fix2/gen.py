"""gen.py OUTDIR -- the auditor-helper's synthetic inputs for pick.py (old 57e5edfc96^ and new 3b2977bb53):
placements (plc.tsv), arms_all (arms.tsv), collect_cols tables (cols.tsv, pbcols.tsv), refused files (ref.tsv,
pbref.tsv), rtl scan (scan.tsv). Figure = cycles x sta_so_slow / 1000; sta_so_slow = sta_meas = 10000 unless set."""
import os, sys
O = sys.argv[1]
FILED = ["2", "2.5", "3", "4", "5", "6", "8", "16", "32", "64", "100"]
plc, arms, cols, ref, pbcols, pbref, scan = [], [], [], [], [], [], []
def P(k, alg, cp, cyc, armlist=None, rep="rep", env="-", front="front"):
    staged = "%s__%s_%s" % (front, alg, cp) if alg != "on-merges" else front
    name = "om" if alg == "on-merges" else "%s_%s" % (alg, cp)
    a = "om" if alg == "on-merges" else ",".join(armlist or [name])
    plc.append([k, front, "x2", env, "m", staged, name, alg, cp if alg != "on-merges" else "-", a, str(cyc), "10",
                "A:10", "-" if alg == "on-merges" else "g_%s_%s" % (k, cp), "om" if alg == "on-merges" else rep, "h"])
    return staged if alg == "on-merges" else "front_milp/" + staged
def G(k, alg, cps, status="ok", front="front"):
    for c in cps:
        arms.append([k, front, "x2", "%s_%s" % (alg, c), alg, c, status])
def C(k, col, seeds=(1, 2, 3, 4, 5), sta=10000.0, to=None):
    for s in seeds:
        (to if to is not None else cols).append([k, str(s), str(sta), str(sta), "x2", col])
def R(k, col, seed, status="CONTROL-FAILED", reason="ctl_neg=BAD(passed_at_P/2)", to=None):
    (to if to is not None else ref).append([k, str(seed), "x2", col, "npnr", "arm", status, reason, "-", "syn"])
def S(k, col, dec, env="-"):
    scan.append([k, "x2", col, env, "VERDICT PASS", "-", "-", "-", dec, "-"])

# ---- EDGE cases: om 2000 cyc, MILP picks below
def full(k, alg="fpga20", extra=()): G(k, alg, FILED + list(extra)); G(k, "fpl22" if alg == "fpga20" else "fpga20", FILED)
for k, cp, extra, g in [("e_lo", "2", (), None), ("e_hi", "100", (), None), ("e_mid", "5", (), None),
                        ("e_rlo", "2", ("1.5",), None), ("e_rhi", "100", ("82", "150"), None),
                        ("e_nlo", "3", (), ["3", "4", "5", "6"]), ("e_nhi", "6", (), ["3", "4", "5", "6"]),
                        ("e_r25", "2.5", (), None), ("e_ref12", "8", ("12",), None), ("e_loinf", "2.5", (), None),
                        ("e_failnext", "2", (), None)]:
    C(k, P(k, "on-merges", "-", 2000))
    if g: G(k, "fpga20", g); G(k, "fpl22", FILED)
    elif k == "e_loinf": G(k, "fpga20", ["2"], "infeasible"); G(k, "fpga20", FILED[1:]); G(k, "fpl22", FILED)
    elif k == "e_failnext": full(k); G(k, "fpga20", ["1.5"], "fail")
    else: full(k, extra=extra)
    C(k, P(k, "fpga20", cp, 1000))
    C(k, P(k, "fpga20", "4" if cp != "4" else "5", 1500))   # a slower interior placement
# span: the picked placement's hw.mlir spans CPs 8..32 (arms list) -> lo 8, hi 32
k = "e_span"; C(k, P(k, "on-merges", "-", 2000)); full(k); C(k, P(k, "fpga20", "8", 1000, ["fpga20_8", "fpga20_16", "fpga20_32"]))
k = "e_spantop"; C(k, P(k, "on-merges", "-", 2000)); full(k); C(k, P(k, "fpga20", "32", 1000, ["fpga20_32", "fpga20_64", "fpga20_100"]))
# algorithm-specific grid: fpga20 tried 1.5, fpl22 not; pick fpl22_2
k = "e_alg"; C(k, P(k, "on-merges", "-", 2000)); G(k, "fpga20", ["1.5"] + FILED); G(k, "fpl22", FILED); C(k, P(k, "fpl22", "2", 1000))
# on-merges pick by 0.1 %, best MILP at CP 2 (low edge of its grid): no edge, no --next row?
k = "e_omwin"; C(k, P(k, "on-merges", "-", 999)); full(k); C(k, P(k, "fpga20", "2", 1000))
# kernel/front absent from arms_all (e.g. arms staged later): pick at interior CP 5
k = "e_noarms"; C(k, P(k, "on-merges", "-", 2000)); C(k, P(k, "fpga20", "5", 1000))
# second front of the same kernel: grid of front_v2 differs ({8,16} only); pick on front_v2 fpga20_16
k = "e_front2"; C(k, P(k, "on-merges", "-", 2000)); full(k); C(k, P(k, "fpga20", "3", 1500))
C(k, P(k, "on-merges", "-", 2100, front="front_v2")); G(k, "fpga20", ["8", "16"], front="front_v2"); C(k, P(k, "fpga20", "16", 900, front="front_v2"))

# ---- REFUSED cases
k = "r_fast"; full(k); C(k, P(k, "on-merges", "-", 2000)); P(k, "fpga20", "2", 100); R(k, "front_milp/front__fpga20_2", 1)
C(k, P(k, "fpga20", "4", 1000))
k = "r_all"; full(k); P(k, "on-merges", "-", 2000); P(k, "fpga20", "4", 1000)
R(k, "front", 1, "NO-CHECK", "GLS-FAILED"); R(k, "front_milp/front__fpga20_4", 1)
k = "r_sup"; full(k); C(k, P(k, "on-merges", "-", 2000)); c = P(k, "fpga20", "4", 1000); C(k, c); R(k, c, 1)
k = "r_held"; full(k); C(k, P(k, "on-merges", "-", 2000)); c = P(k, "fpga20", "4", 1000); C(k, c, (1, 2, 4, 5)); R(k, c, 3)
k = "r_noseed"; full(k); C(k, P(k, "on-merges", "-", 2000)); c = P(k, "fpga20", "4", 1000); C(k, c); R(k, c, "-", "UNPARSED", "no status")
k = "r_notplc"; full(k); C(k, P(k, "on-merges", "-", 2000)); C(k, P(k, "fpga20", "4", 1000)); R(k, "front_milp/front__fpga20_9", 1)
k = "r_om1"; full(k); P(k, "on-merges", "-", 500); C(k, "front", (2, 3, 4, 5)); R(k, "front", 1, "NO-CHECK", "REBUILD-FAILED"); C(k, P(k, "fpga20", "4", 1000))

# ---- PORT B cases (store kernels)
k = "p_om"; full(k); c0 = P(k, "on-merges", "-", 1000); C(k, c0); C(k, c0, sta=8000.0, to=pbcols); C(k, P(k, "fpga20", "4", 900))
k = "p_milp"; full(k); C(k, P(k, "on-merges", "-", 1000)); c = P(k, "fpga20", "2", 900); C(k, c); C(k, c, sta=9000.0, to=pbcols)
k = "p_tiewave"; full(k); C(k, P(k, "on-merges", "-", 1000)); c = P(k, "fpga20", "4", 900); C(k, c); C(k, c, to=pbcols)
k = "p_tieom"; full(k); C(k, P(k, "on-merges", "-", 900)); c = P(k, "fpga20", "4", 1000); C(k, c); C(k, c, sta=9000.0, to=pbcols)
k = "p_ref"; full(k); C(k, P(k, "on-merges", "-", 1000)); c = P(k, "fpga20", "4", 900); C(k, c); R(k, c, 1, to=pbref)
# --portb-next: placements A (within 20 %), B (25 % slower), C (scan portb), D (env WRAP38_PORTB=1), E (no scan row),
# om front with no port-B row at all (pn_om0) vs with seeds 1-4 (p_om)
k = "pn"; full(k); C(k, P(k, "on-merges", "-", 2000))
a = P(k, "fpga20", "2", 1000); C(k, a); S(k, a, "default")
b = P(k, "fpga20", "3", 1190); C(k, b); S(k, b, "default")
b2 = P(k, "fpga20", "4", 1250); C(k, b2); S(k, b2, "default")
c = P(k, "fpga20", "5", 1000); C(k, c); S(k, c, "portb")
d = P(k, "fpga20", "6", 1000, env="WRAP38_PORTB=1"); C(k, d); S(k, d, "default", "WRAP38_PORTB=1")
e = P(k, "fpga20", "8", 1000); C(k, e)
v = P(k, "fpga20", "16", 1000, env="VAL"); C(k, v); S(k, v, "default", "VAL")
for nm, rows in [("plc.tsv", plc), ("arms.tsv", arms), ("scan.tsv", scan)]:
    with open(os.path.join(O, nm), "w") as f:
        f.write("# header\n" + "".join("\t".join(r) + "\n" for r in rows))
CH = ["kernel", "seed", "sta_meas", "sta_so_slow", "form", "front"]
RH = ["kernel", "seed", "form", "front", "nextpnr", "arm", "status", "reason", "rows", "dir"]
for nm, rows, h in [("cols.tsv", cols, CH), ("pbcols.tsv", pbcols, CH), ("ref.tsv", ref, RH), ("pbref.tsv", pbref, RH)]:
    with open(os.path.join(O, nm), "w") as f:
        f.write("\t".join(h) + "\n" + "".join("\t".join(r) + "\n" for r in rows))
