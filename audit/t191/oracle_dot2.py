#!/usr/bin/env python3
"""T191 own oracle for dot2 (kernels/dot2/dot2.c: s = sum_{i < n, i < N} a[i] * b[i], int32, N = 32, n <= 0 -> 0;
dot2 only reads its arrays, so after every call both arrays are what the host filled).
usage: oracle_dot2.py VEC.hex RUN.log -> per call expected / got, BENCHMEM check (mem 0 = a, mem 1 = b, signature order),
       RAMB18 model events, agreement line."""
import re, sys
N = 32
vec, log = sys.argv[1:3]
words = []
for ln in open(vec):
    ln = ln.split("//")[0].strip()
    words += [int(w, 16) for w in ln.split()]
per = 1 + 2 * N
assert len(words) % per == 0, "vector file is not a whole number of calls"
calls = []
for c in range(len(words) // per):
    w = words[c * per:(c + 1) * per]
    s32 = lambda x: x - (1 << 32) if x & 0x80000000 else x
    n = s32(w[0]); a = [s32(x) for x in w[1:1 + N]]; b = [s32(x) for x in w[1 + N:1 + 2 * N]]
    s = 0
    for i in range(min(max(n, 0), N)):
        s = (s + a[i] * b[i]) & 0xffffffff
    calls.append((n, a, b, s, w[1:1 + N], w[1 + N:]))
got, mem, ram, hang = {}, {}, 0, 0
# own monitor lines (rammon.py, $display) can land inside the host's BENCHMEM $write sequence: drop them first
txt = re.sub(r"RAMMON(?:HDR)? ram=[^\n]*\n", "", open(log, errors="replace").read())
for ln in txt.splitlines(True):
    if ln.startswith("BENCHRES"):
        d = dict(re.findall(r"(\w+)=(\S+)", ln)); got[int(d["batch"])] = (d, ln.rstrip().endswith("DONE"))
    elif ln.startswith("BENCHMEM ") and "data=" in ln:
        d = dict(re.findall(r"(\w+)=(\S+)", ln)); ws = d["data"].split(",")
        if all(re.fullmatch(r"[0-9a-fA-FxXzZ]{8}", x) for x in ws):   # an unfinished line (run still going) is skipped
            mem[(int(d["batch"]), int(d["mem"]))] = [int(x, 16) if re.fullmatch(r"[0-9a-fA-F]{8}", x) else -1 for x in ws]
    elif ln.startswith("RAMB18 "):
        ram += 1
ok = 0
for j, (n, a, b, s, aw, bw) in enumerate(calls):
    if j not in got:
        print("call %d n=%d expect %08x: NO RESULT" % (j, n, s)); continue
    d, done = got[j]
    m0, m1 = mem.get((j, 0)), mem.get((j, 1))
    memok = (m0 == aw and m1 == bw)
    good = done and d["odata"] == "%08x" % s and d["completed"] == d["n"] and not (int(d["mism_st"], 16) & 1) \
        and not re.search(r"[xXzZ]", d["sig"]) and memok
    ok += good
    print("call %d n=%d expect %08x got %s completed %s/%s mism_st %s sig %s %s mem a %s b %s -> %s" % (
        j, n, s, d["odata"], d["completed"], d["n"], d["mism_st"], d["sig"], "DONE" if done else "HANG",
        "ok" if m0 == aw else ("MISSING" if m0 is None else "WRONG"), "ok" if m1 == bw else ("MISSING" if m1 is None else "WRONG"),
        "RIGHT" if good else "WRONG"))
print("RAMB18 model event lines (setup/hold violations, x clock): %d" % ram)
print("agreement %d/%d calls (result, both runs agree, no x, arrays read back = fill)%s" % (
    ok, len(calls), "" if ram == 0 else "; RAMB18 events present: research's gate fails the run"))
