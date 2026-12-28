#!/usr/bin/env python3
"""board_vs_gls_suite.py SPEC_DIR SEED BOARD_RESULTS_DIR -- per kernel of one board_suite.sh run: the board's per-call
latency against the farm GLS that judged the same route, on the same vectors.

  board: claude/board BOARD_RESULTS_DIR/kernels/K_sS/board.log, per vector (BENCHRES batch) latmin x 12 ns (latmin is the
         min over the bench's runs of that vector);
  GLS:   the farm result named in the spec's header ("farm results REQ/TASK"), per vector the median over its draws of
         latmin x 12 ns, summed: suite_one.sh's lat_call_sum_ns in the result's result.txt (only the sum is in git).
Both are read with `git show` (origin/claude/board, origin/claude/cluster). Prints one row per kernel (board / GLS - 1 on
the sum over the vectors both completed) and the geomean / range of board / GLS. The GLS draws sample the delay band's
corners (DRAW_MODEL of the flow), NOT the board's measured band, so the ratio is the model's offset from silicon at
this board's operating point, not a pass criterion.

board_vs_gls_suite.py --items ITEMS_TSV [--spec-ref REF] [--static OURS_TSV]   (2026-12-23, helper boardtool; the mode
above is unchanged) -- every route of every board item listed in ITEMS_TSV (columns: label, claude/board results dir,
spec dir; research/data/boardtool/board_items.tsv), against every model prediction that exists for THE SAME ROUTE.
A route is found by its spec's SDF md5 (the spec is read at --spec-ref, default HEAD, so no research/data checkout is
needed), never by a farm path in the spec's header (several headers name a local copy, e.g. "part28/150"):
  board  the routes the board RAN (BOARD_RESULTS_DIR/kernels/*), each checked: its rebuild.txt's sdf / trimmed fasm =
         the spec's SDF / FASM (else the row says ROUTE?); per call latmin x 12 ns (min over the bench's 2 runs);
  draws  the farm judge (suite_one.sh) of that route: a claude/cluster results/*/*/result.txt line "K S status=PASS ...
         sdf=SDF", its lat_call_sum_ns (per vector the median over the flow's DRAW_MODEL draws of latmin x 12 ns);
  meas   the SHIP rung of an edge task (research/tools/ouredge/edge_task.sh: ouredge38_* / tfedge_* / u8edge_* /
         val_edge_* / smax_ours task 149) whose rebuild.txt rebuilt the same sdf and whose ship rung's fasm md5 (rows.tsv)
         is the spec's FASM: the GLS at the board's MEASURED band (margin_gate.sh meas), per call latmin x 12 ns from
         g/ship_m0/benchres.txt, the same vectors (op0 / op1 checked call by call);
  smax   the same from smax_ours tasks 1-148 (OE_CORNER=smax: every arc at prjxray SLOW_MAX): the conservative static
         figure of PROGRAM 2026-12-03 20:30;
  static --static OURS_TSV (default research/data/headline38/ours_u8m.tsv at --spec-ref: the input of helper sta's
         static table, research/data/static/table37*): that table's per-route figure for ours, lat_ship (the shipped
         route's meas-band GLS, WITH the bench's handshake until helper kwin's kernel window lands), when the route is
         one of its rows (matched by the row's spec's SDF).
Like with like (owner 2026-12-22 22:34: "Board figures on silicon include the PS bench. Report the bench's own share"):
every column is the SAME bench's count (latmin x 12 ns: the bench's 36 ns handshake + the 12 ns round-up are in board
and model alike). The kernel-only estimate column removes the fixed 36 ns per call from both sides (headline38's
"ours less the bench's fixed 36 ns per call"); the round-up (0-12 ns per call) stays in both. A per-call kernel window
is not measurable on the board (the PL bench counts aclk cycles of 12 ns).
FLAG: SLOWER(col) when the board's sum over the calls exceeds a prediction's sum, and per call "slower k/n" = calls
whose board latmin is above the meas (or smax) GLS's latmin for the same vector (one cycle = 12 ns is the resolution).
Prints one row per route, a summary per item, and the flagged routes; exit 0 (a report, not a gate)."""
import glob
import math
import os
import re
import statistics
import subprocess
import sys

R = subprocess.run(["git", "rev-parse", "--show-toplevel"], capture_output=True, text=True).stdout.strip()


def show(ref, path):
    p = subprocess.run(["git", "-C", R, "show", f"{ref}:{path}"], capture_output=True, text=True)
    return p.stdout if p.returncode == 0 else None


def board_calls(txt):
    out = {}
    for ln in txt.splitlines():
        if "BENCHRES" not in ln:
            continue
        d = dict(re.findall(r"(\w+)=(\S+)", ln))
        if "batch" in d and "latmin" in d and d.get("completed", "0") != "0":
            out[int(d["batch"])] = int(d["latmin"]) * 12
    return out


def main():
    spec_dir, seed, bres = sys.argv[1], sys.argv[2], sys.argv[3].rstrip("/")
    rows, ratios = [], []
    for sp in sorted(glob.glob(f"{spec_dir}/*_s{seed}.spec")):
        name = os.path.basename(sp)[:-5]
        head = open(sp).readline()
        m = re.search(r"farm results (\S+?)/(\d+)", head)
        blog = show("origin/claude/board", f"{bres}/kernels/{name}/board.log")
        if not m or blog is None:
            rows.append(f"{name:28s} NA ({'no farm ref in spec header' if not m else 'no board.log'})")
            continue
        req, task = m.group(1), m.group(2)
        res = show("origin/claude/cluster", f"results/{req}/{task}/result.txt")
        d = dict(re.findall(r"(\w+)=(\S+)", res or ""))
        b = board_calls(blog)
        if "lat_call_sum_ns" not in d or d["lat_call_sum_ns"] == "NA" or not b:
            rows.append(f"{name:28s} NA (GLS result {req}/{task} {'missing' if res is None else 'has no lat_call_sum_ns'})")
            continue
        g_sum, g_n = int(d["lat_call_sum_ns"]), int(d.get("nvec", "0"))
        if g_n != len(b):
            rows.append(f"{name:28s} NA (GLS nvec {g_n} != board vectors {len(b)})")
            continue
        b_sum = sum(b.values())
        r = b_sum / g_sum
        ratios.append(r)
        rows.append(f"{name:28s} GLS {g_sum:9d} ns  board {b_sum:9d} ns  board/GLS-1 {100 * (r - 1):+6.1f} %  "
                    f"nvec {g_n:3d}  ({req}/{task})")
    print("\n".join(rows))
    if ratios:
        gm = math.exp(sum(map(math.log, ratios)) / len(ratios))
        print(f"# {len(ratios)} kernels compared: board / GLS geomean {gm:.3f}, median {statistics.median(ratios):.3f}, "
              f"range {min(ratios):.3f} .. {max(ratios):.3f}; {len(rows) - len(ratios)} NA")


# ---------------------------------------------------------------------------------------------------------------------
# --items mode (2026-12-23)

BOARD, CLUSTER = "origin/claude/board", "origin/claude/cluster"
BENCH_FIXED_NS = 36          # the bench's host handshake per call (PROGRAM 2026-12-22 22:34; headline38 README)
EDGE_REQ = re.compile(r"^(ouredge38_|tfedge_|u8edge_|val_edge_|smax_ours$)")


def ls(ref, path):
    p = subprocess.run(["git", "-C", R, "ls-tree", "--name-only", f"{ref}:{path}"], capture_output=True, text=True)
    return p.stdout.split() if p.returncode == 0 else []


def grep_cluster(pats, glob_):
    """git grep -F over claude/cluster for any of pats in files matching glob_: [(req, task, line)]"""
    if not pats:
        return []
    p = subprocess.run(["git", "-C", R, "grep", "-F", "-f", "/dev/stdin", CLUSTER, "--", glob_],
                       input="\n".join(sorted(pats)) + "\n", capture_output=True, text=True)
    out = []
    for ln in p.stdout.splitlines():
        m = re.match(r"[^:]+:results/([^/]+)/([^/]+)/[^:]+:(.*)$", ln)
        if m:
            out.append(m.groups())
    return out


def calls(txt):
    """BENCHRES lines -> {batch: (latmin cycles, op0, op1, fclk_ps)} for completed batches.  fclk_ps: the bench clock of
    that line (the GLS bench runs at bench_sta.py's period, longer than 12 ns where the bench misses it, e.g. at smax:
    benchclk3, audit T273 B3-4); a board line without one: 12000 (the board's 83.33 MHz)"""
    out = {}
    for ln in (txt or "").splitlines():
        if not ln.startswith("BENCHRES"):
            continue
        d = dict(re.findall(r"(\w+)=(\S+)", ln))
        if "batch" in d and "latmin" in d and d.get("completed", "0") != "0":
            out[int(d["batch"])] = (int(d["latmin"]), d.get("op0"), d.get("op1"), int(d.get("fclk_ps", 12000)))
    return out


def ns(v):
    """one call's bench-inclusive latency, ns: latmin x its own fclk_ps"""
    return v[0] * v[3] // 1000


def gm(v):
    return math.exp(sum(map(math.log, v)) / len(v)) if v else float("nan")


def items_main(argv):
    ref = "HEAD"
    if "--spec-ref" in argv:
        i = argv.index("--spec-ref"); ref = argv[i + 1]; del argv[i:i + 2]
    static = None
    if "--static" in argv:
        i = argv.index("--static"); static = argv[i + 1]; del argv[i:i + 2]
    items = []
    for ln in open(argv[argv.index("--items") + 1]):
        if ln.strip() and not ln.startswith("#"):
            items.append(ln.split()[:3])
    # 1. the routes the board ran, with their specs
    routes = []
    for lab, bres, sd in items:
        for kn in ls(BOARD, bres + "/kernels"):
            sp = show(ref, f"{sd}/{kn}.spec")
            rb = show(BOARD, f"{bres}/kernels/{kn}/rebuild.txt") or ""
            blog = show(BOARD, f"{bres}/kernels/{kn}/board.log")
            judge = (show(BOARD, f"{bres}/kernels/{kn}/judge.txt") or "").strip().split("\n")[0]
            g = dict(re.findall(r"^(K|SEED|SDF|FASM|MLIR)=(.*)$", sp or "", re.M))
            m = re.search(r"sdf ([0-9a-f]{8}), trimmed fasm ([0-9a-f]{8})", rb)
            s = re.search(r"_s(\d+)$", kn)
            r = dict(item=lab, name=kn, k=g.get("K", re.sub(r"_s\d+$", "", kn)), seed=s.group(1) if s else "?",
                     sdf=g.get("SDF"), fasm=g.get("FASM"), mlir=g.get("MLIR", "-"), spec=f"{sd}/{kn}.spec",
                     ok=bool(sp) and bool(m) and m.groups() == (g.get("SDF"), g.get("FASM")),
                     board=calls(blog), judge=judge)
            r["form"] = "x4" if "u4" in r["mlir"] else "x8" if "u8" in r["mlir"] else "p8" if "p8" in r["mlir"] else "x2"
            routes.append(r)
    sdfs = {r["sdf"] for r in routes if r["sdf"]}
    # 2. the farm judge of each route (suite_one.sh's result line, by sdf)
    judge = {}
    for req, task, line in grep_cluster({f"sdf={x}" for x in sdfs}, "results/*/*/result.txt"):
        m = re.match(r"(\S+) (\d+) status=(\S+)", line)
        d = dict(re.findall(r"(\w+)=(\S+)", line))
        if m and d.get("sdf") in sdfs and d.get("lat_call_sum_ns", "NA") != "NA":
            judge.setdefault((m.group(1), m.group(2), d["sdf"]), []).append(
                (int(d["lat_call_sum_ns"]), int(d.get("nvec", "0") or 0), m.group(3), f"{req}/{task}"))
    # 3. edge tasks' ship rungs (meas / smax), by the rebuilt sdf
    edge = {}
    for req, task, line in grep_cluster({f"sdf {x}, trimmed fasm " for x in sdfs}, "results/*/*/rebuild.txt"):
        if not EDGE_REQ.match(req):
            continue
        m = re.search(r"board_rebuild: (\S+) seed (\d+) OK -- sdf ([0-9a-f]{8}), trimmed fasm ([0-9a-f]{8})", line)
        if not m:
            continue
        cor = "smax" if req == "smax_ours" and task != "149" else "meas"
        rows = show(CLUSTER, f"results/{req}/{task}/rows.tsv") or ""
        ship = [l.split("\t") for l in rows.splitlines() if l.startswith("ship\t")]
        if not ship or len(ship[0]) < 5 or not ship[0][2].startswith("PASS"):
            continue
        br = calls(show(CLUSTER, f"results/{req}/{task}/g/ship_m0/benchres.txt"))
        edge.setdefault((m.group(1), m.group(2), m.group(3), cor), []).append(
            dict(src=f"{req}/{task}", fasm=ship[0][-1].strip(), latsum=int(ship[0][3]), calls=br))
    # 4. the static table's rows for ours (sta's input), by their spec's sdf
    st = {}
    stf = static or "research/data/headline38/ours_u8m.tsv"
    sttxt = open(stf).read() if static else show(ref, stf)
    if sttxt:
        hdr = sttxt.splitlines()[0].split("\t")
        for l in sttxt.splitlines()[1:]:
            d = dict(zip(hdr, l.split("\t")))
            if d.get("status") not in ("EDGE", "EDGE-AT-FLOOR") or not d.get("spec"):
                continue
            sp = show(ref, d["spec"]) or ""
            x = re.search(r"^SDF=(\S+)", sp, re.M)
            if x:
                st[(d["kernel"], d["seed"], x.group(1))] = int(d["lat_ship"])
    # 5. rows
    print(f"# board_vs_gls_suite.py --items: specs at {ref} ({subprocess.run(['git', '-C', R, 'rev-parse', '--short', ref], capture_output=True, text=True).stdout.strip()}), "
          f"claude/board {subprocess.run(['git', '-C', R, 'rev-parse', '--short', BOARD], capture_output=True, text=True).stdout.strip()}, "
          f"claude/cluster {subprocess.run(['git', '-C', R, 'rev-parse', '--short', CLUSTER], capture_output=True, text=True).stdout.strip()}; static = {stf}")
    print("# per route: n = calls the board completed; sums over those calls of latmin x its fclk_ps: 12 ns on the board and at meas (WITH the bench's handshake on"
          " every side); b/X = board / X; k-only = (board - 36 n) / (X - 36 n) for X = meas (else draws); slower k/n = calls"
          " with board latmin > the meas GLS's (12 ns resolution); FLAG = SLOWER(X) when board > X on the sum")
    cols = "item route form n board_ns draws_ns b/draws meas_ns b/meas k-only slower smax_ns b/smax static_ns b/static FLAG src"
    print("\t".join(cols.split()))
    per = {}
    flagged = []
    for r in routes:
        b = r["board"]; n = len(b); bs = sum(ns(v) for v in b.values())
        key = (r["k"], r["seed"], r["sdf"])
        out = dict(item=r["item"], route=r["name"], form=r["form"], n=str(n), board_ns=str(bs))
        notes = []
        if not r["ok"]:
            notes.append("ROUTE? (rebuild md5s are not the spec's)")
        if not r["judge"].startswith("PASS"):
            notes.append(f"board verdict {r['judge'][:40]}")
        # draws
        j = judge.get(key, [])
        jj = [x for x in j if x[1] == n]
        if jj:
            vals = sorted({x[0] for x in jj})
            out["draws_ns"] = str(jj[0][0]) + ("" if len(vals) == 1 else f"(+{len(vals) - 1} other)")
            out["b/draws"] = f"{bs / jj[0][0]:.3f}"
            notes.append(f"draws {jj[0][3]}")
        else:
            out["draws_ns"] = "NA"
            notes.append("draws: no judge result" if not j else f"draws: nvec {j[0][1]} != {n}")
        # meas / smax
        flags = []
        for cor in ("meas", "smax"):
            es = [e for e in edge.get(key + (cor,), []) if e["fasm"] == r["fasm"]]
            if not es:
                out[f"{cor}_ns"] = "NA"
                continue
            e = es[0]
            same = (sorted(e["calls"]) == sorted(b) and
                    all(e["calls"][i][1:3] == b[i][1:3] for i in b))
            if not same:
                out[f"{cor}_ns"] = "NA"
                notes.append(f"{cor}: {e['src']} calls differ ({len(e['calls'])} vs {n})")
                continue
            es_ = sum(ns(v) for v in e["calls"].values())
            out[f"{cor}_ns"] = str(es_) + ("" if len({x['latsum'] for x in es}) == 1 else f"(+{len(es) - 1} differ)")
            out[f"b/{cor}"] = f"{bs / es_:.3f}"
            notes.append(f"{cor} {e['src']}" + (f" (+{len(es) - 1})" if len(es) > 1 else ""))
            if cor == "meas":
                sl = [i for i in b if ns(b[i]) > ns(e["calls"][i])]
                out["slower"] = f"{len(sl)}/{n}"
                if es_ > BENCH_FIXED_NS * n:
                    out["k-only"] = f"{(bs - BENCH_FIXED_NS * n) / (es_ - BENCH_FIXED_NS * n):.3f}"
                if sl:
                    flags.append(f"calls-slower-than-meas:{len(sl)}(max +{max(ns(b[i]) - ns(e['calls'][i]) for i in sl)}ns)")
            elif cor == "smax":   # in ns: the smax bench may run slower than 12 ns (its own fclk_ps)
                sl = [i for i in b if ns(b[i]) > ns(e["calls"][i])]
                if sl:
                    flags.append(f"calls-slower-than-smax:{len(sl)}")
        if "k-only" not in out and out.get("draws_ns", "NA") != "NA":
            d0 = int(out["draws_ns"].split("(")[0])
            if d0 > BENCH_FIXED_NS * n:
                out["k-only"] = f"{(bs - BENCH_FIXED_NS * n) / (d0 - BENCH_FIXED_NS * n):.3f}d"
        if key in st:
            out["static_ns"] = str(st[key]); out["b/static"] = f"{bs / st[key]:.3f}"
        for c in ("draws", "meas", "smax", "static"):
            v = out.get(f"b/{c}")
            if v and float(v) > 1.0:
                flags.insert(0, f"SLOWER({c} {v})")
        out["FLAG"] = " ".join(flags) or "-"
        out["src"] = "; ".join(notes)
        print("\t".join(out.get(c, "NA" if c.endswith("_ns") or c.startswith("b/") else "-") for c in cols.split()))
        p = per.setdefault(r["item"], dict(n=0, d=[], m=[], s=[], t=[], f=0))
        p["n"] += 1
        for c, kk in (("draws", "d"), ("meas", "m"), ("smax", "s"), ("static", "t")):
            if out.get(f"b/{c}"):
                p[kk].append(float(out[f"b/{c}"]))
        if out["FLAG"] != "-":
            p["f"] += 1; flagged.append(f"{r['item']} {r['name']} ({r['form']}): {out['FLAG']}")
            # the calls where silicon took more cycles than the meas GLS (batch, op0, op1, latmin board / meas / smax)
            em = [e for e in edge.get(key + ("meas",), []) if e["fasm"] == r["fasm"]]
            ex = [e for e in edge.get(key + ("smax",), []) if e["fasm"] == r["fasm"]]
            if em and sorted(em[0]["calls"]) == sorted(b):
                for i in sorted(b):
                    if b[i][0] > em[0]["calls"][i][0]:
                        sm = ex[0]["calls"].get(i, (None,))[0] if ex else None
                        flagged.append(f"    {r['name']} batch {i} op0={b[i][1]} op1={b[i][2]}: latmin board {b[i][0]}"
                                       f" meas {em[0]['calls'][i][0]}" + (f" smax {sm}" if sm is not None else "") +
                                       f" cycles (+{(b[i][0] - em[0]['calls'][i][0]) * 12} ns,"
                                       f" {100.0 * (b[i][0] - em[0]['calls'][i][0]) / em[0]['calls'][i][0]:+.1f} %)")
    print("# per item: routes; board / draws, board / meas, board / smax, board / static as geomean [min .. max] (count); routes flagged")
    for lab, _, _ in items:
        p = per.get(lab)
        if not p:
            print(f"# {lab}: no route found"); continue
        f = lambda v: f"{gm(v):.3f} [{min(v):.3f} .. {max(v):.3f}] ({len(v)})" if v else "- (0)"
        print(f"# {lab}: {p['n']} routes; draws {f(p['d'])}; meas {f(p['m'])}; smax {f(p['s'])}; static {f(p['t'])}; flagged {p['f']}")
    print(f"# FLAGGED ({sum(p['f'] for p in per.values())} routes: silicon slower than a prediction on the call-set sum, or"
          f" on single calls; under each, the calls where silicon took more cycles than the meas GLS):")
    for x in flagged:
        print("#   " + x)


if __name__ == "__main__":
    if "--items" in sys.argv:
        items_main(sys.argv[1:])
    else:
        main()
