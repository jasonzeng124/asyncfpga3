#!/usr/bin/env python3
"""a116_q3_gather_test.py TREE SO_DIR HEAD_SO [--neg] -- formal A115 Q3 / A116 (delta on the RAW arcs) on gather_s4,
against formal's own table
(formal/tools-A/signoff/chold.py on formal's rebuild of the same route: FOR-RESEARCH.md A115 Q3). SO_DIR = TREE's
signoff_audit.py output on gather_s4, HEAD_SO = 0647ce6577's (the same route, the same band SDFs). Three parts:
  (1) the algorithm, against formal: TREE's tighten.hold_delta on the RAW graph of SO_DIR's all-MIN band SDFs
      (fast/min/soak.sdf = every arc at FAST_MIN, slow/min at SLOW_MIN; parse_sdf, no false-arc pruning: the arc set
      formal's chold.py walks), from each uco line's tail (chain_endpoints), must equal formal's delta at FAST_MIN and
      SLOW_MIN on all 4 lines, and so must this file's own Dijkstra (ref_delta, written here) on the same graph.
  (2) what the sign-off uses: TREE's tighten main prints, per line, "delta N ps"; formal A116: it must be taken on the
      RAW arcs, so it must equal ref_delta on the raw graph = formal's delta, 8 of 8 (ref_delta on the pruned graph,
      false arcs cut as for every other rule, is printed for reference with the false arc the raw path crosses).
  (3) the sign-off rows (the twin must follow: its hold_delta wrapper twins whatever dict main hands it): SO_DIR/fast.tsv
      Ch (a) must be HEAD_SO/fast.tsv Ch (a) (0647ce6577's 1x: best - 667) + (2)'s FAST_MIN delta, and must equal
      formal's "Ch (a) fast" column (= HEAD_SO's Ch (a) + formal's delta, also checked).
Formal's numbers are another implementation's output on another rebuild of the same route, so (1) is a cross-check.
PASS iff (1), (2) and (3) hold on all 4 lines. 0647ce6577 has no hold_delta: FAIL. a3cb05fa07 (A115 as landed: delta on
the pruned graph): (2) and (3) FAIL.
--neg: TREE's hold_delta made to stop at storage nodes (tighten.walk's stops: udone): (1) must FAIL."""
import contextlib, csv, heapq, io, os, pathlib, re, sys
tree, so, head_so = sys.argv[1], sys.argv[2], sys.argv[3]
neg = "--neg" in sys.argv
P = "bridge_i.udut."
FORMAL = {  # line: (delta FAST_MIN, delta SLOW_MIN, Ch (a) fast best + delta) -- formal A115 Q3's table
    "umem_controller2_uport.umem0.uco": (1376, 2851, 1789),
    "umem_controller2_uport.umem1.uco": (1667, 3523, 2202),
    "umem_controller3_uport.umem0.uco": (1695, 3461, 1632),
    "umem_controller3_uport.umem1.uco": (1462, 3091, 1349)}
PAY = re.compile(r"/(ADDRARDADDR|DIADI|WEA)\d*$")
sys.path.insert(0, os.path.join(tree, "cells", "verify"))
sdfF, sdfS = os.path.join(so, "fast", "min", "soak.sdf"), os.path.join(so, "slow", "min", "soak.sdf")
sys.argv = [sys.argv[0], sdfF]
import tighten as T                           # noqa: E402
HD = getattr(T, "hold_delta", None)
if neg and HD:
    def HD(edges, ack, ram, limit=200000, o=T.hold_delta):
        st = set(T.storage_nodes(edges))
        return o({u: (l if u not in st or u == ack else []) for u, l in edges.items()}, ack, ram, limit)


def ref_delta(edges, ack, ram):               # this file's own: Dijkstra, every arc, no stops, not through CLKARDCLK
    best, pred, h = {ack: 0}, {ack: None}, [(0, ack)]
    while h:
        t, u = heapq.heappop(h)
        if t > best[u]:
            continue
        if u.startswith(ram + "/") and PAY.search(u):
            path = [u]
            while pred[path[-1]]:
                path.append(pred[path[-1]])
            return t, path[::-1]
        if u.endswith("/CLKARDCLK"):
            continue
        for v, w in edges.get(u, ()):
            if v not in best or t + w < best[v]:
                best[v], pred[v] = t + w, u
                heapq.heappush(h, (t + w, v))
    return None, None


def graphs(sdf):
    T.SDF = pathlib.Path(sdf)
    raw, _, _, _ = T.parse_sdf(pathlib.Path(sdf))
    pr, _, _, _ = T.parse_sdf(pathlib.Path(sdf))
    dead, _ = T.false_arcs(pr)
    T.prune_dead(pr, dead)
    chains = T.find_chains(raw)
    back = T.back_map(raw)
    lines = {}
    for b in chains:
        k = b.replace(P, "")
        if k in FORMAL:
            lines[k] = (T.chain_endpoints(raw, back, chains[b])[1], b.rpartition(".")[0] + ".uram")
    return raw, pr, set(dead), lines


def main_deltas(sdf):
    sys.argv = [sys.argv[0], sdf]
    T.SDF = pathlib.Path(sdf)
    buf = io.StringIO()
    with contextlib.redirect_stdout(buf):
        try:
            T.main()
        except SystemExit:
            pass
    sec = buf.getvalue().split("C. clock-to-out", 1)[-1].split("\nD. ", 1)[0]
    out, cur = {}, None
    for ln in sec.splitlines():
        m = re.match(r"^  (\S+): \d+ links, ack trails", ln)
        if m:
            cur = m.group(1).replace(P, "")
            continue
        m = re.search(r"\(delta (-?\d+) ps", ln)
        if m and cur:
            out[cur] = int(m.group(1))
            cur = None
    return out


def ch_a(d):
    f = os.path.join(d, "fast.tsv")
    return {r["key"].split(" ", 1)[1].replace(P, ""): int(r["a_nocrpr"])
            for r in csv.DictReader(open(f), delimiter="\t") if r["rule"] == "Ch"} if os.path.exists(f) else {}


if HD is None:
    print("FAIL A116 Q3 gather_s4: no hold_delta in this tree (formal FAST_MIN %s)" % [v[0] for v in FORMAL.values()])
    sys.exit(1)
bad = 0
md = {}
for ci, (cn, sdf) in enumerate((("FAST_MIN", sdfF), ("SLOW_MIN", sdfS))):
    raw, pr, dead, lines = graphs(sdf)
    md[cn] = main_deltas(sdf)
    for ln in sorted(FORMAL):
        want = FORMAL[ln][ci]
        ack, ram = lines.get(ln, (None, None))
        got_t = HD(raw, ack, ram)[0] if ack else None
        ref_t, ref_p = ref_delta(raw, ack, ram) if ack else (None, None)
        pr_t, pr_p = ref_delta(pr, ack, ram) if ack else (None, None)
        m_t = md[cn].get(ln)
        fa = [(a, b) for a, b in zip(ref_p or [], (ref_p or [])[1:]) if (a, b) in dead]
        ok1 = got_t == want and ref_t == want
        ok2 = m_t == ref_t == want
        bad += (not ok1) + (not ok2)
        print("%s %s %s: (1) raw graph: hold_delta %s, ref %s, formal %d; (2) main %s (pruned graph's ref %s)%s" % (
            "ok " if ok1 and ok2 else "BAD", cn, ln, got_t, ref_t, want, m_t, pr_t,
            "; raw path crosses false arc(s) %s (+%d ps)" % (
                ", ".join("%s>%s" % (a.replace(P, ""), b.rsplit("/", 1)[1]) for a, b in fa), (pr_t or 0) - (ref_t or 0))
            if fa else ""))
cH, cP = ch_a(head_so), ch_a(so)
for ln, (fF, fS, fC) in sorted(FORMAL.items()):
    h, p, d = cH.get(ln), cP.get(ln), md["FAST_MIN"].get(ln)
    ok3 = None not in (h, p, d) and p == h + d == fC and fC == h + fF
    bad += not ok3
    print("%s (3) %s: Ch (a) fast %s; head %s + main's delta %s = %s; formal's column %+d (head + formal delta %d = %s)" % (
        "ok " if ok3 else "BAD", ln, p, h, d, (h + d) if None not in (h, d) else None, fC, fF,
        (h + fF) if h is not None else None))
ok = not bad
print("%s A116 Q3 gather_s4: %d check(s) off (4 lines x (1) and (2) at 2 corners + (3))" % ("PASS" if ok else "FAIL", bad))
sys.exit(0 if ok else 1)
