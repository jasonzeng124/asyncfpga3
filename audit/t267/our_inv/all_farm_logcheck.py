#!/usr/bin/env python3
"""all_farm_logcheck.py CLUSTER RESEARCH REPO OUT.tsv -- inventory.py's one-start log test and search replay on EVERY
farm task of our edge requests (tfedge_*, ouredge38_*, u8edge_*, val_edge_*) that left a result with rows, not only the
tables' sources: residual = edge_task.sh log.txt bytes (SKIPPED.txt) - predicted bytes of one start; per request it must
be one constant (the header's checkout / TC prefix). A resumed OUTDIR would add >= one more header and the step lines."""
import collections, importlib.util, os, re, sys

CL, RT, REPO, OUT = sys.argv[1:5]
spec = importlib.util.spec_from_file_location("inv", os.path.join(os.path.dirname(os.path.abspath(__file__)), "inventory.py"))
inv = importlib.util.module_from_spec(spec)
spec.loader.exec_module(inv)
inv.CL, inv.RT, inv.REPO = CL, RT, REPO
rows_out = []
for rq in sorted(os.listdir(CL)):
    if not re.match(r"^(tfedge_|ouredge38_|u8edge_|val_edge_)", rq):
        continue
    st = inv.readf(os.path.join(CL, rq, "status.txt")) or ""
    m = re.search(r"^commit\s+(\S+)", st, re.M)
    if not m:
        continue
    commit = m.group(1)
    ver = inv.et_version(commit)
    for t in sorted(os.listdir(os.path.join(CL, rq)), key=lambda x: (len(x), x)):
        d = os.path.join(CL, rq, t)
        res = inv.readf(os.path.join(d, "result.txt"))
        if not res or not os.path.isdir(os.path.join(d, "rungs")):
            continue
        rl = [l for l in res.splitlines() if l.startswith("status=")]
        if not rl or not rl[-1].startswith(("status=EDGE", "status=EDGE-AT-FLOOR")):
            continue
        rl = rl[-1]
        tk = inv.readf(os.path.join(d, "task.txt")) or ""
        ms = re.search(r"(research/\S+\.spec)", tk)
        if not ms:
            continue
        sp = ms.group(1)
        spec_txt = inv.git_show(commit, sp)
        if spec_txt is None:
            continue
        sf = inv.spec_fields(spec_txt)
        K = inv.kv(rl).get("kernel")
        sts = inv.starts_of(inv.readf(os.path.join(d, "log.txt")))
        J = sts[-1]["cpus"] if sts else 2
        L = inv.chain_from_rungs(os.path.join(d, "rungs"))
        rws = inv.read_rows(os.path.join(d, "rows.tsv"))
        sk = inv.readf(os.path.join(d, "SKIPPED.txt")) or ""
        mm = re.search(r"\blog\.txt\((\d+)\)", sk)
        pred, pn = (None, "no chain") if not L else inv.predict_log(d, K, sf.get("SEED"), sp, spec_txt, rl, ver, J, commit, L)
        resid = (int(mm.group(1)) - pred) if (mm and pred) else None
        sim = inv.replay(L, rws, J, ver == inv.V_STOP) if (L and rws is not None) else None
        rk = inv.kv(rl)
        rep = "-" if sim is None else ("ok" if (sim["edge"] == rk.get("edge") and sim["ff"] == rk.get("first_fail")
                                                and not sim["prob"] and str(len(rws)) == rk.get("runs")) else "DIFF " + "; ".join(sim["prob"])[:100])
        rows_out.append([rq, t, K, str(len(sts)), ",".join(s["how"] for s in sts), ver, str(J), mm.group(1) if mm else "-",
                         str(pred), str(resid), pn or "-", rep])
with open(OUT, "w") as o:
    o.write("req\ttask\tkernel\tstarts\thow\tet_version\tJ\tlog_bytes\tpred_one_start\tresidual\tpred_notes\treplay\n")
    for r in rows_out:
        o.write("\t".join(r) + "\n")
by = collections.defaultdict(collections.Counter)
for r in rows_out:
    by[r[0]][(r[9], "multi" if int(r[3]) > 1 else "one", r[11][:4])] += 1
for rq in sorted(by):
    print(rq, dict(by[rq]))
