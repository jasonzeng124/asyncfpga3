#!/usr/bin/env python3
"""bodycmp.py NEW COMMITTED -- is table38.py's table NEW (made here) the committed table COMMITTED, line for line?

Compared: the kernel table's lines ("| ..."), the geomean / diagnostic / "kernels above" lines (assemble_full_v30.sh's
check, unchanged). Prints SAME or DIFFERS (first difference) and exits 0 / 1.

One known format change is allowed, and checked rather than ignored: since a9a2960867 (kwin) table38.py always prints the
column "ours with the bench's handshake / Dynamatic at edge" and its geomean line. Tables committed before it lack both.
When COMMITTED lacks the column, NEW has it and NEW's rows are bench-inclusive ("ours: bench-inclusive"), that column is
the headline ratio itself. Then, on every kernel row, the column's cell must equal the bold ratio's number (or be empty
where the row has no ratio), and NEW's handshake geomean line must equal its headline geomean. Only then is the column
dropped from NEW and the rest compared line for line. Any other difference is DIFFERS.
"""
import re
import sys

COL = "ours with the bench's handshake / Dynamatic at edge"
BODY = re.compile(r"^\| |^geomean|^diagnostic|^kernels above")


def body(L):
    return [l for l in L if BODY.match(l)]


def first_diff(a, b):
    for k, (x, y) in enumerate(zip(a, b)):
        if x != y:
            return "line %d: %s" % (k + 1, x[:70])
    return "%d vs %d lines" % (len(a), len(b))


def main(new_p, com_p):
    N, C = open(new_p).read().split("\n"), open(com_p).read().split("\n")
    bn, bc = body(N), body(C)
    if bn == bc:
        return "SAME", 0
    hn = next((l for l in bn if l.startswith("| kernel |")), None)
    hc = next((l for l in bc if l.startswith("| kernel |")), None)
    if hn is None or hc is None or COL not in hn or COL in hc:
        return "DIFFERS (%s)" % first_diff(bn, bc), 1
    if not any(l.startswith("ours: bench-inclusive") for l in N):
        return "DIFFERS (the new table is not bench-inclusive: its handshake column is not the headline ratio)", 1
    head = [c.strip() for c in hn.split("|")]          # ['', 'kernel', ..., ''] : a row's parts, same indices
    i, r = head.index(COL), head.index("**ours / Dynamatic at edge**")
    geo = re.search(r"^geomean over .*both at the GLS edge: ([0-9.]+)\*\*", "\n".join(bn), re.M)
    hg = [l for l in N if l.startswith(COL + " (geomean;")]
    if not geo or len(hg) != 1 or "= the headline here" not in hg[0] or hg[0].rsplit(" ", 1)[1] != geo.group(1):
        return "DIFFERS (handshake geomean line is not the headline geomean: %s)" % (hg[:1] or ["absent"])[0][:90], 1
    out = []
    for l in bn:
        p = l.split("|")
        if l.startswith("|") and len(p) == len(head):
            if not (l.startswith("| kernel |") or l.startswith("|---")):
                m = re.match(r"\*\*([0-9.]+)\*\*", p[r].strip())
                want = m.group(1) if m else ""
                if p[i].strip() != want and not (not m and p[i].strip() == "-"):
                    return "DIFFERS (%s: handshake column '%s' != headline ratio '%s')" % (p[1].strip(), p[i].strip(), p[r].strip()), 1
            out.append("|".join(p[:i] + p[i + 1:]))
        else:
            out.append(l)
    if out == bc:
        return "SAME (committed before table38.py's handshake column, a9a2960867: that column = the headline ratio on every row)", 0
    return "DIFFERS (%s)" % first_diff(out, bc), 1


if __name__ == "__main__":
    res, rc = main(sys.argv[1], sys.argv[2])
    print(res)
    sys.exit(rc)
