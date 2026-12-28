#!/usr/bin/env python3
"""table_kw.py ROUTES SRC [--out-tsv F] [--md F] -- ours' re-based per-call figures at the SHIPPED route (research/data/kwin/
README.md; owner 2026-12-22 22:34 UTC "kernel only time", 22:38 UTC "STATIC timing on both sides": ours is the kernel
window of the route as shipped; Dynamatic's side -- cycles x its STA period x the matched margin -- is helper sta's maker,
which reads --out-tsv).
  ROUTES  research/data/kwin/routes_kw.tsv (mkroutes_kw.py): task n -> set, kernel, seed, form, the recorded lat_ship.
  SRC     where task n's result.txt is: REQ (origin/claude/cluster:results/REQ/n/result.txt, fetched first), or a local
          directory holding n/result.txt.
Per (kernel, seed), from kw_task.sh's result line: status, the kernel window at ship at the measured band (kwin_meas_ps)
and at SLOW_MAX (kwin_smax_ps), the bench-inclusive figure of the same runs (lat_*_ns, latmin x 12 ns: "with the bench's
handshake", kept for one table), the bench's share (lat - kwin), the reproduction check (lat_meas == the recorded lat_ship),
the simulator stamp; the window is RUN 1's per vector (owner 23:16 item 4), and run 1's TAIL per vector beside it
(tail = done rise -> done fall in this bench, rtz = the bench's ack rise -> done fall: the kernel's own return to zero; for
the throughput column, owner 23:16 item 3). A row is USED only when status=OK (gs SAME, both verdicts PASS, both windows
whole); its tail is used when tail_status_meas=ok.
Per kernel (--md): the mean over its used seeds of each figure (call set, ns) and per call (the call counts both sides run:
research/data/dynsil/k38_calls.tsv, research/data/validation/table/calls.tsv). digitsum's rows join digitdiv's (the same
circuit, table38.py's --same default)."""
import argparse, os, re, statistics as st, subprocess, sys

ap = argparse.ArgumentParser()
ap.add_argument("routes"); ap.add_argument("src")
ap.add_argument("--out-tsv", default="")
ap.add_argument("--md", default="")
ap.add_argument("--same", default="digitsum:digitdiv")
ap.add_argument("--rerun", action="append", default=[],
                help="SRC:N1,N2,...: a rerun request's results (task i = routes_kw.tsv line Ni, kw_body.sh's ROWS); a rerun's "
                     "result replaces the first request's for its route (kwin_ship_r30)")
a = ap.parse_args()
rer = {}
for x in a.rerun:
    src_, rl = x.split(":", 1)
    for i, n_ in enumerate(rl.split(","), 1):
        rer[n_] = (src_, i)
same = dict(x.split(":") for x in a.same.split(",") if x)
calls = {}
for f in ("research/data/dynsil/k38_calls.tsv", "research/data/validation/table/calls.tsv"):
    if os.path.exists(f):
        for l in open(f):
            if l.strip() and not l.startswith("#"):
                calls[l.split()[0]] = int(l.split()[1])


def result(n):
    if str(n) in rer:
        d = load(*rer[str(n)])
        if d is not None:
            if d.get("route", str(n)) != str(n):
                raise SystemExit("rerun %s task %s is route %s, not %s" % (rer[str(n)] + (d.get("route"), n)))
            return d
    return load(a.src, n)


def load(src, n):
    if os.path.isdir(src):
        p = os.path.join(src, str(n), "result.txt")
        t = open(p).read() if os.path.exists(p) else None
    else:
        r = subprocess.run(["git", "show", "origin/claude/cluster:results/%s/%s/result.txt" % (src, n)], capture_output=True, text=True)
        t = r.stdout if r.returncode == 0 else None
    if not t or not t.strip():
        return None
    return dict(re.findall(r"(\w+)=(\S+)", [l for l in t.splitlines() if "status=" in l][-1]))


def num(x):
    try:
        return float(x)
    except (TypeError, ValueError):
        return None


rows, negs = [], []
for l in open(a.routes):
    if l.startswith("#") or not l.strip():
        continue
    f = l.rstrip("\n").split("\t")
    n, st_, k, s, fm, lrec = f[0], f[1], f[2], f[3], f[4], f[7]
    d = result(n) if n != "-" else None
    if st_ == "neg":   # a negative-control task (routes_x8.tsv): not a table row; it must come out NO-CHECK
        negs.append((n, k, s, (d or {}).get("status", "MISSING"), (d or {}).get("reason", "-")))
        continue
    rows.append((n, st_, k, s, fm, lrec, d))

ns = lambda v: num(v) / 1000 if num(v) is not None else None
H = ["set", "kernel", "seed", "form", "task", "status", "kwin_meas_ns", "lat_meas_with_bench_ns", "bench_share_meas_ns",
     "kwin_smax_ns", "lat_smax_with_bench_ns", "bench_share_smax_ns", "lat_rec_ns", "lat_repro", "gs", "calls",
     "kwin_meas_per_call_ns", "sim", "gen", "gen_mode", "nextpnr", "shadow", "sim_smax", "shadow_smax",
     "tail_meas_ns", "rtz_meas_ns", "tail_smax_ns", "rtz_smax_ns", "tail_status_meas", "runs_differ_meas", "kw_task"]
out = []
for n, st_, k, s, fm, lrec, d in rows:
    d = d or {}
    km, lm = num(d.get("kwin_meas_ps")), num(d.get("lat_meas_ns"))
    ks, ls_ = num(d.get("kwin_smax_ps")), num(d.get("lat_smax_ns"))
    km = km / 1000 if km else None; ks = ks / 1000 if ks else None
    c = calls.get(same.get(k, k)) or calls.get(k)
    f3 = lambda v: "NA" if v is None else "%.3f" % v
    out.append(dict(zip(H, [st_, k, s, fm, n, d.get("status", "MISSING" if n != "-" else "NOT-TASKED"), f3(km), f3(lm),
                            f3(lm - km if km and lm else None), f3(ks), f3(ls_), f3(ls_ - ks if ks and ls_ else None),
                            lrec, d.get("lat_repro", "NA"), d.get("gs", "NA"), str(c or "NA"), f3(km / c if km and c else None),
                            d.get("sim", "NA"), d.get("gen", "NA"), d.get("gen_mode", "NA"), d.get("nextpnr", "NA"),
                            d.get("shadow", "-"), d.get("sim_smax", "NA"), d.get("shadow_smax", "NA"),
                            f3(ns(d.get("tail_meas_ps"))), f3(ns(d.get("rtz_meas_ps"))), f3(ns(d.get("tail_smax_ps"))),
                            f3(ns(d.get("rtz_smax_ps"))), d.get("tail_status_meas", "NA"), d.get("runs_differ_meas", "NA"),
                            d.get("kw_task", "NA")])))
if a.out_tsv:
    with open(a.out_tsv, "w") as o:
        o.write("\t".join(H) + "\n")
        for r in out:
            o.write("\t".join(r[h] for h in H) + "\n")


def fmt(v, p="%.1f"):
    return "-" if v is None else p % v


lines = ["# ours at the SHIPPED route, kernel only (research/data/kwin/table_kw.py; src %s)" % a.src, "",
         "Each figure is the sum over the call set (the vector file both sides run), ns, the mean over the seeds whose re-time "
         "is OK (the window and tail are run 1's per vector); \"per call\" = the meas-band figure / the number of calls. \"with the bench's handshake\" = "
         "today's bench-inclusive figure (latmin x 12 ns), shown for this table only; bench share = it minus the kernel "
         "window, of the same run.", "",
         "| set | kernel | seeds OK / tasked | kernel window, meas band | per call | with the bench's handshake | bench share | "
         "kernel window, SLOW_MAX | with the bench's handshake, SLOW_MAX | lat reproduced | not OK | tail per call (rtz per call), meas |",
         "|---|---|---|---|---|---|---|---|---|---|---|---|"]
by = {}
for r in sorted(out, key=lambda r: r["kernel"] in same):   # a kernel's own rows first: table38.py's one row per seed
    rs = by.setdefault((r["set"], same.get(r["kernel"], r["kernel"])), [])
    if not any(x["seed"] == r["seed"] and x["status"] == "OK" for x in rs) or r["status"] != "OK":
        if r["status"] == "OK":
            rs[:] = [x for x in rs if not (x["seed"] == r["seed"] and x["status"] != "OK")]
        if not any(x["seed"] == r["seed"] for x in rs) or r["status"] == "OK":
            rs.append(r)
tot = {"h": [], "v": []}
for (st_, k), rs in sorted(by.items()):
    ok = [r for r in rs if r["status"] == "OK"]
    tasked = [r for r in rs if r["status"] != "NOT-TASKED"]
    m = lambda key: st.mean(float(r[key]) for r in ok) if ok and all(r[key] != "NA" for r in ok) else None
    km, lm, ks, ls_ = m("kwin_meas_ns"), m("lat_meas_with_bench_ns"), m("kwin_smax_ns"), m("lat_smax_with_bench_ns")
    c = calls.get(k)
    rep = sum(1 for r in ok if r["lat_repro"] == "same")
    bad = ", ".join("s%s %s" % (r["seed"], r["status"]) for r in tasked if r["status"] != "OK")
    okt = [r for r in ok if r["tail_status_meas"] == "ok" and r["tail_meas_ns"] != "NA"]
    tc = ("%.2f (%.2f)" % (st.mean(float(r["tail_meas_ns"]) for r in okt) / c, st.mean(float(r["rtz_meas_ns"]) for r in okt) / c)
          if okt and c else "-")
    lines.append("| %s | %s | %d / %d | %s | %s | %s | %s | %s | %s | %d / %d | %s | %s |" % (
        "headline" if st_ == "h" else "validation", k, len(ok), len(tasked), fmt(km), fmt(km / c if km and c else None, "%.2f"),
        fmt(lm, "%.0f"), fmt(lm - km if km and lm else None) + (" (%.0f %%)" % (100 * (lm - km) / lm) if km and lm else ""),
        fmt(ks), fmt(ls_, "%.0f"), rep, len(ok), bad or "-", tc))
    if km and lm:
        tot[st_].append((k, km, lm))
lines.append("")
for st_, name in (("h", "headline (the 37)"), ("v", "validation")):
    t = tot[st_]
    if t:
        lines.append("%s: %d kernels with a kernel window; bench share of the bench-inclusive figure: median %.1f %%, range "
                     "%.1f-%.1f %%" % (name, len(t), st.median(100 * (l - w) / l for _, w, l in t),
                                       min(100 * (l - w) / l for _, w, l in t), max(100 * (l - w) / l for _, w, l in t)))
nst = {}
for r in out:
    nst[r["status"]] = nst.get(r["status"], 0) + 1
lines.append("statuses: " + ", ".join("%s %d" % kv for kv in sorted(nst.items())))
ngs = {}
for r in out:
    g_ = r["gs"].split("(")[0]
    ngs[g_] = ngs.get(g_, 0) + 1
lines.append("gs checks (SAME: against the recorded vvp run; ROWS-VVP: rows-only reference, against this task's own vvp of the "
             "same bits, kw_task.sh 1''): " + ", ".join("%s %d" % kv for kv in sorted(ngs.items())))
# bench_gate.sh's stamps (switch_land): the smax runs (and a FALLBACK meas run) -- vvp fallbacks and 1-in-20 shadow checks
sh = {}
for r in out:
    for key in ("sim", "sim_smax"):
        v = r[key].split("(")[0] if r[key] not in ("NA", "-") else None
        if v and not v.startswith("gensim"): sh[key + "=" + v] = sh.get(key + "=" + v, 0) + 1
    for key in ("shadow", "shadow_smax"):
        v = r[key].split("(")[0] if r[key] not in ("NA", "-") else None
        if v: sh[key + "=" + v] = sh.get(key + "=" + v, 0) + 1
for n, k, s, stt, why in negs:
    lines.append("NEG task %s (%s s%s, not a table row): %s %s -- %s" % (n, k, s, stt, why, "as required" if stt == "NO-CHECK"
                 else "MISSING: the request's checks are not shown" if stt == "MISSING" else "NOT NO-CHECK: THE REQUEST'S CHECKS ARE VOID"))
lines.append("simulator stamps (not the generator, and shadow checks): " + (", ".join("%s %d" % kv for kv in sorted(sh.items())) or "none"))
txt = "\n".join(lines) + "\n"
if a.md:
    open(a.md, "w").write(txt)
print(txt, end="")
