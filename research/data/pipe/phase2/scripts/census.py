#!/usr/bin/env python3
"""census.py REPO OUT.tsv -- pipelining census (PROGRAM 5 item 11; helper pipe, 2026-12-23).

For every kernel in the list below (the headline set, the 21 validation kernels and the suite's loop-free kernels), from
its OWN C source and its shipped form's handshake MLIR, nothing keyed on a kernel's name:
  class      from the C: straight (no loop), loop (one loop), seq (>= 2 loops, none nested), nested (depth >= 2);
             'cond' when a loop sits under an if.
  mem        memref arguments (R = only loads, RW = stores too).
  amerge     control_merges with >= 2 operands that are NOT loop headers (branch joins): with calls overlapped, an
             arbitrated join can let a later call's token overtake an earlier one (order hazard).
  hdr_amerge loop-header control_merges with >= 2 operands (arbitrated today): a second call's entry token can be granted
             while the first call iterates -> two calls in one ring (needs >= 5 stages per ring, and reorders results).
  sccs       nontrivial strongly connected components of the data graph (recurrences); per nest: how many, ops in each.
  ff_heavy   muli / div / rem / load / store ops inside loop blocks that are on NO recurrence (feed-forward work: what a
             second iteration in flight could overlap).
  rec_heavy  the same ops ON a recurrence (they bound the iteration time whatever the storage).
  ring_min / ring_max  storage stages on the lightest / heaviest simple cycle (bdc's own link placement, emit.Emitter with
             the default knobs, so a LOWER bound on what ships; the floor is 3 per cycle).
  io_stages  straight-line kernels: storage stages on the longest / shortest input-to-output path (same placement).
"""
import os, re, sys, heapq, collections

R = sys.argv[1]
OUT = sys.argv[2]
sys.path.insert(0, os.path.join(R, "bdc"))
sys.setrecursionlimit(100000)
from hs import parse  # noqa: E402
import slack  # noqa: E402
from map import Table  # noqa: E402
import ring_stages  # noqa: E402

HEAD = ("binary_search branchloop collatz collatz64 countloop digitdiv digitsum dot2 fill fir fold64 gather horner "
        "if_convert if_loop_1 if_loop_2 iir image_resize ipow iterative_division iterative_sqrt lfsrfind loop_path memsum "
        "mul_example nested_loop quadrec share_test_1 share_test_2 single_loop sqrtsub sumi3_mem twoloops varshift "
        "vector_rescale video_filter while_loop_3 xorshift").split()
VAL = ("test_constant_array test_memory_10 test_memory_12 test_memory_18 matrix matvec if_loop_3 complexdiv "
       "external_integration fibcall prime usqrt bit_count modul64 xbingcd crcu8 expint crc32buf edn_fir ns_search "
       "countnegative").split()
SUITE_SL = "straight cmpchain divmodu divmods test_loop_free test_int16 test_stdint test_bitint unused_arg simple_example_1 test_bool_array test_divui".split()

FORMDIR = {"x2": "frontend", "u4": "frontend_u4", "x4": "frontend_u4", "p8": "frontend_p8", "x8": "frontend_u8"}


def shipped_forms():
    f = {}
    for l in open(os.path.join(R, "research/data/kwin/routes_kw.tsv")):
        if l.startswith("#"):
            continue
        p = l.rstrip("\n").split("\t")
        f.setdefault(p[2], collections.Counter())[p[4]] += 1
    return {k: c.most_common(1)[0][0] for k, c in f.items()}


def fixture(k, form):
    for base in ("cloud/fixtures", "research/data/validation/fixtures"):
        p = os.path.join(R, base, FORMDIR.get(form, "frontend"), k, "comp", "handshake_transformed.mlir")
        if os.path.exists(p):
            return p
    p = os.path.join(R, "build/frontend", k, "comp", "handshake_transformed.mlir")
    return p if os.path.exists(p) else None


def csource(k):
    for root in (R, "/tmp/bot/repo"):   # dynamatic/ is vendored in the main tree only (read, never edited)
        for d in ("kernels/%s" % k, "research/data/suite/dynsrc/%s" % k, "dynamatic/integration-test/%s" % k,
                  "dynamatic/integration-test/memory/%s" % k):
            p = os.path.join(root, d, k + ".c")
            if os.path.exists(p):
                return p
    return None


def _unused(k):
    for d in ("kernels/%s" % k, "research/data/suite/dynsrc/%s" % k, "dynamatic/integration-test/%s" % k,
              "dynamatic/integration-test/memory/%s" % k):
        p = os.path.join(R, d, k + ".c")
        if os.path.exists(p):
            return p
    return None


# ---- C: the loop tree of one function --------------------------------------------------------------------------------
TOK = re.compile(r"[A-Za-z_]\w*|\d\w*|\"(?:\\.|[^\"])*\"|'(?:\\.|[^'])*'|\S")


def ctokens(src):
    src = re.sub(r"/\*.*?\*/", " ", src, flags=re.S)
    src = re.sub(r"//[^\n]*", " ", src)
    src = re.sub(r"^\s*#[^\n]*", " ", src, flags=re.M)
    t = TOK.findall(src)
    out, i = [], 0
    while i < len(t):          # _Pragma ( "..." ) is not a statement: drop it
        if t[i] == "_Pragma" and i + 1 < len(t) and t[i + 1] == "(":
            d, i = 0, i + 1
            while i < len(t):
                d += t[i] == "("
                d -= t[i] == ")"
                i += 1
                if d == 0:
                    break
            continue
        out.append(t[i])
        i += 1
    return out


def find_body(toks, fname):
    for i in range(len(toks) - 2):
        if toks[i] == fname and toks[i + 1] == "(":
            d, j = 0, i + 1
            while j < len(toks):
                d += toks[j] == "("
                d -= toks[j] == ")"
                j += 1
                if d == 0:
                    break
            if j < len(toks) and toks[j] == "{":
                return j
    return None


class CP:
    def __init__(self, toks, i):
        self.t, self.i = toks + ["}", ";"] * 4, i

    def paren(self):
        assert self.t[self.i] == "(", self.t[self.i:self.i + 5]
        d = 0
        while True:
            d += self.t[self.i] == "("
            d -= self.t[self.i] == ")"
            self.i += 1
            if d == 0:
                return

    def stmt(self, under_if=False):
        """returns a list of loop nodes (dicts: kind, children, under_if) found in this statement"""
        t = self.t
        w = t[self.i]
        while re.match(r"[A-Za-z_]\w*$", w) and t[self.i + 1] == ":" and w not in ("default",):   # a label
            self.i += 2
            w = t[self.i]
        if w in ("case", "default"):
            while self.i < len(t) and t[self.i] != ":":
                self.i += 1
            self.i += 1
            return []
        if w == "{":
            self.i += 1
            out = []
            while self.i < len(t) and t[self.i] != "}":
                i0 = self.i
                out += self.stmt(under_if)
                if self.i == i0:
                    raise ValueError("C parse made no progress at token %d (%r)" % (i0, t[i0]))
            self.i += 1
            return out
        if w in ("for", "while"):
            self.i += 1
            self.paren()
            ch = self.stmt(False)
            return [{"kind": w, "children": ch, "under_if": under_if}]
        if w == "do":
            self.i += 1
            ch = self.stmt(False)
            assert t[self.i] == "while"
            self.i += 1
            self.paren()
            if t[self.i] == ";":
                self.i += 1
            return [{"kind": "do", "children": ch, "under_if": under_if}]
        if w == "if":
            self.i += 1
            self.paren()
            out = self.stmt(True)
            if t[self.i] == "else":
                self.i += 1
                out += self.stmt(True)
            return out
        if w == "switch":
            self.i += 1
            self.paren()
            return self.stmt(True)
        # a plain statement: up to ';' at depth 0 (braces of initialisers counted)
        d = 0
        while True:
            x = t[self.i]
            self.i += 1
            if x in "({[":
                d += 1
            elif x in ")}]":
                d -= 1
            elif x == ";" and d == 0:
                return []
            if self.i >= len(t):
                return []


def loop_tree(path, fname):
    toks = ctokens(open(path).read())
    b = find_body(toks, fname)
    if b is None:
        return None
    return CP(toks, b).stmt()


def depth(nodes):
    return max([1 + depth(n["children"]) for n in nodes] or [0])


def count(nodes):
    return sum(1 + count(n["children"]) for n in nodes)


def any_under_if(nodes):
    return any(n["under_if"] or any_under_if(n["children"]) for n in nodes)


def classify(tree):
    if tree is None:
        return "?"
    if not tree:
        return "straight"
    d, n = depth(tree), count(tree)
    c = "nested" if d >= 2 else ("seq" if n >= 2 else "loop")
    return c + ("+cond" if any_under_if(tree) else "")


# ---- MLIR ------------------------------------------------------------------------------------------------------------
HEAVY = re.compile(r"^(muli|divsi|divui|remsi|remui|load|store|mc_load|mc_store|lsq_load|lsq_store)$")


def bb(node):
    v = node.attrs.get("handshake.bb") if node.attrs else None
    m = re.search(r"value=(\d+)|^(\d+)", str(v)) if v is not None else None
    return int(m.group(1) or m.group(2)) if m else None


def opname(node):
    return node.op.split(".")[-1]


def min_cycle(sub, w, nodes):
    """lightest simple cycle (stages) in an SCC: for each node the shortest weighted path back to itself"""
    best = None
    for s in nodes:
        dist = {s: 0}
        pq = [(0, s)]
        found = None
        while pq:
            d, u = heapq.heappop(pq)
            if d > dist.get(u, 1 << 30):
                continue
            if found is not None and d >= found:
                break
            for v in sub.get(u, ()):
                nd = d + w.get((u, v), 0)
                if v == s:
                    found = nd if found is None else min(found, nd)
                elif nd < dist.get(v, 1 << 30):
                    dist[v] = nd
                    heapq.heappush(pq, (nd, v))
        if found is not None and (best is None or found < best):
            best = found
    return best


def io_paths(func, adj, w):
    """storage stages on the longest and shortest path from any argument consumer to the end op (a DAG)"""
    n = len(func.nodes)
    indeg = collections.Counter()
    for u in range(n):
        for v in adj.get(u, ()):
            indeg[v] += 1
    order, q = [], [u for u in range(n) if indeg[u] == 0]
    while q:
        u = q.pop()
        order.append(u)
        for v in adj.get(u, ()):
            indeg[v] -= 1
            if indeg[v] == 0:
                q.append(v)
    if len(order) != n:
        return None
    srcs = set()
    for a in func.args:
        for (ci, _) in func.consumers.get(a.ssa_name if hasattr(a, "ssa_name") else a.name, []):
            srcs.add(ci)
    lo = {u: 0 for u in srcs}
    hi = {u: 0 for u in srcs}
    for u in order:
        if u not in hi:
            continue
        for v in adj.get(u, ()):
            x = w.get((u, v), 0)
            hi[v] = max(hi.get(v, -1), hi[u] + x)
            lo[v] = min(lo.get(v, 1 << 30), lo[u] + x)
    ends = [i for i, nd in enumerate(func.nodes) if opname(nd) == "end"]
    if not ends or ends[0] not in hi:
        return None
    return hi[ends[0]], lo[ends[0]]


def mlir_facts(path, table):
    func = parse.parse_module(open(path).read(), filename=path)[0]
    edges, adj = slack.build_node_graph(func)
    # A memory controller is one node serving every port: load -> mc -> load is a request and its response, not a
    # recurrence, and two loads on one mc are not one cycle.  Cut the mc out of the graph (a RAW recurrence through
    # memory is then not seen: stated in the README).
    mcs = {i for i, nd in enumerate(func.nodes) if "mem_controller" in nd.op or "lsq" == nd.op.split(".")[-1]}
    adj = {u: {v for v in vs if v not in mcs} for u, vs in adj.items() if u not in mcs}
    _, w = ring_stages.stage_weights(func, "bdc", table)
    nodes = func.nodes
    ids = list(range(len(nodes)))
    sccs = [s for s in slack.tarjan_scc(ids, adj) if slack._is_cycle(s, adj)]
    in_scc = {}
    for k, s in enumerate(sccs):
        for u in s:
            in_scc[u] = k
    loop_bbs = {bb(nodes[u]) for s in sccs for u in s} - {None}
    mem = [a for a in func.args if str(getattr(a, "raw", "")).startswith("memref")]
    ops = collections.Counter(opname(nd) for nd in nodes)
    stores = sum(v for k, v in ops.items() if "store" in k)
    loads = sum(v for k, v in ops.items() if "load" in k)
    # loop headers = blocks of a 2-operand control_merge that is in an SCC
    am_hdr = am_join = 0
    for u, nd in enumerate(nodes):
        if opname(nd) == "control_merge" and len(nd.operands) >= 2:
            if u in in_scc:
                am_hdr += 1
            else:
                am_join += 1
    m2_join = sum(1 for u, nd in enumerate(nodes) if opname(nd) == "merge" and len(nd.operands) >= 2 and u not in in_scc)
    ff_heavy = collections.Counter()
    rec_heavy = collections.Counter()
    plumbing = {"fork", "lazy_fork", "constant", "source", "extui", "extsi", "trunci", "br", "sink", "mux", "merge",
                "cond_br", "control_merge", "end", "buffer", "join"}
    rec_c = ff_c = 0
    for u, nd in enumerate(nodes):
        o = opname(nd)
        if o not in plumbing and "mem_controller" not in nd.op:
            if u in in_scc:
                rec_c += 1
            elif bb(nd) in loop_bbs:
                ff_c += 1
        if not HEAVY.match(o):
            continue
        if u in in_scc:
            rec_heavy[o] += 1
        elif bb(nd) in loop_bbs:
            ff_heavy[o] += 1
    rings = []
    for s in sccs:
        members = set(s)
        sub = {u: {v for v in adj[u] if v in members} for u in s}
        (hv, _), walked = ring_stages.heaviest_ring(sub, w, cap=300000)
        lo = min_cycle(sub, w, s)
        rings.append((len(s), lo, hv))
    io = io_paths(func, adj, w) if not sccs else None
    return dict(func=func.name, nmem=len(mem), mem=("RW" if stores else ("R" if (mem or loads) else "-")),
                loads=loads, stores=stores, amerge=am_join + m2_join, hdr_amerge=am_hdr, nscc=len(sccs),
                scc_sizes=",".join(str(r[0]) for r in sorted(rings, reverse=True)),
                ring_min=min([r[1] for r in rings if r[1] is not None] or [0]),
                ring_max=max([r[2] for r in rings] or [0]),
                ff_heavy=",".join("%s%d" % (k, v) for k, v in sorted(ff_heavy.items())) or "-",
                rec_heavy=",".join("%s%d" % (k, v) for k, v in sorted(rec_heavy.items())) or "-",
                io_stages=("%d/%d" % io) if io else "-", rec_compute=rec_c, ff_compute=ff_c,
                nops=len(nodes), muli=ops.get("muli", 0), div=sum(ops.get(x, 0) for x in ("divsi", "divui", "remsi", "remui")))


def main():
    forms = shipped_forms()
    table = Table()
    cols = ["set", "kernel", "form", "func", "class", "c_loops", "c_depth", "mem", "loads", "stores", "muli", "div",
            "nops", "amerge", "hdr_amerge", "nscc", "scc_sizes", "ring_min", "ring_max", "ff_heavy", "rec_heavy", "rec_compute", "ff_compute",
            "io_stages", "fixture"]
    rows = []
    for st, ks in (("h", HEAD), ("v", VAL), ("s", SUITE_SL)):
        for k in ks:
            form = forms.get(k, "x2")
            fx = fixture(k, form)
            if fx is None and form != "x2":
                fx = fixture(k, "x2")
                form = "x2*"
            r = {"set": st, "kernel": k, "form": form, "fixture": os.path.relpath(fx, R) if fx else "NONE"}
            facts = None
            if fx:
                try:
                    facts = mlir_facts(fx, table)
                except Exception as e:  # a refusal is a row (PROGRAM 4.2)
                    r["func"] = "ERR:%s" % type(e).__name__
            if facts:
                r.update(facts)
            src = csource(k)
            fname = r.get("func") if facts else k
            tree = None
            if src:
                for nm in (fname, k):
                    try:
                        tree = loop_tree(src, nm)
                    except Exception:
                        tree = None
                    if tree is not None:
                        break
            r["class"] = classify(tree) if src else "nosrc"
            r["c_loops"] = count(tree) if tree is not None else "?"
            r["c_depth"] = depth(tree) if tree is not None else "?"
            rows.append(r)
    with open(OUT, "w") as f:
        f.write("# census.py (helper pipe): " + __doc__.splitlines()[0] + "\n")
        f.write("\t".join(cols) + "\n")
        for r in rows:
            f.write("\t".join(str(r.get(c, "-")) for c in cols) + "\n")
    print("wrote", OUT, len(rows), "rows")


if __name__ == "__main__":
    main()
