#!/usr/bin/env python3
"""benchfall.py -- the bench's request fall out of our kernel window, per call (owner's weekly review 2026-12-24 16:20,
item 1b; helper benchfall: $SHARED/helpers/benchfall/keep/README.md).

WHAT IS SUBTRACTED: only the bench's own request-fall latency.  cells/hw/gen_bench.py clears req_core ASYNCHRONOUSLY on
the kernel's acknowledge (req_clr = i_ack_pl | ~aresetn; no synchronizer, no aclk edge on this path): once the bridge's
C-tree over every kernel input's ack (bridge_i.ufork) rises, the request falls one "clear path" later (the ack's route ->
the req_clr LUT -> route -> the flop's SR -> Q; 0.9-2.6 ns at SLOW_MAX on the sample).  An IDEAL bench drops the request
at the C-tree's rise (benchfall_mon.py BF_MODE=ideal: a GLS-side force on the request flop's Q net; nothing in cells/rtl
or the kernel netlist changes).  Per call (run 1 of each vector: cells/gls/ps/kwin_sum.py's rule):
    corrected = min(base, max(ideal, base - clrpath))
the ideal bench's window, never longer than the normal bench's and never shorter than it by more than the bench's own
clear path: no other time is attributed to the bench (take the longer number when in doubt, CLAUDE.md).
NOT subtracted (kernel time, or not the request's fall): the time the kernel takes to acknowledge its inputs (the bulk of
the trace37/38 "+20-28 ns": test_memory_12's store joins hold `start` ~85 ns at SLOW_MAX), the bridge's C-tree, the
request's route to the kernel, the coupling of the kernel's inputs through the bench's ONE request, the end sink.

INPUTS
  base   the normal bench's figures: a GLS run.log (KWIN + BENCHRES lines) or the flow's kwin_<corner>.tsv
         (kwin_sum.py --tsv: batch n_runs windows kwin_run1 ...); both give run 1's window per batch.
  ideal  the ideal bench's run.log (KWIN + BENCHRES + BFALL lines of benchfall_mon.py BF_MODE=ideal): its run-1 windows and,
         per call, clrpath (= srr + TCKQ - 1 - iack, the clear path read on the flop's own SR pin).  Older logs without
         clrpath: --probe PROBE_RUN_LOG (BF_MODE=probe: clr = reqf - iack, the same number).

SUBCOMMANDS
  pair BASE IDEAL [--probe PROBE] [--rows]   one summary line (and with --rows one line per batch):
        kwin_ps=B kwin_bf_ps=S bf_delta_ps=S-B bf_changed=N/M bf_clrpath_ps=min..max bf_ideal_longer=K bf_clamped=J
        bf_status=ok|<why>      (a consumer must not use kwin_bf_ps unless bf_status=ok)
  table ROOT...                one TSV row per (route, corner): every ROOT/<route>/<corner>_base/run.log with a sibling
        <corner>_ideal/run.log (helper benchfall's GLS dirs), or a flow task's result dir with kwin_<corner>.tsv and
        bfall_<corner>.log (research/data/v34/v34_build.sh step c')
Refuses (bf_status != ok): different batch counts or run counts, a batch whose ideal run-1 call has no BFALL line or no
clear path, a BFALL-ERROR line, a forced count that is not one per call, KWIN req=none."""
import os
import re
import sys

BREAK = os.environ.get("BENCHFALL_BREAK", "")   # test_benchfall.sh's negative controls only


def batches_log(path):
    """run.log -> ([(batch, [(call, win), ...]), ...], {call: BFALL dict}, notes)"""
    out, pend, bf, notes = [], [], {}, []
    for l in open(path, errors="replace"):
        if l.startswith("KWIN "):
            d = dict(re.findall(r"(\w+)=(\S+)", l))
            if d.get("req") == "none" or "win" not in d:
                notes.append("req=none-call-%s" % d.get("call"))
                continue
            pend.append((int(d["call"]), int(d["win"])))
        elif l.startswith("BFALL call="):
            d = dict(re.findall(r"([\w:]+)=(-?\d+)", l))
            bf[int(d["call"])] = {k: int(v) for k, v in d.items()}
        elif l.startswith("BFALL-ERROR"):
            notes.append("BFALL-ERROR")
        elif l.startswith("BENCHRES "):
            j = int(re.search(r"batch=(\d+)", l).group(1))
            out.append((j, pend))
            pend = []
    if pend:
        notes.append("%d-KWIN-after-last-BENCHRES" % len(pend))
    return out, bf, notes


def batches_tsv(path):
    out = []
    for l in open(path):
        if l.startswith("#") or not l.strip():
            continue
        f = l.rstrip("\n").split("\t")
        ws = [int(x) for x in f[2].split(",")] if f[2] not in ("-", "") else []
        out.append((int(f[0]), [(None, w) for w in ws]))
    return out, {}, []


def load(path):
    return batches_log(path) if not path.endswith(".tsv") else batches_tsv(path)


def pair(base, ideal, probe=None):
    """-> (summary dict, rows)"""
    B, _, nb = load(base)
    I, bfi, ni = batches_log(ideal)
    bfp = batches_log(probe)[1] if probe else {}
    why = [x for x in nb if x != "BFALL-ERROR"] + ni
    if len(B) != len(I):
        why.append("batches-%d-vs-%d" % (len(B), len(I)))
    rows = []
    S = Bs = 0
    nch = ilong = clamp = 0
    clrs = []
    for (jb, wb), (ji, wi) in zip(B, I):
        if jb != ji or len(wb) != len(wi) or not wb:
            why.append("batch-%d-runs-%d-vs-%d" % (jb, len(wb), len(wi)))
            continue
        b, (ci, i) = wb[0][1], wi[0]
        f = bfi.get(ci, {})
        cp = f.get("clrpath", -1)
        if cp is None or cp < 0:
            cp = bfp.get(ci, {}).get("clr", -1) if bfp else -1
        if cp < 0:
            why.append("no-clrpath-call-%d" % ci)
            continue
        if f.get("forced", -1) < 1 and BREAK != "noforcecheck":
            why.append("call-%d-not-forced" % ci)
        clrs.append(cp)
        if BREAK == "noclamp":
            c = i
        elif BREAK == "allclr":
            c = b - cp
        else:
            c = min(b, max(i, b - cp))
        if i > b:
            ilong += 1
        if i < b - cp:
            clamp += 1
        if c != b:
            nch += 1
        S += c
        Bs += b
        rows.append((jb, ci, b, i, cp, c))
    # one forced call per call of the ideal run (benchfall_mon.py counts them): the last BFALL line's forced = its call + 1
    if bfi and BREAK != "noforcecheck":
        last = bfi[max(bfi)]
        if last.get("forced", 0) != max(bfi) + 1:
            why.append("forced-%d-of-%d-calls" % (last.get("forced", 0), max(bfi) + 1))
    st = "ok" if not why else ",".join(sorted(set(why)))[:200]
    s = dict(kwin_ps=Bs, kwin_bf_ps=S, bf_delta_ps=S - Bs, bf_changed="%d/%d" % (nch, len(rows)),
             bf_clrpath_ps="%d..%d" % (min(clrs), max(clrs)) if clrs else "NA", bf_ideal_longer=ilong, bf_clamped=clamp,
             bf_status=st)
    return s, rows


def fmt(s):
    return " ".join("%s=%s" % (k, s[k]) for k in ("kwin_ps", "kwin_bf_ps", "bf_delta_ps", "bf_changed", "bf_clrpath_ps",
                                                  "bf_ideal_longer", "bf_clamped", "bf_status"))


def main():
    a = sys.argv[1:]
    if not a or a[0] not in ("pair", "table"):
        sys.exit(__doc__)
    if a[0] == "pair":
        probe = a[a.index("--probe") + 1] if "--probe" in a else None
        s, rows = pair(a[1], a[2], probe)
        if "--rows" in a:
            print("# batch call base_ps ideal_ps clrpath_ps corrected_ps")
            for r in rows:
                print("\t".join(map(str, r)))
        print(fmt(s))
        return 0 if s["bf_status"] == "ok" else 1
    print("kernel\tseed\tform\troute\tcorner\tkwin_ps\tkwin_bf_ps\tbf_delta_ps\tbf_rel\tbf_changed\tbf_clrpath_ps\tbf_ideal_longer\tbf_clamped\tbf_status\tsrc")
    rc = 0
    for root in a[1:]:
        cands = []
        for c in ("smax", "meas"):
            if os.path.exists(os.path.join(root, "kwin_%s.tsv" % c)):          # a flow task's result dir
                kv = dict(re.findall(r"(\w+)=(\S+)", open(os.path.join(root, "result.txt")).readline())) \
                    if os.path.exists(os.path.join(root, "result.txt")) else {}
                route = "%s_s%s_%s" % (kv.get("kernel", "?"), kv.get("seed", "?"), kv.get("form", "?"))
                cands.append((route, c, os.path.join(root, "kwin_%s.tsv" % c), os.path.join(root, "bfall_%s.log" % c), None))
        if not cands:
            for d in sorted(os.listdir(root)):
                for c in ("smax", "meas"):
                    g = os.path.join(root, d)
                    b, i, p = (os.path.join(g, "%s_%s" % (c, m), "run.log") for m in ("base", "ideal", "probe"))
                    if os.path.exists(b) and os.path.exists(i):
                        cands.append((d, c, b, i, p if os.path.exists(p) else None))
        for route, c, b, i, p in cands:
            m = re.match(r"^(.*)_s(\d+)_(x2|u4|u8|p8|\?)$", route)
            ksf = "\t".join(m.groups()) if m else "?\t?\t?"
            if not os.path.exists(i):
                print("%s\t%s\t%s\tNA\tNA\tNA\tNA\tNA\tNA\tNA\tNA\tno-ideal-run\t%s" % (ksf, route, c, b))
                continue
            s, _ = pair(b, i, p)
            rel = "%.5f" % (s["kwin_bf_ps"] / s["kwin_ps"]) if s["kwin_ps"] else "NA"
            print("\t".join(str(x) for x in (ksf, route, c, s["kwin_ps"], s["kwin_bf_ps"], s["bf_delta_ps"], rel, s["bf_changed"],
                                             s["bf_clrpath_ps"], s["bf_ideal_longer"], s["bf_clamped"], s["bf_status"], i)))
            rc |= s["bf_status"] != "ok"
    return rc


if __name__ == "__main__":
    sys.exit(main())
