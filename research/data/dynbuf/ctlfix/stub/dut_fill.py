"""dut_fill.py (ctlfix: audit T272 A3 dut.py + the fill past the array) BUILD PERIOD LOG MEMOUT -- the auditor's DUT model for stub_sweep38.sh.
Truth = BUILD/truth/exp_J_M.hex (exp38.py's full output, kept even when BUILD/mem lacks a file) and BUILD/vec.exp.
BUILD/dut.json keys (all optional):
  edge_ps      runs below this period misbehave ("below": "hang" = call 0 HANGs, the host aborts; "wrong" = outC/first array +1)
  wrong_array  {"name": M, "from": i, "delta": d, "calls_from": j}: the DUT's M differs from the C by d at elements >= i
               on calls >= j, at EVERY period (a wrong circuit)
  high_bits    {"name": M}: the DUT sets bit 16 of every element of M (an error only in bits 31:16), every period
  dead_high    true: every dumped slice K=1 (bits 31:16) reads 0000 (a dead read-back of the upper RAMB18)
  dead_all     true: every dumped word reads 0000
  cycles_off   d: every call's cycle count is the estimator's + d, every period
  stale_dump   true (ctlfix): call j's dump (j >= 1) is call j-1's RAM image (a dump that missed a call)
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
for j, e in enumerate(exp):
    ran += 1
    if bad and cfg.get("below", "hang") == "hang":
        L.append("DYNRES call=%d fclk_ps=%d args=00000000 result=00000000 cycles=0 status=00000000 echo=ok HANG" % (j, p))
        break
    res = "00000000" if e == "-" else e
    L.append("DYNRES call=%d fclk_ps=%d args=%08x result=%s cycles=%d status=00000000 echo=ok DONE" % (
        j, p, j, res, est[j] + cfg.get("cycles_off", 0)))
    for k, (name, size, ew) in enumerate(geo):
        size, ew = int(size), int(ew); m = (1 << ew) - 1
        tf = os.path.join(b, "truth", "exp_%d_%s.hex" % (j - 1 if cfg.get("stale_dump") and j > 0 else j, name))
        w = [int(x, 16) & m for x in open(tf).read().split()] if os.path.exists(tf) else [0] * size
        wa = cfg.get("wrong_array")
        if wa and wa["name"] == name and j >= wa.get("calls_from", 0):
            w = [(x + wa["delta"]) & m if i >= wa["from"] else x for i, x in enumerate(w)]
        if bad and cfg.get("below") == "wrong" and k == len(geo) - 1:
            w = [(x + 1) & m for x in w]
        hb = cfg.get("high_bits")
        if hb and hb["name"] == name:
            w = [(x | 0x10000) & m for x in w]
        for s in range((ew + 15) // 16):
            dead = cfg.get("dead_all") or (s == 1 and cfg.get("dead_high"))
            # ctlfix: the RAM past the array keeps what dyn38_mem.fill(j) loaded (BUILD/mem/in_J_M_S.hex, 18 bits), as
            # the real bench's RAMB18 cells do (the kernel never addresses it); audit's dut.py wrote 0000 there
            jf = j - 1 if cfg.get("stale_dump") and j > 0 else j   # stale_dump: call j's dump is call j-1's RAM image
            fi = os.path.join(b, "mem", "in_%d_%s_%d.hex" % (jf, name, s))
            ld = [int(y, 16) & 0x3FFFF for y in open(fi).read().split()] if os.path.exists(fi) else [0] * 1024
            open(os.path.join(md, "out_%d_%s_%d.hex" % (j, name, s)), "w").write(
                "".join("%05x\n" % (0 if dead else (x >> (16 * s)) & 0xFFFF) for x in w)
                + "".join("%05x\n" % (0 if dead else ld[i]) for i in range(size, 1024)))
aborted = 1 if (bad and cfg.get("below", "hang") == "hang") else 0
L.append("DYNSUMMARY calls=%d hang=%d echo_bad=0 fclk_ps=%d t_end=1 aborted=%d ran=%d" % (len(exp), aborted, p, aborted, ran))
open(log, "w").write("\n".join(L) + "\n")
