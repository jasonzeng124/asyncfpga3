#!/usr/bin/env python3
"""combo.py TABLE16 -- the combination check's verdict from scan/table16.tsv (research/data/v32/README.md): for every input
(kernel, form, fixture set) of a kernel some candidate changes, its md5 under HEAD, each candidate alone and all four
together; INTERACTION where the all-four netlist is not the one candidate's that changes it (or two candidates change it).
Forms the step does not try (u8) are listed but not counted."""
import sys
K4 = ["if", "dv", "em", "so"]
rows = []; hdr = None
for l in open(sys.argv[1]):
    if l.startswith("#") or not l.strip():
        continue
    f = l.rstrip("\n").split("\t")
    if f[0] == "kernel":
        hdr = f; continue
    rows.append(dict(zip(hdr, f)))
ALL = "S:" + "+".join(K4)
print("| kernel | group | form | fx | v30 | HEAD | " + " | ".join(K4) + " | all four | changed by | verdict |")
print("|---|---|---|---|---|---|" + "---|" * len(K4) + "---|---|---|")
n_int = 0; n_ch = 0
for r in rows:
    if r["form"] == "rw":
        continue
    by = [k for k in K4 if r["S:" + k] != r["S:-"]]
    allc = r[ALL] != r["S:-"]
    m3 = r["v30"] not in ("-",) and r["v30"] != r["S:-"]
    if not (by or allc or m3):
        continue
    if by == [] and not allc:
        v = "M3 only (HEAD vs v30)"
    elif len(by) == 1 and r[ALL] == r["S:" + by[0]] and (by[0] not in ("if", "em") or r["FX:if+em"] == r["FX:" + by[0]]):
        v = "one candidate; all four = it" + (" (fixture too)" if by[0] in ("if", "em") else "")
    else:
        v = "INTERACTION"; n_int += 1
    if r["tried"] == "yes":
        n_ch += 1
    print("| %s | %s | %s | %s | %s | %s | %s | %s | %s | %s |" % (r["kernel"], r["group"], r["form"] + ("" if r["tried"] == "yes" else " (not tried)"), r["fx"],
          r["v30"], r["S:-"], " | ".join(r["S:" + k] for k in K4), r[ALL], "+".join((["M3"] if m3 else []) + by) or "-", v))
print("\n%d changed inputs; %d INTERACTION" % (n_ch, n_int))
