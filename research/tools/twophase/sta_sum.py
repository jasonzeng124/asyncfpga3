#!/usr/bin/env python3
"""sta_sum.py STADIR... -- one line per route from sta2.py's sta.tsv and pulse2.py's pulse.txt: L_size / L_flow, the
worst (over the corners in the file) of every hold, wait and close-delay check, and pulse2's worst P (ps, with
skew.py's guards)."""
import collections, pathlib, re, sys
for d in sys.argv[1:]:
    d = pathlib.Path(d)
    txt = (d / "sta.txt").read_text() if (d / "sta.txt").exists() else ""
    worst = collections.defaultdict(lambda: None)
    for l in (d / "sta.tsv").read_text().splitlines()[1:] if (d / "sta.tsv").exists() else []:
        cor, L, chk, launch, edge, m = l.split("\t")
        if chk in ("H", "W") and m != "NA":
            k = launch if chk == "H" else launch
            v = int(m)
            if worst[k] is None or v < worst[k][0]:
                worst[k] = (v, cor)
    ls = re.search(r"^L_size (\S+)", txt, re.M); lf = re.search(r"^L_flow (\S+)", txt, re.M)
    pw = re.search(r"worst P ([+-]\d+) ps \((\S+) (\S+)\)", (d / "pulse.txt").read_text()) if (d / "pulse.txt").exists() else None
    print("%-12s L_size %-4s L_flow %-4s %s  P %s" % (d.name, ls.group(1) if ls else "?", lf.group(1) if lf else "?",
          " ".join("%s %+d(%s)" % (k, v[0], v[1]) for k, v in sorted(worst.items()) if v),
          "%s (%s %s)" % pw.groups() if pw else "?"))
