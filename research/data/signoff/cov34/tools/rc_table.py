#!/usr/bin/env python3
"""rc_table.py CENS.LOG OUT.tsv -- cov34's census of rcache routes (cens.sh: head vs patched cens_run per route and corner)
as a table, one row per route and corner (the last cens.log line of each wins): rows head/patched, rows only in one tree
(by rule), margins changed (by rule), gap dispositions changed, gating gaps head -> patched, negative rows head ->
patched, the patched SH rows' minimum.  The base runs read the trimmed shipped JSON + prjxray SDF: their margins are not
the judged rows; only head-vs-patched differences count."""
import re, sys
R = re.compile(r"^\S+ (\S+) (slow|fast) rows (\d+)/(\d+) only_head (\d+) only_patched (\d+) \((.*?)\) margin_changed (\d+) "
               r"\((.*?)\) text_only (\d+) \| gaps changed (\d+) \((.*?)\) \| gating gaps (\d+) -> (\d+) \| neg rows (\d+) -> (\d+) "
               r"\| SH rows (\d+) min (\S+)")
last = {}
for l in open(sys.argv[1]):
    m = R.match(l)
    if m:
        last[(m.group(1), m.group(2))] = m.groups()
H = ["route", "corner", "rows_head", "rows_pat", "only_head", "only_pat", "only_pat_kinds", "margin_changed", "margin_kinds",
     "gaps_changed", "gap_kinds", "gating_head", "gating_pat", "neg_head", "neg_pat", "SH_rows", "SH_min"]
out = ["\t".join(H)]
for k in sorted(last):
    g = last[k]
    out.append("\t".join([g[0], g[1], g[2], g[3], g[4], g[5], g[6], g[7], g[8], g[10], g[11], g[12], g[13], g[14], g[15], g[16], g[17]]))
open(sys.argv[2], "w").write("\n".join(out) + "\n")
for l in out[1:]:
    p = l.split("\t")
    print("%-58s %-6s %-9s only_h %-3s only_p %-3s %-12s mc %-3s gaps %-3s gating %s->%s neg %s->%s SHmin %s" % (
        p[0], p[1], p[2] + "/" + p[3], p[4], p[5], p[6][:12], p[7], p[9], p[11], p[12], p[13], p[14], p[16]))
