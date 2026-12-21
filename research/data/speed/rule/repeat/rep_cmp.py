"""rep_cmp.py REPORT_A REPORT_B -- how much of a rule run's measured result repeats in the next round's run.
Rows: the report's 'every constraint' list (rule, margin, text) and its 'depends on' entries (line, sensitivity)."""
import collections, re, sys

def parse(p):
    rows, deps, on = [], [], False
    cur = None
    for ln in open(p):
        if ln.startswith("every constraint"):
            on = True; continue
        if not on:
            continue
        if ln.startswith("gaps the audits") or (ln.strip() == "" and rows):
            if ln.strip() == "":
                continue
            break
        m = re.match(r"^  (\S+)\s+([+-]?\d+)  (.*)$", ln.rstrip("\n"))
        if m and not ln.startswith("             depends on:"):
            cur = (m.group(1), int(m.group(2)), m.group(3)); rows.append(cur); continue
        m = re.match(r"^\s+depends on: (.*)$", ln.rstrip("\n"))
        if m and cur:
            for d in m.group(1).split(", "):
                mm = re.match(r"^(.*)\(-(.*)\)$", d)
                deps.append((cur, mm.group(1), mm.group(2)))
    return rows, deps

a, b = parse(sys.argv[1]), parse(sys.argv[2])
ra, rb = collections.Counter(a[0]), collections.Counter(b[0])
same_rows = sum((ra & rb).values())
da, db = collections.Counter(a[1]), collections.Counter(b[1])
same_deps = sum((da & db).values())
# per line: its whole column (every constraint row it is on, with the value) identical?
col = lambda deps: {m: collections.Counter((r, v) for r, mm, v in deps if mm == m) for m in {x[1] for x in deps}}
ca, cb = col(a[1]), col(b[1])
lines = sorted(set(ca) | set(cb))
same_cols = sum(1 for m in lines if ca.get(m) == cb.get(m))
# keyed by rule + text without numbers: which constraints kept their identity but moved
key = lambda r: (r[0], re.sub(r"[+-]?\d+", "#", r[2]))
ka = collections.Counter(key(r) for r in a[0]); kb = collections.Counter(key(r) for r in b[0])
print("rows %d -> %d, identical %d (%.1f %% of B); same identity (numbers masked) %d (%.1f %%)" % (
    len(a[0]), len(b[0]), same_rows, 100.0 * same_rows / max(1, len(b[0])), sum((ka & kb).values()),
    100.0 * sum((ka & kb).values()) / max(1, len(b[0]))))
print("sensitivity entries %d -> %d, identical %d (%.1f %% of B)" % (len(a[1]), len(b[1]), same_deps,
                                                                    100.0 * same_deps / max(1, len(b[1]))))
print("lines with a sensitivity column %d -> %d; column identical %d of %d (%.1f %%)" % (
    len(ca), len(cb), same_cols, len(lines), 100.0 * same_cols / max(1, len(lines))))
