"""dut.py BUILD PERIOD LOG MEMOUT -- the auditor's DUT model for stub_sweep38.sh (audit T272 A3; adapted T273 rr).
T273 change: the memory is modelled as a RAMB18: every dumped word past the array (index >= size) reads back what
dyn38_mem.fill loaded there (BUILD/mem/in_J_M_K.hex, 18 bits: exp38.py's canary since 26ab27ce75); 0 when no in_ file.
Truth = BUILD/truth/exp_J_M.hex (exp38.py's full output, kept even when BUILD/mem lacks a file) and BUILD/vec.exp.
BUILD/dut.json keys (all optional):
  edge_ps      runs below this period misbehave ("below": "hang" = call 0 HANGs, the host aborts; "wrong" = last array +1)
  wrong_array  {"name": M, "from": i, "delta": d, "calls_from": j, "calls_to": k}: the DUT's M differs from the C by d at
               elements >= i on calls j..k, at EVERY period (a wrong circuit)
  high_bits    {"name": M}: the DUT sets bit 16 of every element of M (an error only in bits 31:16), every period
  dead_high    true: every dumped slice K=1 (bits 31:16) reads 00000 (a dead read-back of the upper RAMB18)
  dead_all     true: every dumped word reads 00000
  fill_high    true: every dumped slice K=1 reads exactly what fill loaded (in-array AND past it): a read-back of the upper
               RAMB18 taken before the call ran / of a cell the circuit never writes (canary intact)
  stale_call   {"lag": L, "calls_from": c}: the dump of call j >= c returns the dump of call j-L (every array, every slice)
  cycles_off   d: every call's cycle count is the estimator's + d, every period
  result_xor   {"calls": [j...], "xor": v}: the result word of those calls XOR v (a wrong circuit)
  cycles_call  {"calls": [j...], "delta": d}: those calls' cycle counts + d
  xfield       {"call": j, "field": "result"|"cycles"|"status", "val": "..."}: that DYNRES field printed as val (GLS unknown)
  xmem         {"name": M, "call": j, "index": i, "slice": s}: that dumped word reads xxxxx
  log_append   "text": a line appended to the log (e.g. a $readmemh warning)
"""
import json, os, re, sys
b, p, log, md = sys.argv[1], int(sys.argv[2]), sys.argv[3], sys.argv[4]
cfg = json.load(open(os.path.join(b, "dut.json"))) if os.path.exists(os.path.join(b, "dut.json")) else {}
exp = open(os.path.join(b, "vec.exp")).read().split()
est = [int(m.group(1)) for m in re.finditer(r"^\s*call\s+.*?\s+cycles\s+(\d+)\s+result", open(os.path.join(b, "est.txt")).read(), re.M)]
geo = [t.split(":") for t in open(os.path.join(b, "memgeo")).read().strip().split(",") if t]
bad = p < cfg.get("edge_ps", 0)
L = []
ran = 0
dumps = {}   # (j, name, s) -> list of 1024 18-bit words (what the dump would read)
def loaded(j, name, s, size):
    f = os.path.join(b, "mem", "in_%d_%s_%d.hex" % (j, name, s))
    return [int(x, 16) & 0x3FFFF for x in open(f).read().split()][:1024] if os.path.exists(f) else [0] * 1024
for j, e in enumerate(exp):
    ran += 1
    if bad and cfg.get("below", "hang") == "hang":
        L.append("DYNRES call=%d fclk_ps=%d args=00000000 result=00000000 cycles=0 status=00000000 echo=ok HANG" % (j, p))
        break
    res = "00000000" if e == "-" else e
    rx = cfg.get("result_xor")
    if rx and j in rx["calls"] and e != "-":
        res = "%08x" % (int(res, 16) ^ rx["xor"])
    cyc = est[j] + cfg.get("cycles_off", 0)
    cc = cfg.get("cycles_call")
    if cc and j in cc["calls"]:
        cyc += cc["delta"]
    f = {"result": res, "cycles": str(cyc), "status": "00000000"}
    xf = cfg.get("xfield")
    if xf and xf["call"] == j:
        f[xf["field"]] = xf["val"]
    L.append("DYNRES call=%d fclk_ps=%d args=%08x result=%s cycles=%s status=%s echo=ok DONE" % (
        j, p, j, f["result"], f["cycles"], f["status"]))
    for k, (name, size, ew) in enumerate(geo):
        size, ew = int(size), int(ew); m = (1 << ew) - 1
        tf = os.path.join(b, "truth", "exp_%d_%s.hex" % (j, name))
        if os.path.exists(tf):
            w = [int(x, 16) & m for x in open(tf).read().split()]
        else:   # no final contents: the memory keeps what fill loaded
            lo = [loaded(j, name, s, size) for s in range((ew + 15) // 16)]
            w = [sum((lo[s][i] & 0xFFFF) << (16 * s) for s in range(len(lo))) & m for i in range(size)]
        wa = cfg.get("wrong_array")
        if wa and wa["name"] == name and wa.get("calls_from", 0) <= j <= wa.get("calls_to", 1 << 30):
            w = [(x + wa["delta"]) & m if i >= wa["from"] else x for i, x in enumerate(w)]
        if bad and cfg.get("below") == "wrong" and k == len(geo) - 1:
            w = [(x + 1) & m for x in w]
        hb = cfg.get("high_bits")
        if hb and hb["name"] == name:
            w = [(x | 0x10000) & m for x in w]
        for s in range((ew + 15) // 16):
            ld = loaded(j, name, s, size)
            mem = [(x >> (16 * s)) & 0xFFFF for x in w] + ld[size:]          # in-array: the circuit's words (parity 0)
            if cfg.get("dead_all") or (s == 1 and cfg.get("dead_high")):
                mem = [0] * 1024
            if s == 1 and cfg.get("fill_high"):
                mem = list(ld)
            dumps[(j, name, s)] = mem
for (j, name, s), mem in sorted(dumps.items()):
    sc = cfg.get("stale_call")
    if sc and j >= sc.get("calls_from", 0) and (j - sc["lag"], name, s) in dumps:
        mem = dumps[(j - sc["lag"], name, s)]
    txt = ["%05x" % x for x in mem]
    xm = cfg.get("xmem")
    if xm and xm["name"] == name and xm["call"] == j and xm.get("slice", 0) == s:
        txt[xm["index"]] = "xxxxx"
    open(os.path.join(md, "out_%d_%s_%d.hex" % (j, name, s)), "w").write("".join(t + "\n" for t in txt))
aborted = 1 if (bad and cfg.get("below", "hang") == "hang") else 0
L.append("DYNSUMMARY calls=%d hang=%d echo_bad=0 fclk_ps=%d t_end=1 aborted=%d ran=%d" % (len(exp), aborted, p, aborted, ran))
if cfg.get("log_append"):
    L.append(cfg["log_append"])
open(log, "w").write("\n".join(L) + "\n")
