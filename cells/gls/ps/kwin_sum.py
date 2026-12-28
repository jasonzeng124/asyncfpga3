#!/usr/bin/env python3
"""kwin_sum.py RUN_LOG [--tsv OUT] -- the kernel window per call from a bench run's log (research/data/kwin/README.md;
owner 2026-12-22 22:34 UTC: our per-call time is the GLS kernel window, against Dynamatic's cycles x period).

Reads the KWIN / KWTAIL lines (cells/gls/ps/gen_kwin_mon.py's monitor, printed identically by vvp and the compiled
simulator) and the BENCHRES lines.  The KWIN lines printed before BENCHRES batch=J (and after batch J-1's) are batch J's
calls: its NRUNS runs of one vector; a KWTAIL line belongs to the KWIN line of the same call number.
Per batch the figure is RUN 1's (owner 2026-12-22 23:16 UTC, item 4: "take run 1's window. latmin is the minimum over 2
runs, and on memory kernels run 2 works on run 1's output"): the batch's first KWIN line, and that call's KWTAIL.
Prints ONE line (stdout):
  kwin_call_sum_ps=S kwin_call_med_ps=M kwin_tail_sum_ps=T kwin_rtz_sum_ps=Z kwin_tail_status=ok|... kwin_nvec=N
  kwin_calls=C lat_call_sum_ns=L lat_runs_differ=D kwin_status=ok|...
    S  the sum over batches of run 1's window (ps): the per-call time of the call set, kernel only; M its median
    T  the sum over batches of run 1's tail, done rise -> done fall (ps; the bench's ack latency included)
    Z  the sum over batches of run 1's rtz, the bench's ack rise -> done fall (ps): the kernel's own return to zero
       once acked.  The tail charged per call for throughput (owner 23:16 item 3) is Z with an environment that acks
       at once, T with this bench's.  kwin_tail_status: ok, or why T / Z are NA (a run-1 call with no KWTAIL line, or
       ack=none).
    L  the bench-inclusive figure of the same run (sum of latmin x the batch's fclk_ps, 12 ns unless the bench missed
       12 ns at the run's corner; suite_one.sh's lat_call_sum_ns), for one table
    D  the number of batches whose latmin != latmax: there the bench-inclusive figure may be run 2's, not run 1's
  kwin_status: ok, or why S is not a whole call set (no-monitor: no KWIN line at all; batch J has K windows of N runs;
  req=none in batch J; a batch with no BENCHRES line) -- a consumer must not use S unless ok.
  and LAST the two result-line tokens (blank-free; flows put them beside sim= / shadow=):
  kwin=S                 (kwin_status ok)   or  kwin=NA(<kwin_status>)
  kwtail=T/Z             (kwin_tail_status ok) or  kwtail=NA(<kwin_tail_status>)
--tsv OUT: one line per batch: batch n_runs windows(ps, comma, run order) kwin(run 1) tail(run 1) rtz(run 1)
latmin_ns latmax_ns (x fclk_ps)."""
import re, statistics as st, sys

log = sys.argv[1]
tsv = sys.argv[sys.argv.index("--tsv") + 1] if "--tsv" in sys.argv else None
pend, rows, bad, tbad = [], [], [], []
tails = {}
nk = 0
for l in open(log, errors="replace"):
    if l.startswith("KWIN "):
        nk += 1
        d = dict(re.findall(r"(\w+)=(\S+)", l))
        pend.append((int(d["call"]), int(d["win"]) if "win" in d and d.get("req") != "none" else None))
    elif l.startswith("KWTAIL "):
        d = dict(re.findall(r"(\w+)=(\S+)", l))
        tails[int(d["call"])] = (int(d["tail"]), int(d["rtz"]) if "rtz" in d else None)
    elif l.startswith("BENCHRES "):
        d = dict(re.findall(r"(\w+)=(\S+)", l))
        j, n = int(d["batch"]), int(d.get("n", "0"))
        w = pend; pend = []
        if any(x[1] is None for x in w):
            bad.append("req=none-in-batch-%d" % j)
        ws = [x for x in w if x[1] is not None]
        if len(ws) != n or d.get("completed") != str(n):
            bad.append("batch-%d-has-%d-windows-of-%d-runs(completed=%s)" % (j, len(ws), n, d.get("completed")))
        # the bench's period of this batch (BENCHRES fclk_ps: 12 ns, or longer where the bench misses 12 ns at the run's
        # corner, research/tools/eventgraph/bench_gate.sh + cells/gls/ps/bench_sta.py); whole ns
        fp = int(d["fclk_ps"]) if re.match(r"^\d+$", d.get("fclk_ps", "")) else 12000
        lat = int(d["latmin"]) * fp // 1000 if re.match(r"^\d+$", d.get("latmin", "")) else None
        lax = int(d["latmax"]) * fp // 1000 if re.match(r"^\d+$", d.get("latmax", "")) else None
        rows.append([j, n, ws, w[0] if w else None, lat, lax])
if nk == 0:
    bad.insert(0, "no-monitor(no-KWIN-line)")
if pend:
    bad.append("%d-KWIN-lines-after-the-last-BENCHRES" % len(pend))
if not rows:
    bad.append("no-BENCHRES")
out = []
for j, n, ws, first, lat, lax in rows:
    k1 = first[1] if first else None
    tl = tails.get(first[0]) if first else None
    if tl is None:
        tbad.append("no-KWTAIL-batch-%d" % j)
    elif tl[1] is None:
        tbad.append("ack=none-batch-%d" % j)
    out.append((j, n, [x[1] for x in ws], k1, tl[0] if tl else None, tl[1] if tl else None, lat, lax))
kw = [r[3] for r in out if r[3] is not None]
tt = [r[4] for r in out if r[4] is not None]
rz = [r[5] for r in out if r[5] is not None]
lat = [r[6] for r in out if r[6] is not None]
nd = sum(1 for r in out if r[6] is not None and r[7] is not None and r[6] != r[7])
cut = lambda b: ",".join(b[:3]) + ("(+%d)" % (len(b) - 3) if len(b) > 3 else "") if b else "ok"
tok = not tbad and not bad and len(tt) == len(out)
print("kwin_call_sum_ps=%s kwin_call_med_ps=%s kwin_tail_sum_ps=%s kwin_rtz_sum_ps=%s kwin_tail_status=%s kwin_nvec=%d kwin_calls=%d "
      "lat_call_sum_ns=%s lat_runs_differ=%d kwin_status=%s" % (
          sum(kw) if kw else "NA", int(st.median(kw)) if kw else "NA", sum(tt) if tok else "NA", sum(rz) if tok else "NA",
          cut(tbad) if not bad else "window-not-ok", len(rows), nk, sum(lat) if lat else "NA", nd, cut(bad))
      + " kwin=%s kwtail=%s" % (sum(kw) if kw and not bad else "NA(%s)" % cut(bad),
                                "%d/%d" % (sum(tt), sum(rz)) if tok else "NA(%s)" % (cut(tbad) if not bad else "window-not-ok")))
if tsv:
    with open(tsv, "w") as f:
        f.write("# batch n_runs windows_ps kwin_run1_ps tail_run1_ps rtz_run1_ps latmin_ns latmax_ns (x fclk_ps; cells/gls/ps/kwin_sum.py %s)\n" % log)
        na = lambda v: "NA" if v is None else str(v)
        for j, n, ws, a, t, z, la, lx in out:
            f.write("%d\t%d\t%s\t%s\t%s\t%s\t%s\t%s\n" % (j, n, ",".join(map(str, ws)) or "-", na(a), na(t), na(z), na(la), na(lx)))
