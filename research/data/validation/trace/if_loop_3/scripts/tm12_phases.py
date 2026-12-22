#!/usr/bin/env python3
"""tm12_phases.py NAMES TRACE -- test_memory_12's per-run milestones from a trace_gls.sh run (gen_trace_mon.py's names /
trace): ps after the bench's S_ISSUE edge (bench_set_req rise) of the kernel's first acknowledge of its start, each
store's port request (umem_controller1_sK_req rise) and acknowledge (sK_ack rise), the loop's entry (n11_req rise),
the end (a_end_req, core_o_req rises) and the bench's capture edge (bench_o_ack rise; latency = capture - issue)."""
import sys, collections
namesf, tracef = sys.argv[1:3]
nm = {}
for l in open(namesf):
    if l.startswith("#"):
        continue
    w, b, pin, ns = l.rstrip("\n").split("\t")
    for n in ns.split():
        nm.setdefault(n, w)
ev = collections.defaultdict(list)
for l in open(tracef):
    t, w, v = l.split()
    ev[w].append((int(t), v))
R = lambda n: [t for t, v in ev[nm[n]] if v == "1"] if n in nm else []
iss = R("bridge_i.bench_set_req")
cols = [("start_ack", "bridge_i.a_start_ack")] + [("s%d_req" % k, "umem_controller1_s%d_req" % k) for k in range(4)] \
    + [("s%d_ack" % k, "umem_controller1_s%d_ack" % k) for k in range(4)] \
    + [("loop_in", "n11_req"), ("a_end", "bridge_i.a_end_req"), ("o_req", "core_o_req"), ("capture", "bridge_i.bench_o_ack")]
print("run " + " ".join("%10s" % c for c, _ in cols) + "   (ps after S_ISSUE; s3 twice = the two loop trips)")
for i, t0 in enumerate(iss):
    t1 = iss[i + 1] if i + 1 < len(iss) else t0 + 10**6
    row = []
    for c, n in cols:
        ts = [t - t0 for t in R(n) if t0 <= t < t1]
        row.append("%10s" % ("/".join(map(str, ts)) if ts else "-"))
    print("%3d " % i + " ".join(row))
