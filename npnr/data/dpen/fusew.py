#!/usr/bin/env python3
"""dpsplit.py RULEDIR [MAXMARGIN]: for every rule-A row of corner_audit's report.txt (A and A'j) with margin <= MAXMARGIN,
the longest path in RULEDIR/soak.sdf (the corner SDF, one value per arc; max of rise / fall) from the row's launch pin to
the row's data endpoint cell, checked against the rule's own data number, and split into: the first wire (launch ->
the launch link's latch), the latch's own arc, the operator (LUT / CARRY4 / F7F8 arcs and the wires between them), and
the last wire (into the endpoint).  Paths may cross only the launch link's latch; other latches / C-elements end them."""
import re, sys, collections
rd = sys.argv[1]; MAXM = int(sys.argv[2]) if len(sys.argv) > 2 else 300
unesc = lambda s: re.sub(r"\\(.)", r"\1", s)
out = collections.defaultdict(list); ctype = {}; inst = None; typ = None
RX = re.compile(r"\((\d+):\d+:\d+\)\s*\((\d+):\d+:\d+\)")
for ln in open(rd + "/soak.sdf"):
    s = ln.strip()
    if s.startswith("(CELLTYPE"): typ = s.split('"')[1]
    elif s.startswith("(INSTANCE"): inst = unesc(s[len("(INSTANCE"):].strip().rstrip(")").strip()); ctype[inst] = typ
    elif s.startswith("(IOPATH"):
        f = s.split(); m = RX.search(s)
        if m: out[inst + "/" + f[1]].append((inst + "/" + f[2], max(int(m.group(1)), int(m.group(2))), "cell"))
    elif s.startswith("(INTERCONNECT"):
        f = s.split(); m = RX.search(s)
        if m: out[unesc(f[1])].append((unesc(f[2]), max(int(m.group(1)), int(m.group(2))), "wire"))
cell_of = lambda p: p.rsplit("/", 1)[0]
def kind(c):
    if ".ctl." in c: return "ctl"
    if ".lat." in c or ".udat." in c: return "lat"
    if ".chain." in c: return "chain"
    t = ctype.get(c, "")
    if "CARRY" in t: return "carry"
    if "MUX" in t: return "mux"
    if "FF" in t: return "ff"
    return "lut"
rows = []
for ln in open(rd + "/report.txt"):
    m = re.match(r"\s+A\s+([+-]\d+)\s+(\S+).*?from (\S+): req (\d+) \(1x\)\s+data (\d+) \(1x, (\S+?)\)", ln)
    if m and int(m.group(1)) <= MAXM:
        rows.append((int(m.group(1)), m.group(2), m.group(3), int(m.group(5)), m.group(6), None)); continue
    m = re.match(r"\s+A\s+([+-]\d+)\s+(\S+) .*?joined: .*? launch (\S+): data (\d+) \(\d+x: \S+ > \S+\) at (\S+)/(\w+)", ln)
    if m and int(m.group(1)) <= MAXM:
        P = m.group(2).rsplit(".", 1)[0] + "."
        fix = lambda x: x if x.startswith(P.split(".")[0] + ".") else P + x
        rows.append((int(m.group(1)), m.group(2), fix(m.group(3)) + "/O6", int(m.group(4)), fix(m.group(5)), fix(m.group(5)) + "/" + m.group(6)))
def longest(src, end_cell, launch_link, end_pin=None):
    best, pred = {src: 0}, {}
    order, state = [], {}
    def ok_enter(p):                     # may the path continue through p's cell?
        c = cell_of(p); k = kind(c)
        if c == end_cell: return False
        if k in ("ctl", "chain", "ff"): return False
        if k == "lat" and not c.startswith(launch_link): return False
        return True
    def first_ok(u, v):                  # the launch link's latch is entered only from the launch pin (one latch arc)
        c = cell_of(v)
        return not (kind(c) == "lat" and c.startswith(launch_link)) or u == src or cell_of(u) == c
    stack = [(src, iter(out.get(src, ())))]; state[src] = 1
    while stack:                         # DFS topological order, back edges dropped
        u, it = stack[-1]
        nxt = next(it, None)
        if nxt is None:
            state[u] = 2; order.append(u); stack.pop(); continue
        v = nxt[0]
        if state.get(v): continue
        if v != src and cell_of(v) != end_cell and not ok_enter(v): continue
        if not first_ok(u, v): continue
        state[v] = 1; stack.append((v, iter(out.get(v, ()) if cell_of(v) != end_cell else ())))
    order.reverse(); pos = {u: i for i, u in enumerate(order)}
    for u in order:
        if u not in best: continue
        for v, w, k in out.get(u, ()):
            if v in pos and pos[v] > pos[u] and first_ok(u, v) and (end_pin is None or cell_of(v) != end_cell or v == end_pin) \
                    and best[u] + w > best.get(v, -1):
                best[v] = best[u] + w; pred[v] = (u, w, k)
    ends = [p for p in best if cell_of(p) == end_cell and (end_pin is None or p == end_pin)]
    if not ends: return None
    e = max(ends, key=best.get); path = []
    while e in pred: u, w, k = pred[e]; path.append((u, e, w, k)); e = u
    return best[max(ends, key=best.get)], path[::-1]
# --- fusew: what fusing each row's last LUT into its endpoint latch LUT would save (an upper bound per row) ---
inn = collections.defaultdict(set)                       # cell -> its input pins that have a wire into them
for u, vs in out.items():
    for v, w, k in vs:
        if k == "wire": inn[cell_of(v)].add(v)
lines = collections.defaultdict(list); kinds = collections.Counter(); n = 0
for marg, op, launch, data, endc, endp in rows:
    link = launch.rsplit(".ctl.", 1)[0] + "."
    r = longest(launch, endc, link, endp)
    if not r: continue
    d, path = r; n += 1
    lw = path[-1][2] if path and path[-1][3] == "wire" else 0
    src = cell_of(path[-1][0]) if path else ""
    sk = kind(src); nin = len(inn.get(src, ()))
    larc = path[-2][2] if len(path) >= 2 and path[-2][3] == "cell" else 0
    fus = sk == "lut" and nin <= 4
    kinds[(sk, "fusable" if fus else ("lut>4in" if sk == "lut" else "-"))] += 1
    save = (lw + larc) if fus else 0
    lines[op].append((d, d - save, lw, sk, nin))
print("rows %d; last-hop source kinds: %s" % (n, dict(kinds)))
b = a = 0; lw_b = 0
for op, rs in lines.items():
    d0 = max(r[0] for r in rs); d1 = max(r[1] for r in rs); b += d0; a += d1
    top = max(rs); lw_b += top[2]
print("lines %d: sum of per-line max D %d -> %d ps (%.1f %%); last wire on each line's binding row: %.1f %% of its D" % (
    len(lines), b, a, 100.0 * (a - b) / max(1, b), 100.0 * lw_b / max(1, b)))
