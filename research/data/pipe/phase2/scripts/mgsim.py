#!/usr/bin/env python3
"""mgsim.py TOP.V [--x2] -- a gate-level timed model of a pipe-form soak top's control (helper pipe, diagnosis only).
Muller stages C_i = C(C_i-1, ~C_i+1) (bd_link.v), bd_fork = wire fork + C-tree on acks, region = C-tree join + matched delay
(fast fall) with input acks = z_ack, PIPE-order sources (req = ~ack, rise after SETUP), sink auto-ack after CAP.
Delays (ns, SLOW_MAX, calibrated by hand on the cmpchain pipe2 s1 GLS probe): stage hop TS, C-tree TJ, region D per name
(--d name=ns), region fall TF.  Prints the steady period and the critical chain (last-arriving input, back-traced)."""
import heapq, re, sys, collections
args = sys.argv[1:]
topv = open(args[0]).read()
TS, TJ, TF, SETUP, CAP = 1.3, 0.8, 1.5, 1.15, 0.5
D = {}
E = 0.85
SZ = {}
for m in re.finditer(r"`ifndef (BD_SZ_UUT_\w+)\n\s*`define \1 (\d+)", topv): SZ[m.group(1)[10:]] = int(m.group(2))
for a in args[1:]:
    if a.startswith('--sizes='):
        for l in open(a[8:]):
            if l.startswith('`define BD_SZ_UUT_'): SZ[l.split()[1][10:]] = int(l.split()[2])
    if a.startswith('--set='):
        for kv in a[6:].split(','):
            k, v = kv.split('='); SZ[k] = int(v)
    if a.startswith('--e='): E = float(a[4:])
for a in args[1:]:
    if a.startswith('--d'):
        for kv in a[4:].split(','):
            k, v = kv.split('='); D[k] = float(v)
    if a.startswith('--ts='): TS = float(a[5:])
kname = re.search(r"^module (bdc_\w+)_top ", topv, re.M).group(1)
body = topv[topv.index("module %s #" % kname):]
body = body[:body.index("endmodule")]
gates = {}   # node -> (kind, inputs, inverted-flags, rise, fall, label)
def g(n, kind, ins, inv, r, f, lab=''):
    gates[n] = (kind, ins, inv, r, f, lab)
al = dict(re.findall(r"assign (\w+) = (\w+);", body))
def res(n):
    while n in al: n = al[n]
    return n
srcs = []
for m in re.finditer(r"bd_fork #\(\.N\((\d+)\)\) (\w+) \(\s*\.rst\(rst\), \.req\((\w+)\), \.ack\((\w+)\),\s*\.req_out\(\{([^}]*)\}\), \.ack_in\(\{([^}]*)\}\)", body):
    req, ack = res(m.group(3)), m.group(4)
    outs = [x.strip() for x in m.group(5).split(',')]; acks = [x.strip() for x in m.group(6).split(',')]
    for o in outs: al[o] = req
    g(ack, 'C', acks, [0]*len(acks), TJ, TJ, m.group(2))
    srcs.append(req)
for m in re.finditer(r"(bd_pipe|bd_link) #\(([^;]*?)\) (\w+) \((.*?)\);", body, re.S):
    c = dict(re.findall(r"\.(\w+)\((\w+)\)", m.group(4)))
    n = re.search(r"\.N\((\d+)\)", m.group(2)); N = int(n.group(1)) if n else 1
    L = m.group(3); U = L.upper()
    dl, sd, dk = SZ.get(U, 0), SZ.get(U + '_SDELAY', 1), SZ.get(U + '_UACK', 0)
    st = ["%s.c%d" % (L, i) for i in range(1, N + 1)]
    for i in range(N):
        prev = c['req_in'] if i == 0 else st[i - 1] + '.r'
        nxt = c['ack_out'] if i == N - 1 else st[i + 1] + '.a'
        g(st[i], 'C', [prev, nxt], [0, 1], TS, TS, L)
        rd = dl if i == N - 1 else sd                       # req_out line: DELAY on the last stage, SDELAY inside
        g(st[i] + '.r', 'C', [st[i]], [0], rd * E + 0.05, rd * E + 0.05, L)
        g(st[i] + '.a', 'C', [st[i]], [0], 0.05, dk * E + 0.05, L)   # DACK: fall held back, rise fast
    al[c['ack_in']] = st[0] + '.a'; al[c['req_out']] = st[-1] + '.r'
for m in re.finditer(r"bdc_fused_(\w+) #\([^;]*?\) (\w+) \((.*?)\);", body, re.S):
    c = dict(re.findall(r"\.(\w+)\((\w+)\)", m.group(3)))
    ins = [v for k, v in c.items() if k.endswith('_req') and k != 'z_req']
    for k, v in c.items():
        if k.endswith('_ack') and k != 'z_ack': al[v] = c['z_ack']
    g(m.group(2) + '.j', 'C', ins, [0]*len(ins), TJ, TJ, m.group(2))
    g(c['z_req'], 'C', [m.group(2) + '.j'], [0], D.get(m.group(2), SZ.get(m.group(2).upper(), 12) * E), TF, m.group(2))
# sources and sink
for s in srcs:   # start -> p_end is a wire in a loop-free soak top: independent of the datapath, left out
    ack = {res('n_arg0_req'): 'n_arg0_ack', res('n_arg1_req'): 'n_arg1_ack'}.get(s, 'p_end_ack')
    g(s, 'SRC', [ack], [1], SETUP, 0.1, 'src')
g('out0_ack', 'C', ['out0_req'], [0], CAP, CAP, 'sink')
gates = {res(k): (kd, [res(i) for i in ins], inv, r, f, lab) for k, (kd, ins, inv, r, f, lab) in gates.items()}
fan = collections.defaultdict(list)
for k, (_, ins, _, _, _, _) in gates.items():
    for i in ins: fan[i].append(k)
val = collections.defaultdict(int); ev = []; lastid = {}
q = []; t = 0.0
def evalg(k):
    kd, ins, inv, r, f, _ = gates[k]
    v = [val[i] ^ x for i, x in zip(ins, inv)]
    if len(v) == 1: return v[0]
    if all(v): return 1
    if not any(v): return 0
    return val[k]
for k in gates:
    if evalg(k) != val[k]: heapq.heappush(q, (gates[k][3], k, 1, None))
outr = []
while q and len(outr) < 60 and t < 20000:
    t, k, nv, cause = heapq.heappop(q)
    if val[k] == nv or evalg(k) != nv: continue
    val[k] = nv; ev.append((t, k, nv, cause)); lastid[k] = len(ev) - 1
    if k == res('out0_req') and nv == 1: outr.append(len(ev) - 1)
    for o in fan[k]:
        w = evalg(o)
        if w != val[o]:
            heapq.heappush(q, (t + (gates[o][3] if w else gates[o][4]), o, w, len(ev) - 1))
T = [ev[i][0] for i in outr]
print("model period %.2f ns (out0 rises 20..%d)" % ((T[-1] - T[20]) / (len(T) - 21), len(T) - 1))
i = outr[-1]; t1 = ev[i][0]; seg = []
while i is not None and ev[i][0] > t1 - 2.05 * (T[-1] - T[-2]):
    tk, k, v, c = ev[i]
    seg.append("%8.2f %-20s %s %s" % (tk - t1, k, '+' if v else '-', gates[k][5]))
    i = c
print("critical chain back from the last out0 rise (time rel. ns, node, edge, owner):")
print("\n".join(seg))
