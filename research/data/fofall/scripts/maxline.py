#!/usr/bin/env python3
"""maxline.py -- for every shipped route of flow v30 (research/data/headline38/ours_v30.tsv, research/data/validation/table/
ours_val.tsv: the spec header's "farm results REQ/TASK"), the in-place sizer's round-1 'added' count and the longest
request lines of the final sizes (sizes_final.vh of the shipped form), from origin/claude/cluster.  Flags a route whose
longest link line is >= 100 elements (the runaway shape: tripfuse_a sqrtsub s1's ucontrol_merge0_rlink 205, arm B's
collatz64 s2 402).  Run in a checkout with origin/claude/cluster fetched.  Prints TSV."""
import re, subprocess, sys
def show(p):
    r = subprocess.run(["git", "show", f"origin/claude/cluster:{p}"], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None
def ls(p):
    r = subprocess.run(["git", "ls-tree", "-r", "--name-only", "origin/claude/cluster", p], capture_output=True, text=True)
    return r.stdout.split()
rows = []
for tsv in ("research/data/headline38/ours_v30.tsv", "research/data/validation/table/ours_val.tsv"):
    L = open(tsv).read().splitlines(); h = L[0].split("\t")
    for r in L[1:]:
        c = dict(zip(h, r.split("\t")))
        if c.get("spec"): rows.append((tsv.split("/")[-1], c))
SZ = re.compile(r"`define BD_SZ_BRIDGE_I_UDUT_(\S+)\s+(\d+)")
print("table\tkernel\tseed\tform\tfarm\tround1_added\tmax_line\tmax_inst\trlinks_max\tfolinks_max\tflag")
for tab, c in rows:
    k, s, form, spec = c["kernel"], c["seed"], c["form"], c["spec"]
    try: head = open(spec).readline()
    except OSError: print(f"{tab}\t{k}\t{s}\t{form}\t-\tno spec"); continue
    m = re.search(r"farm results (\S+?)\)", head) or re.search(r"farm results (\S+)", head)
    if not m: print(f"{tab}\t{k}\t{s}\t{form}\t-\t{head.split('(')[1][:40] if '(' in head else 'no farm task'}"); continue
    ref = m.group(1).rstrip(":;,)")
    m2 = re.match(r"part_\w+/(.+)_(\d+)$", ref)
    if m2: ref = f"{m2.group(1)}/{m2.group(2)}"
    files = ls(f"results/{ref}/")
    sub = {"x2": "su", "x4": "u4", "u4": "u4", "p8": "p8"}.get(form, "su")
    cand = [f for f in files if f.endswith("sizes_final.vh") and f"/auto/{sub}/" in f] or [f for f in files if f.endswith("auto/sizes_final.vh")]
    szr = [f for f in files if f.endswith("sizer_0.txt") and f"/auto/{sub}/" in f] or [f for f in files if f.endswith("auto/sizer_0.txt")]
    if not cand: print(f"{tab}\t{k}\t{s}\t{form}\t{ref}\tno sizes_final.vh"); continue
    sz = {a: int(b) for a, b in SZ.findall(show(cand[0]) or "")}
    lines = {a: b for a, b in sz.items() if not a.endswith(("_UACK", "_SDELAY")) and ("LINK" in a or "MUX" in a)}
    mi = max(lines, key=lines.get) if lines else "-"
    rl = max([b for a, b in lines.items() if a.endswith("_RLINK")] or [0])
    fl = max([b for a, b in lines.items() if a.endswith("_FOLINK")] or [0])
    add = "-"
    if szr:
        t = show(szr[0]) or ""; mm = re.search(r"round 1 .*?added (\d+)", t); add = mm.group(1) if mm else "-"
    flag = "RUNAWAY?" if lines and lines[mi] >= 100 else ""
    print(f"{tab}\t{k}\t{s}\t{form}\t{ref}\t{add}\t{lines.get(mi, 0)}\t{mi}\t{rl}\t{fl}\t{flag}")
