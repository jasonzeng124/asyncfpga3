#!/usr/bin/env python3
"""pmark.py -- what a route's period P was read on, and a comparison of two routes that is always between ONE quantity
(research/tools/auto/auto_size.sh: the search phase's ship decision and the trim step's rounds; research/data/pmarker).

Why: P is the period of the net eventgraph.py's auto marker picks (the kernel request net with the longest run of equal
rise intervals). In a nest that net can sit on either loop: on edn_fir u4 (50 x 50) the search's 2-deep load-result
links make the inner trips alternate (16.0 / 18.6 ns), no inner net has a run of equal single intervals, and the auto
marker takes an outer-loop net: P = one OUTER trip (886707 ps) where the base route's P is one INNER trip (26796 ps).
auto_size.sh compared the two as one number and refused a route that is faster per call (bench latency 0.884 / 0.784
of v30's shipped route at the meas corner, research/data/ffmem/firffm/REPORT.md section 2). The same on countnegative
x2 (if_ab, 4 seeds), atax x2, and in the trim rounds of branchloop / image_resize x2 (flows v10-v17).
Two routes' markers are often different nets of the SAME loop (a search's new structure moves the auto marker's tie
among the loop's nets: su_prime n33 -> n49, su_loop_path umem_controller5 -> 3, both one iteration per period), so the
test is not the name but the loop: a net is on the marker's loop when it has as many rising edges per period of the
route's graph as the marker itself (one per iteration; S per period of a stride-S graph). A net of an outer loop is
not periodic in an inner-loop graph (no node), one of an inner loop has many rises per outer-loop period.

  pmark.py rec GRAPHDIR LINEFILE
      GRAPHDIR: research/data/eventgraph/graphs/NAME as the stack left it (lane2_run.sh, or auto_size.sh's stack memo,
      which restores the same files); LINEFILE: the stack's line (its last line is lane2_run.sh's). Prints the record:
      a first line of key=value, then one line "R<TAB>net<TAB>rises" per request net of the graph (nodes.tsv: the
      rising-edge nodes of each bridge_i.udut.*_req net in one graph period).
        P=       the line's P (as auto_size.sh reads it), NA if none
        marker=  the net the period was read on: check.txt's marker (eventgraph.py prints "marker auto (nID)") named by
                 nodes.tsv; "?" when the graph's files are not this P's (check.txt's period, per iteration, is not the
                 line's P) or are missing
        stride=  iterations per graph period (eventgraph.py's own auto stride, or lane2_run.sh's --stride 2 retry; 1)
        lat=     the latency per call summed over the stack's batches, sum of latmin x fclk_ps (benchres.txt: the
                 BENCHRES lines of the same run; latmin is the A/B's lat_call_sum_ns statistic), NA unless every
                 batch completed all its calls
        batches= batch:calls of every BENCHRES line (two lat are compared only over the same batches)
        level=   periods in the longest call (max latmin x fclk_ps / P): a marker on an inner loop gives hundreds to
                 thousands, one on the outer loop of a nest tens; a jump between two records is a loop-level change
  pmark.py cmp NEWREC BASEREC PNEW PBASE WHAT
      Exit 10: the new route is lower (the search ships it; the trim keeps the round); exit 11: not lower; any other
      status is a failure of this tool, and auto_size.sh then compares PNEW < PBASE as before (a crashed interpreter
      exits 1, so 0 / 1 are not used). Prints the log line (WHAT first).
        * the same marker net, or markers on one loop (the new marker rises as often per period of the base route's
          graph as the base marker, or the base marker as often per period of the new graph as the new marker):
          PNEW < PBASE, the numbers auto_size.sh passes -- exactly the comparison it made before;
        * no evidence of one loop: the P's may be periods of different loops (an inner and an outer trip), so the
          latency per call is compared instead (lower iff lat_new < lat_base over the same batches). Without a
          comparable latency on both, NOT lower: the base route stays (the one already measured and judged);
        * a record missing or a marker "?": PNEW < PBASE as before, and the line says the marker is unknown.
"""
import collections
import os
import re
import sys

LOWER, NOT_LOWER = 10, 11   # cmp's exit statuses (anything else: this tool failed)


def last_line(path):
    try:
        ls = [l.rstrip("\n") for l in open(path) if l.strip()]
    except OSError:
        return ""
    return ls[-1] if ls else ""


def rec(gdir, linefile):
    line = last_line(linefile)
    m = re.search(r"P=(\d+)", line)
    P = int(m.group(1)) if m else None
    lane_s2 = line.rstrip().endswith(" stride=2")
    out = {"P": str(P) if P is not None else "NA", "marker": "?", "stride": "1", "lat": "NA", "batches": "-",
           "level": "NA"}
    nf = os.path.join(gdir, "nodes.tsv")
    rises, ids = collections.Counter(), {}
    if os.path.exists(nf):
        for l in open(nf):
            f = l.rstrip("\n").split("\t")
            if len(f) > 3 and f[0] != "id":
                ids.setdefault(f[1], f[2])
                if f[3] == "R":
                    rises[f[2]] += 1
    # the marker: check.txt's first line "work W marker MK (mk) period P = X ps[ per iteration (auto stride S: ...)]"
    chk = os.path.join(gdir, "check.txt")
    first = open(chk).readline() if os.path.exists(chk) else ""
    m = re.search(r" marker (\S+) \((\S+)\) period P = (\d+) ps", first)
    if m and P is not None:
        MK, mk, X = m.group(1), m.group(2), int(m.group(3))
        s = re.search(r"per iteration \(auto stride (\d+):", first)
        out["stride"] = str(2 if lane_s2 else int(s.group(1)) if s else 1)
        if (X // 2 if lane_s2 else X) == P:   # the graph's files are this P's (lane2_run.sh: P = X / 2 on its retry)
            name = MK if MK != "auto" else ids.get(mk)
            if name:
                out["marker"] = name
    # the latency per call of the same run
    bf = os.path.join(gdir, "benchres.txt")
    rows = []
    if os.path.exists(bf):
        for l in open(bf):
            if l.startswith("BENCHRES"):
                rows.append(dict(re.findall(r"(\w+)=(\S+)", l)))
    if rows:
        out["batches"] = ",".join("%s:%s" % (d.get("batch", "?"), d.get("n", "?")) for d in rows)
        ok = all(k in d for d in rows for k in ("batch", "n", "completed", "latmin", "fclk_ps")) \
            and all(d["completed"] == d["n"] for d in rows)
        if ok:
            out["lat"] = str(sum(int(d["latmin"]) * int(d["fclk_ps"]) for d in rows))
            if P:
                out["level"] = str(round(max(int(d["latmin"]) * int(d["fclk_ps"]) for d in rows) / P))
    print(" ".join("%s=%s" % (k, out[k]) for k in ("P", "marker", "stride", "lat", "batches", "level")))
    for n in sorted(rises):
        if (n.startswith("bridge_i.udut.") and n.endswith("_req")) or n == out["marker"]:
            print("R\t%s\t%d" % (n, rises[n]))


def load(path):
    """the record: its key=value line (None without one) and its per-net rises"""
    try:
        ls = [l.rstrip("\n") for l in open(path)]
    except OSError:
        return None
    d, r = None, {}
    for l in ls:
        if d is None and l.startswith("P="):
            d = dict(re.findall(r"(\w+)=(\S+)", l))
        f = l.split("\t")
        if len(f) == 3 and f[0] == "R":
            r[f[1]] = int(f[2])
    if d is None or "marker" not in d:
        return None
    d["rises"] = r
    return d


def desc(r):
    if r is None:
        return "no record"
    return "%s (stride %s, %s per longest call)" % (r["marker"], r.get("stride", "?"), r.get("level", "NA"))


def one_loop(a, b):
    """evidence that a's and b's markers are on one loop: each graph's own marker rises as often per period as the
    other route's marker does in that graph (0 when it is not a node: not periodic there)"""
    ra, rb = a["rises"], b["rises"]
    ka, kb = ra.get(a["marker"], 0), rb.get(b["marker"], 0)
    hits = []
    if ka and ra.get(b["marker"], 0) == ka:
        hits.append("the base marker rises %d x per period of the new graph, as its own" % ka)
    if kb and rb.get(a["marker"], 0) == kb:
        hits.append("the new marker rises %d x per period of the base graph, as its own" % kb)
    seen = "new marker in the base graph %d x / base's own %d; base marker in the new graph %d x / new's own %d" % (
        rb.get(a["marker"], 0), kb, ra.get(b["marker"], 0), ka)
    return hits, seen


def cmp(newf, basef, pnew, pbase, what):
    pn, pb = int(pnew), int(pbase)
    a, b = load(newf), load(basef)
    head = "%s P markers: new P=%d on %s vs base P=%d on %s:" % (what, pn, desc(a), pb, desc(b))
    if a is None or b is None or a["marker"] == "?" or b["marker"] == "?":
        low = pn > pb   # MUTANT: P comparison inverted
        print("%s marker unknown: P compared as before: %s" % (head, "lower" if low else "not lower"))
        return LOWER if low else NOT_LOWER
    if a["marker"] == b["marker"]:
        low = pn > pb   # MUTANT: P comparison inverted
        print("%s same marker: P compared: %s" % (head, "lower" if low else "not lower"))
        return LOWER if low else NOT_LOWER
    hits, seen = one_loop(a, b)
    if hits:
        low = pn > pb   # MUTANT: P comparison inverted
        print("%s one loop (%s): P compared: %s" % (head, hits[0], "lower" if low else "not lower"))
        return LOWER if low else NOT_LOWER
    # no evidence that the two P's are periods of one loop: the latency per call is one quantity
    if a.get("lat", "NA") != "NA" and b.get("lat", "NA") != "NA" and a.get("batches") == b.get("batches"):
        ln, lb = int(a["lat"]), int(b["lat"])
        low = ln < lb
        print("%s NOT one loop (%s): latency per call compared (sum over %d batches): %d vs %d ps (%.3f): %s"
              % (head, seen, len(a["batches"].split(",")), ln, lb, ln / lb if lb else float("nan"),
                 "lower" if low else "not lower"))
        return LOWER if low else NOT_LOWER
    print("%s NOT one loop (%s) and no latency per call over the same batches (new %s / %s, base %s / %s): "
          "not lower" % (head, seen, a.get("lat"), a.get("batches"), b.get("lat"), b.get("batches")))
    return NOT_LOWER


def main():
    a = sys.argv[1:]
    if len(a) == 3 and a[0] == "rec":
        rec(a[1], a[2])
        return 0
    if len(a) == 6 and a[0] == "cmp":
        return cmp(*a[1:])
    print(__doc__, file=sys.stderr)
    return 3


if __name__ == "__main__":
    try:
        rc = main()
    except SystemExit:
        raise
    except BaseException as e:   # any failure: exit 3, and auto_size.sh compares P as before
        print("pmark.py: %s: %s" % (type(e).__name__, e))
        rc = 3
    sys.exit(rc)
