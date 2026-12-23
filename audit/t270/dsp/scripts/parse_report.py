#!/usr/bin/env python3
"""parse_report.py -- read corner_audit.py's report.txt 'every constraint' section into rows.
row: key, rule, margin, text, data (ps or None), capture/req (ps or None), guard."""
import re
NUM = re.compile(r"(?<![\w\[\.])-?\d+(?![\w\]])")
def rows(path):
    out, on, seen = {}, False, {}
    for l in open(path):
        if l.startswith("every constraint, worst first"):
            on = True; continue
        if not on: continue
        if l.startswith("gaps the audits") : break
        m = re.match(r"  (\S+)\s+([+-]\d+)  (.*)$", l.rstrip("\n"))
        if not m or l.startswith("             depends on"): continue
        rule, mg, text = m.group(1), int(m.group(2)), m.group(3)
        data = re.search(r"data (-?\d+)", text); cap = re.search(r"(?:capture|req) (-?\d+)", text)
        g = re.search(r"guard (-?\d+)", text)
        base = rule + " " + re.sub(r"\(\d+x[^)]*\)", "()", NUM.sub("#", text))
        base = re.sub(r" (at|launch|from) \S+", r" \1 ?", base)
        n = seen.get(base, 0); seen[base] = n + 1
        key = base if n == 0 else base + " #%d" % n
        out[key] = dict(rule=rule, margin=mg, text=text, data=int(data.group(1)) if data else None,
                        cap=int(cap.group(1)) if cap else None, guard=int(g.group(1)) if g else 0,
                        parent=text.split()[0])
    return out
