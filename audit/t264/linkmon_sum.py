#!/usr/bin/env python3
"""T264: linkmon_sum.py RUN_LOG OWN_EXP COL BENCH_VERDICT [KERNEL_BENCH_V] -- the audit's verdict on one monitored run:
the bench's BENCHRES lines against OWN_EXP (one expected result word per vector line, hex), then per storage stage the least
time its data was stable at its request's rise (MIN), the late changes, and which stages are fed by a fused region."""
import re, sys
log, exp, col, bg = sys.argv[1:5]
bv = sys.argv[5] if len(sys.argv) > 5 else None
txt = open(log, errors="replace").read()
lines = [l.split() for l in open(exp) if l.strip()]
rb, res = {}, {}
if lines and lines[0][0] in ("RES", "RB"):   # suite_orc.py's memory-kernel oracle: "RES c r v" / "RB c mem i v"
    for w in lines:
        if w[0] == "RB": rb.setdefault((int(w[1]), int(w[2])), {})[int(w[3])] = w[4]
        elif w[0] == "RES": res[int(w[1])] = w[3]          # the last run's value is the one the bench reports
    ncall = 1 + max([c for c, _ in rb] + list(res))
    e = [res.get(c, "00000000") for c in range(ncall)]    # a void kernel: the bench's ODATA is its constant 0
else:
    e = [w[0] for w in lines]
got, memgot, membad = {}, {}, set()
for l in txt.splitlines():
    if l.startswith("BENCHRES"):
        d = dict(re.findall(r"(\w+)=(\S+)", l)); got[int(d["batch"])] = d
    elif l.startswith("BENCHMEM ") and "FILL FAILED" in l:
        membad.add(int(re.search(r"batch=(\d+)", l).group(1)))
    elif l.startswith("BENCHMEMCHK"):
        d = dict(re.findall(r"(\w+)=(\S+)", l))
        if int(d["bad"]): membad.add(int(d["batch"]))
    elif l.startswith("BENCHMEM "):
        d = dict(re.findall(r"(\w+)=(\S+)", l)); memgot[(int(d["batch"]), int(d["mem"]))] = d["data"].split(",")
for (c, m), words in rb.items():   # every array read back after the batch must equal the C's, word for word
    if memgot.get((c, m)) != [words[i] for i in range(len(words))]: membad.add(c)
for j in membad: got.pop(j, None)
def clean(d):     # runs agreed (mism_st bit 0 clear; an x / z mism_st is not clean) and no x / z in sig (as T263's selmon_sum.py)
    m = d.get("mism_st", "0")
    return re.fullmatch(r"[0-9a-fA-F]+", m) is not None and not int(m, 16) & 1 and not re.search(r"[xXzZ]", d.get("sig", ""))
okn = sum(1 for j, x in enumerate(e) if j in got and got[j]["odata"] == x and clean(got[j]) and got[j]["completed"] == got[j]["n"])
own = ("PASS" if okn == len(e) else "FAIL") + " %d/%d" % (okn, len(e)) + (" (arrays: %d checked, bad batches %s)" % (len(rb), sorted(membad)) if rb else "")
mins, late, latn = {}, {}, {}
for m in re.finditer(r"^LINKMON MIN (\S+) (\d+) (\d+)", txt, re.M):
    mins[m.group(1)] = min(mins.get(m.group(1), 1 << 60), int(m.group(2)))
for m in re.finditer(r"^LINKMON LATE (\S+) (\d+) (\d+)", txt, re.M):
    late[m.group(1)] = [max(late.get(m.group(1), [0])[0], int(m.group(2)))]
for m in re.finditer(r"^LINKMON LATEN (\S+) (\d+)", txt, re.M):
    latn[m.group(1)] = int(m.group(2))
emin, opn, opnn = {}, {}, {}
for m in re.finditer(r"^LINKMON ENMIN (\S+) (\d+) (\d+)", txt, re.M):
    emin[m.group(1)] = min(emin.get(m.group(1), 1 << 60), int(m.group(2)))
for m in re.finditer(r"^LINKMON OPEN (\S+) (\d+) (\d+)", txt, re.M):
    opn[m.group(1)] = max(opn.get(m.group(1), 0), int(m.group(2)))
for m in re.finditer(r"^LINKMON OPENN (\S+) (\d+)", txt, re.M):
    opnn[m.group(1)] = int(m.group(2))
xch = {}
for m in re.finditer(r"^LINKMON XCHG (\S+) ", txt, re.M):
    xch[m.group(1)] = xch.get(m.group(1), 0) + 1
reg = set()
if bv:   # a stage is a REGION-OUT only if its data comes from a bdc_fused_* instance (its <r>_zdata bus or its z_data net)
    src = open(bv).read()
    fz = set()
    for body in re.findall(r"\bbdc_fused_\w+\s*(?:#\((?:[^()]|\([^()]*\))*\))?\s*\w+\s*\((.*?)\);", src, re.S):
        fz.update(re.findall(r"\.z_data\((\w+)", body))
    for body in re.findall(r"\bbdc_fused_\w+\s*(?:#\((?:[^()]|\([^()]*\))*\))?\s*\w+\s*\((.*?)\);", src, re.S):
        fz.update(re.findall(r"\.zdata\((\w+)", body))
    alias = dict(re.findall(r"^\s*assign\s+(\w+)\s*=\s*(\w+)(?:\[[^\]]*\])?\s*;", src, re.M))   # a fork's outputs
    def root(x):
        for _ in range(20):
            if x not in alias: break
            x = alias[x]
        return x
    for name, d in re.findall(r"(?:bd_link|bd_pipe)\s*#\((?:[^()]|\([^()]*\))*\)\s*(\w+)\s*\(.*?\.data_in\(([^)]*)\)", src, re.S):
        d = d.strip()
        if "_zdata" in d or root(re.sub(r"\[.*", "", d)) in fz:
            reg.add(name)
print("%s own-oracle %s | bench_gate: %s" % (col, own, bg))
print("%s monitored stages with a MIN line: %d; with late changes: %d; with a change while the latch was open: %d; with a data bit going to / from x after reset: %d (%s)"
      % (col, len(mins), len(late), len(opn), len(xch), " ".join(sorted(xch)[:8])))
for k in sorted(mins, key=lambda k: mins[k]):
    tag = " REGION-OUT" if k.split(".")[0] in reg else ""
    st = "stage0" if ".many.stage[" not in k or ".many.stage[0]" in k else "inner"
    en = (" enmin=%s open=%s" % (emin.get(k, "NA"), ("%d(latest +%dps)" % (opnn.get(k, 1), opn[k])) if k in opn else 0)) if emin or opn else ""
    print("%s %s %s min=%d late=%s%s%s" % (col, st, k, mins[k], ("%d(latest +%dps)" % (latn.get(k, 1), late[k][0])) if k in late else 0, en, tag))
