#!/usr/bin/env python3
"""cmp_kwin.py -- board runs matched to the table's kwin routes (by sdf + trimmed fasm), per call against the kwin GLS."""
import csv, collections, math, sys, os
B = os.environ.get("BOARDCMP_DIR", "/tmp/bot/tmp/boardcmp/")
ours = list(csv.DictReader(open(B + "ours_routes.tsv"), delimiter="\t"))
board = list(csv.DictReader(open(B + "board_routes.tsv"), delimiter="\t"))
bc = collections.defaultdict(dict)
for r in csv.DictReader(open(B + "board_calls.tsv"), delimiter="\t"):
    if r["completed"] not in ("0", "NA"):
        bc[r["dir"]][r["batch"]] = (int(r["latmin"]), r["op0"], r["op1"], r["sig"], r["odata"])
oc = collections.defaultdict(lambda: collections.defaultdict(dict))
for r in csv.DictReader(open(B + "ours_calls.tsv"), delimiter="\t"):
    oc[r["res_src"]][r["corner"]][r["batch"]] = (int(r["kwin_run1_ps"]), int(r["latmin_x12_ns"]), r["op0"], r["op1"], r["sig"], r["odata"])
# the table's picks and merged ours (kernel_table.py's rule)
kt = {r["kernel"]: r for r in csv.DictReader(open(B + "kt/kernel_table.tsv"), delimiter="\t")}
merged = {}
for lab in ("kwin_ship", "kwin_ship_x8", "kwin_ship_cmp", "kwin_ship_cpl"):
    for r in ours:
        if r["label"] != lab or r["set"] not in ("h", "v"):
            continue
        key = (r["kernel"], r["seed"], r["form"]); old = merged.get(key)
        if old is None or r["status"] == "OK" or (old["status"] != "OK" and r["status"] != "MISSING"):
            merged[key] = r
same = {"digitsum": "digitdiv"}
def shipped(r):
    k = same.get(r["kernel"], r["kernel"]); t = kt.get(k)
    if not t: return "no-table-row"
    m = merged.get((r["kernel"], r["seed"], r["form"]))
    if m is not r: return "replaced-by:%s/%s" % (m["label"], m["line"]) if m else "not-merged"
    if t["ours_form"] == r["form"] and r["status"] == "OK" and t["status"] not in ("NO-REQUEST", "WAITING", "REFUSED"):
        return "PICK(%s,%s)" % (t["ours_form"], t["status"])
    return "not-pick(table %s %s %s)" % (t["ours_form"], t["status"], "seed-not-OK" if r["status"] != "OK" else "")
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from gitcat import Cat
_cat = Cat()
SUITE_V = {"xorshift": "research/data/eventgraph/gate/xor19.hex", "collatz": "research/data/eventgraph/gate/col18.hex",
           "collatz64": "research/data/eventgraph/gate/c6419.hex", "ipow": "research/data/eventgraph/gate/ipow17.hex"}
def vec_calls(t):
    """a vector file -> [tokens of each call's inputs]: v2 files ('// benchvec') split at '// call' lines, else one line per call"""
    if t is None:
        return None
    L = t.splitlines()
    if L and L[0].startswith("// benchvec"):
        calls, cur = [], None
        for l in L:
            if l.startswith("// call"):
                cur = []; calls.append(cur)
            elif cur is not None and l.strip() and not l.startswith("//"):
                cur.extend(l.split())
        return [tuple(c) for c in calls]
    return [tuple(l.split()) for l in L if l.strip() and not l.startswith("//")]
_vc = {}
def board_vec(item, k):
    """(path, calls) of the vector file the board ran: item 79 = its filed random vectors (BQ_VEC_DIR), else suite_one.sh's"""
    if "item79" in item:
        p = f"research/data/suite/board/v32s234/vec/{k}.hex"
    elif k in SUITE_V:
        p = SUITE_V[k]
    else:   # suite_one.sh: kernels/K/vec.hex, else research/data/suite/vec/K.hex (Dynamatic's tests)
        p = f"kernels/{k}/vec.hex"
        if _cat.show("origin/claude/research", p) is None:
            p = f"research/data/suite/vec/{k}.hex"
    if p not in _vc:
        _vc[p] = vec_calls(_cat.show("origin/claude/research", p))
    return p, _vc[p]
bysdf = collections.defaultdict(list)
for r in ours: bysdf[r["spec_sdf"]].append(r)
H = ["item", "board_dir", "kernel", "seed", "form", "sdf", "board_fasm", "kwin_route", "kwin_res", "match", "kwin_status", "table",
     "board_verdict", "n_board", "n_common", "board_bench_ns", "gls_bench_meas_ns", "gls_kwin_meas_ns", "bench_share_meas_ns",
     "si_konly_est_ns", "konly_bound_ns", "gls_bench_smax_ns", "gls_kwin_smax_ns", "r_bench_meas", "r_konly_meas", "r_konly_meas_lo",
     "r_konly_meas_hi", "r_bench_smax", "r_konly_smax", "calls_slower_than_meas", "nextpnr_route", "check_sum_kwin"]
out = open(B + "kwin_board.tsv", "w"); out.write("\t".join(H) + "\n")
for b in board:
    for o in bysdf.get(b["sdf"], []):
        fm_ok = b["fasm"] in (o["spec_fasm"], o["rebuild_fasm"])
        how = "sdf=spec+kwin_rebuild, trimmed_fasm=" + ("spec" if b["fasm"] == o["spec_fasm"] else "kwin_rebuild" if b["fasm"] == o["rebuild_fasm"] else "DIFF")
        row = dict(item=b["item"], board_dir=b["dir"], kernel=o["kernel"], seed=o["seed"], form=o["form"], sdf=b["sdf"], board_fasm=b["fasm"],
                   kwin_route="%s:%s" % (o["label"], o["line"]), kwin_res=o["res_src"], match=how, kwin_status=o["status"], table=shipped(o),
                   board_verdict=b["verdict"], n_board=b["ncalls"], nextpnr_route=o["spec_npnr"])
        if o["status"] == "OK" and fm_ok and o["rebuild_sdf"] == b["sdf"]:
            bb = bc[b["dir"]]; mm = oc[o["res_src"]]["meas"]; ss = oc[o["res_src"]]["smax"]
            com = [i for i in bb if i in mm and i in ss and bb[i][1:3] == mm[i][2:4] and bb[i][1:3] == ss[i][2:4]]
            vb = board_vec(b["item"], o["kernel"]); vs = board_vec("suite", o["kernel"])
            if vb[0] != vs[0]:   # the board ran other vectors than the GLS: keep only the calls whose inputs are the same
                com = [i for i in com if vb[1] and vs[1] and int(i) < min(len(vb[1]), len(vs[1])) and vb[1][int(i)] == vs[1][int(i)]]
                row["match"] = row["match"] + f"; vectors {vb[0]} vs {vs[0]}: {len(com)} calls with identical inputs"
            n = len(com)
            if n == 0:
                row.update(n_common="0", check_sum_kwin="no common call (batch/op0/op1)")
                out.write("\t".join(row.get(h, "NA") for h in H) + "\n")
                continue
            bs = sum(bb[i][0] * 12 for i in com); gm_ = sum(mm[i][1] for i in com); gk = sum(mm[i][0] for i in com) / 1000
            gsm = sum(ss[i][1] for i in com); gsk = sum(ss[i][0] for i in com) / 1000
            share = gm_ - gk; si = bs - share
            row.update(n_common=str(n), board_bench_ns=str(bs), gls_bench_meas_ns=str(gm_), gls_kwin_meas_ns="%.3f" % gk,
                       bench_share_meas_ns="%.3f" % share, si_konly_est_ns="%.3f" % si, konly_bound_ns=str(12 * n),
                       gls_bench_smax_ns=str(gsm), gls_kwin_smax_ns="%.3f" % gsk,
                       r_bench_meas="%.4f" % (bs / gm_), r_konly_meas="%.4f" % (si / gk), r_konly_meas_lo="%.4f" % ((si - 12 * n) / gk),
                       r_konly_meas_hi="%.4f" % ((si + 12 * n) / gk), r_bench_smax="%.4f" % (bs / gsm), r_konly_smax="%.4f" % (si / gsk),
                       calls_slower_than_meas="%d/%d" % (sum(bb[i][0] * 12 > mm[i][1] for i in com), n),
                       check_sum_kwin=("ok" if n == len(mm) and abs(gk * 1000 - float(o["kwin_meas_ps"])) < 1 and abs(gsk * 1000 - float(o["kwin_smax_ps"])) < 1 else
                                       "subset/differs (%d of %d GLS calls)" % (n, len(mm))))
        out.write("\t".join(row.get(h, "NA") for h in H) + "\n")
