#!/usr/bin/env python3
"""census_sum.py RAW -- em_fof.sh's lines -> the census table (markdown) and the changed-kernel lists.
Groups: h = a kernel of research/data/headline38/ours_v30.tsv (with the form(s) v30 ships), v = one of
research/data/validation/table/ours_val.tsv, s = any other fixture (suite only: no table row), rw = a memo-rewrite MLIR."""
import re, sys, collections
raw = [l.split() for l in open(sys.argv[1]) if l.strip() and l.strip() != "DONE"]
def ships(tsv):
    L = open(tsv).read().splitlines(); h = L[0].split("\t"); d = collections.defaultdict(set)
    for r in L[1:]:
        c = dict(zip(h, r.split("\t"))); d[c["kernel"]].add(c["form"])
    return d
H = ships("research/data/headline38/ours_v30.tsv"); V = ships("research/data/validation/table/ours_val.tsv")
rows = []
for f in raw:
    tag = f[0]; kv = dict(x.split(":", 1) for x in f[5:] if ":" in x)
    form, _, k = tag.partition("_")
    if tag.startswith("rw_") or form not in ("x2", "u4", "p8", "u8", "vx2", "vu4", "vp8", "vu8"):
        pass
    rows.append((tag, f[1:5], kv))
print("| input | set | v30 ships | folinks | RFAST folinks HEAD -> +fofall | HEAD+ffm -> +fofall | at HEAD | at HEAD+ffm | f0 = HEAD | hk = fofall | bd_mem |")
print("|---|---|---|---|---|---|---|---|---|---|---|")
chH, chM = collections.defaultdict(list), collections.defaultdict(list)
for tag, md, kv in sorted(rows):
    m = re.match(r"(x2|u4|p8|u8|rw)(v?)_(.+)", tag)
    form, vv, k = (m.group(1), m.group(2), m.group(3)) if m else ("?", "", tag)
    st = "v" if vv else ("rw" if form == "rw" else ("h" if k in H else "s"))
    sh = ",".join(sorted(H.get(k, set()) if st == "h" else V.get(k, set()) if st == "v" else set())) or "-"
    fr = re.match(r"h(\d+)->f(\d+),m(\d+)->mf(\d+)", kv.get("folinkRFAST", ""))
    fl = kv.get("folinks", "").split("/")[0] or "-"
    if kv.get("HEAD") == "BOTH-FAIL": continue
    print(f"| {tag} | {st} | {sh} | {fl} | {fr.group(1)} -> {fr.group(2)} | {fr.group(3)} -> {fr.group(4)} | {kv.get('HEAD')} | {kv.get('FFM')} | {kv.get('f0')} | {kv.get('hk')} | {kv.get('memport')} |")
    if kv.get("HEAD") == "CHANGED": chH[st].append(f"{k}({form})")
    if kv.get("FFM") == "CHANGED": chM[st].append(f"{k}({form})")
nf = sum(1 for _, _, kv in rows if kv.get("HEAD") == "BOTH-FAIL")
print(f"\nrefused by every tree: {nf} of {len(rows)} inputs")
for nm, ch in (("HEAD -> HEAD+fofall", chH), ("HEAD+ffm -> HEAD+ffm+fofall", chM)):
    print(f"\n{nm}: {sum(len(v) for v in ch.values())} inputs change")
    for st in ("h", "v", "s", "rw"):
        print(f"  {st} ({len(set(x.split('(')[0] for x in ch[st]))} kernels): {' '.join(sorted(ch[st]))}")
bad0 = [t for t, _, kv in rows if kv.get("f0") != "SAME"]
print(f"\nf0 (fofall tree with BDC_FORK_OUT_FASTFALL=0) differs from HEAD on: {bad0 or 'none'}")
badk = [t for t, _, kv in rows if kv.get("hk") != "SAME" and kv.get("memport") == "0"]
print(f"hk (HEAD + the old knob =1) differs from HEAD+fofall on a no-memory input: {badk or 'none'}")
memk = [t for t, _, kv in rows if kv.get("hk") != "SAME" and kv.get("memport") != "0"]
print(f"hk differs on memory inputs (expected: the old knob put RFAST on memory functions, fofall follows link fast fall): {len(memk)}")
