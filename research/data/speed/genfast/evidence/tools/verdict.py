import sys, re
exp = open(sys.argv[1]).read().split(); got = {}
memexp = {}
if sys.argv[4]:   # the C's final array contents per call (oracle_mem.sh ORACLE_MEMOUT)
    for l in open(sys.argv[4]):
        d = dict(re.findall(r"(\w+)=(\S+)", l)); memexp[(int(d["call"]), int(d["mem"]))] = d["data"]
memgot, membad = {}, set()
mon, onehot_fail = [], 0
ramev = 0
stop = None   # GATE_STOP_FIRST: the bench's "BENCHSTOP batch=J ...: WHY; ..." line (bench.c +STOPEXP)
for l in open(sys.argv[2]):
    if l.startswith("BENCHSTOP "):
        stop = (int(re.search(r"batch=(\d+)", l).group(1)), l.split(": ", 1)[-1].split("; batches")[0].strip())
    elif l.startswith("BENCHRES"):
        d = dict(re.findall(r"(\w+)=(\S+)", l)); got[int(d["batch"])] = d
    elif l.startswith("BENCHMEMCHK"):
        d = dict(re.findall(r"(\w+)=(\S+)", l))
        if re.search(r"[xXzZ]", d["bad"]) or int(d["bad"]): membad.add(int(d["batch"]))
    elif l.startswith("BENCHMEM ") and "FILL FAILED" in l:
        membad.add(int(re.search(r"batch=(\d+)", l).group(1)))
    elif l.startswith("BENCHMEM "):
        d = dict(re.findall(r"(\w+)=(\S+)", l)); memgot[(int(d["batch"]), int(d["mem"]))] = d["data"]
    elif l.startswith("MEMPORTMON"):   # cells/gls/ps/gen_memport_mon.py (PS_MON_GEN): the ports' one-hot check
        d = dict(re.findall(r"(\w+)=(\S+)", l)); mon.append(d)
        if re.search(r"[xXzZ]", d["overlaps"]) or int(d["overlaps"]): membad.add(int(d["batch"]))
    elif l.startswith("MEMPORT ONEHOT FAIL"):
        onehot_fail += 1
    elif l.startswith("RAMB18 "):      # the GLS RAM model (cells/gls/prims.v): a setup / hold violation, or a clock that
        ramev += 1                     # went x ("treated as a possible edge"); either poisons what that edge did
for (j, m), v in memexp.items():
    if memgot.get((j, m)) != v: membad.add(j)
for j in membad: got.pop(j, None)   # a batch whose arrays were not what the C had is not a pass
# mism_st bit 0 = the bench's FIXED-mode repeatability latch: the batch's runs did not all return the same value. odata is
# the LAST run's result only, so a wrong first run followed by a right one passed this gate until 2026-11-16 (farm
# steerneg: 5 such runs judged PASS). A batch counts only if every run agreed AND the last one equals the oracle.
# A field the run returned as x / z (a circuit's unknown answer, e.g. mism_st=X with odata xxxxXaXX: fold64 s1 with
# UXORI7 at 30, research/data/trace38/perline64) cannot be read as a number: its batch is not a pass, the field is
# printed as x below, and the rest of the line stays (until 2026-12-23 int('X', 16) raised ValueError here and the
# verdict line lost its n/N and cycles; test: research/tools/eventgraph/test_verdict_x.py).
xf = {j: [k for k in ("mism_st", "cycles") if re.search(r"[xXzZ]", got[j].get(k, ""))] for j in got}
xf = {j: v for j, v in xf.items() if v}
def num(j, k, base):
    return 0 if k in xf.get(j, ()) else int(got[j].get(k, "0"), base)
def iv(v):   # a monitor's count that went x (its batch is already in membad): summed as 0
    return 0 if re.search(r"[xXzZ]", v) else int(v)
mm = [j for j in got if num(j, "mism_st", 16) & 1]
# SIG folds EVERY run's result; an x / z in it means some run of the batch returned an unknown value, which the
# repeatability latch cannot see (its `!=` against an x reference is never true) and odata (the last run) hides
# (if_loop_1 seed 1, route sizes_7 + UMEM0_USETUP 3: run 0 of batch 0 read x through an x pulse on the RAM clock,
# run 1 was right, and this gate said PASS; research/data/suite/ifloop.md).  Such a batch is not a pass.
xr = [j for j in got if re.search(r"[xXzZ]", got[j].get("sig", ""))]
if onehot_fail: got.clear()   # two slots of one port at once: no batch of this run is a pass
# `void` (oracle_mem.sh, a kernel that returns nothing): no out0; the bench's ODATA is its constant 0 and the answer is
# the arrays, so such a call passes only if GATE_MEMEXP held this call's arrays and they matched (membad above).
def right(j, e):
    if e == "void":
        return got[j]["odata"] == "00000000" and any(c == j for c, _ in memexp)
    return got[j]["odata"] == e
# mism_st bit 2 = hold_fallback (cells/hw/gen_bench.py S_WAIT_RES): the bench's async edge latch saw the kernel's o_req
# rise, its 2-flop sample never saw the level, and it captured on the res_wait timeout -- a transient on the output
# request, i.e. a runt; the bench's own note says not to trust that batch. Since 2026-12-10 such a batch is not a pass:
# fold64 s2 under forced back-pressure (research/data/ceret/fold64_bp/README.md) put a 1671 ps runt on o_req on every
# release, against a 2069 ps C-element loop, and this gate said PASS 10/10 with 8 batches flagged here. Never seen
# set on a real draw (0 in 16 390 BENCHRES lines of suite_v26 + smax_ours).
hf = [j for j in got if num(j, "mism_st", 16) & 4]
ok = sum(1 for j, e in enumerate(exp) if j in got and right(j, e) and got[j]["completed"] == got[j]["n"]
         and j not in mm and j not in xr and j not in hf and j not in xf)
if ramev: ok = 0     # the RAM saw an edge it could not resolve: no batch of this run is a pass
cyc = sum(num(j, "cycles", 10) for j in got)
nvoid = sum(1 for e in exp if e == "void")
if nvoid:
    sys.argv[5] = (" | void: arrays only" if memexp else " | void kernel WITHOUT GATE_MEMEXP: nothing checked, no pass") \
        + sys.argv[5]
# an EXPFILE with no line (an oracle that failed, a truncated file) is a run with nothing to compare: never a pass
passed = bool(exp and ok == len(exp))
stopped = ""
if stop is not None:   # the bench stopped the run: this code must itself fail the batch it stopped at (or the whole run)
    sj = stop[0]
    sfail = bool(ramev or onehot_fail or (sj < len(exp) and not (sj in got and right(sj, exp[sj]) and
                 got[sj]["completed"] == got[sj]["n"] and sj not in mm and sj not in xr and sj not in hf and sj not in xf)))
    if not sfail or passed:
        print("GENSIM-FAILED stop rule: the bench stopped the run at batch %d (%s), which this verdict does not fail" % stop)
        sys.exit(3)
    stopped = " | stopped at batch %d, its first failing batch (GATE_STOP_FIRST): %s" % stop
if len(sys.argv) > 6:   # GATE_RUNTS (cells/gls/ps/gen_runt_mon.py): narrow pulses on the kernel's handshake outputs
    rsum, rnet, rcls = None, {}, {}
    for l in open(sys.argv[2]):
        if l.startswith("RUNTSUM ") and "minall=" in l:
            rsum = dict(re.findall(r"(\w+)=(\S+)", l))
        elif l.startswith("RUNTCLS "):   # (a line cut short by a killed run is skipped)
            d = dict(re.findall(r"(\w+)=(\S+)", l))
            if "minall" in d: rcls[d["cls"]] = d
        elif l.startswith("RUNTMON batch="):
            d = dict(re.findall(r"(\w+)=(\S+)", l))
            if "net" in d: rnet[int(d["k"])] = d   # cumulative: a net's last line wins
    fcls = [c for c in sys.argv[7].split(",") if c] if len(sys.argv) > 7 else []
    if rsum is None:
        sys.argv[5] += " | runts: NO MONITOR OUTPUT"
        if sys.argv[6] == "fail": passed = False
    else:
        hits = sorted(rnet.values(), key=lambda d: -(int(d["n3"]) + int(d["x"])))
        bad = [d for d in hits if (not fcls or d["cls"] in fcls) and int(d["n3"]) + int(d["x"]) > 0]
        top = ", ".join("%s %s.%s %s%s (%s ps)" % (d["cls"], d["inst"], d["role"], d["n3"],
                        ("+%sx" % d["x"]) if int(d["x"]) else "", d["min"]) for d in hits[:4])
        cl = " ".join("%s %s/%s" % (c, d["hit"], d["nets"]) for c, d in sorted(rcls.items()) if int(d["hit"]))
        sys.argv[5] += " | runts <%s/%s/%s ps %s/%s/%s x %s on %s of %s nets%s, narrowest %s ps, loops <= %s ps%s%s" % (
            rsum["t1"], rsum["t2"], rsum["t3"], rsum["n1"], rsum["n2"], rsum["n3"], rsum["x"], rsum["hit"], rsum["nets"],
            " (%s)" % cl if cl else "", rsum["minall"], rsum.get("tloopmax", "?"),
            (": " + top + (" ..." if len(hits) > 4 else "")) if hits else "",
            (" RUNTS FAIL (%d net(s)%s)" % (len(bad), " of " + "/".join(fcls) if fcls else "")) if sys.argv[6] == "fail" and bad else "")
        if sys.argv[6] == "fail" and bad: passed = False
        with open("runts.txt", "w") as f:
            f.write("# k cls inst role net n<%s n<%s n<%s hi lo x min_any_width_ps first_ps (cumulative, batch %s)\n"
                    % (rsum["t1"], rsum["t2"], rsum["t3"], rsum["batch"]))
            for d in hits:
                f.write(" ".join(d[c] for c in ("k", "cls", "inst", "role", "net", "n1", "n2", "n3", "hi", "lo", "x", "min",
                                                 "first")) + "\n")
            for c, d in sorted(rcls.items()):   # per class: the narrowest pulse of ANY width (handshakes included)
                f.write("# class %s nets %s hit %s pulses<%s %s narrowest_any %s\n" % (c, d["nets"], d["hit"], rsum["t3"],
                                                                                  d["n3"], d["minall"]))
print("%s %d/%d cycles %d %s%s%s" % ("PASS" if passed else "FAIL", ok, len(exp), cyc, sys.argv[3],
      (" | MISMATCH in batch(es) %s" % ",".join(map(str, sorted(mm)))) if mm else "",
      (" | MEMORY wrong in batch(es) %s" % ",".join(map(str, sorted(membad)))) if membad else "") + sys.argv[5]
      + ((" | X in a run's result (SIG) in batch(es) %s" % ",".join(map(str, sorted(xr)))) if xr else "")
      + ((" | x field(s): %s" % "; ".join("batch %d %s" % (j, " ".join("%s=x" % k for k in xf[j])) for j in sorted(xf)))
         if xf else "")
      + ((" | o_req transient (hold_fallback) in batch(es) %s" % ",".join(map(str, sorted(hf)))) if hf else "")
      + ((" | RAMB18 timing events %d" % ramev) if ramev else "")
      + ((" | memport one-hot: %d batch line(s), host reqs %d, kernel reqs %d, overlaps %d%s" % (
          len(mon), sum(iv(d["host_reqs"]) for d in mon), sum(iv(d["kernel_reqs"]) for d in mon),
          sum(iv(d["overlaps"]) for d in mon), " ONEHOT FAIL" if onehot_fail else "")) if mon or onehot_fail else "")
      + stopped)
