#!/usr/bin/env python3
"""kinds.py RAWHOPS_TXT [T0 T1] -- rawhops.py's hop list (one call's critical chain, every hop exact under fid) summed
by hop KIND x edge (R = a rise on the chain, F = a fall: a return-to-zero phase), optionally only the hops ending in
[T0, T1] ps after the call's start.  Kinds, by the kernel instance a hop's cell belongs to:
  link       ulink_* (bare links, pipes, fork-out links *_folink) and the merges' out/res links (*_olink, *_rlink)
  merge/mux  umux*, ucontrol_merge*, umerge*
  steer      ucond_br*        fork  ufork*        join  ujoin* (bdc's operand joins)
  compute    every arithmetic / compare / shift / select / ext / trunc instance (uaddi*, ucmpi*, ushli*, ...)
  memory     uload*, ustore*, umem_controller*, *arb*, uhphase*, bd_mem / RAMB18 cells
  wrapper    bridge_i.* outside udut (the start / done joins of the kernel wrapper)
Also the part of each kind spent in matched-delay elements (role 'delay': *.udly/.rdly/.uack/.us chains, uor)."""
import sys, re, collections
f = sys.argv[1]; w0, w1 = (int(sys.argv[2]), int(sys.argv[3])) if len(sys.argv) > 3 else (-1, 10**15)
MEM = re.compile(r"^u(load|store|mem_controller|mc|hphase|mem)|arb|RAMB|ram")
CMP = re.compile(r"^u(addi|subi|muli|divui|divsi|remui|remsi|cmpi|shli|shrui|shrsi|andi|ori|xori|select|extui|extsi|trunci|constant|not)")
def kind(ln):
    if not ln.startswith("bridge_i.udut."):
        return "wrapper" if ln.startswith("bridge_i.") else "harness"
    inst = ln[len("bridge_i.udut."):].split(".")[0]
    if inst.startswith("ulink_") or re.search(r"_(olink|rlink|folink)$", inst): return "link"
    if inst.startswith(("umux", "ucontrol_merge", "umerge")): return "merge/mux"
    if inst.startswith("ucond_br"): return "steer"
    if inst.startswith("ufork"): return "fork"
    if inst.startswith("ujoin"): return "join"
    if MEM.search(inst): return "memory"
    if CMP.search(inst): return "compute"
    return "other:" + inst
tot = collections.Counter(); dl = collections.Counter(); n = 0; span = [None, None]; insts = collections.defaultdict(collections.Counter)
for l in open(f):
    if l.startswith("#"): continue
    p = l.split()
    if len(p) < 5: continue
    t, dt, e, rl, ln = int(p[0]), int(p[1]), p[2], p[3], p[4]
    if not (w0 <= t <= w1): continue
    k = kind(ln); tot[(k, e)] += dt; n += 1
    if rl == "delay": dl[(k, e)] += dt
    inst = ln[len("bridge_i.udut."):].split(".")[0] if ln.startswith("bridge_i.udut.") else ln.split(".")[1] if "." in ln else ln
    insts[k][(inst, e)] += dt
    span[0] = t - dt if span[0] is None else span[0]; span[1] = t
S = sum(tot.values())
print("# %s window [%s, %s] ps: %d hops, %.2f ns (first hop's start -> last hop's end: %.2f ns)" % (f, w0, w1, n, S / 1000, (span[1] - span[0]) / 1000 if n else 0))
print("%-12s %9s %9s %9s %6s   %s" % ("kind", "rise ns", "fall ns", "total", "%", "of which delay elements (rise / fall ns)"))
for k in sorted({k for k, _ in tot}, key=lambda k: -(tot[(k, 'R')] + tot[(k, 'F')])):
    r, fa = tot[(k, "R")], tot[(k, "F")]
    print("%-12s %9.2f %9.2f %9.2f %5.1f%%   %.2f / %.2f" % (k, r / 1000, fa / 1000, (r + fa) / 1000, 100.0 * (r + fa) / S, dl[(k, "R")] / 1000, dl[(k, "F")] / 1000))
print("# instances per kind (ns, R/F):")
for k in insts:
    print("  %-10s " % k + ", ".join("%s %s %.2f" % (i, e, v / 1000) for (i, e), v in sorted(insts[k].items(), key=lambda kv: -kv[1])))
