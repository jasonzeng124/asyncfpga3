#!/usr/bin/env python3
"""treechain.py -- formal A104 (on call 2026-12-22, research's valslow M3): what bdc's arbiter tree builds, read from
bdc's own emitted Verilog, against the premises of Formal/Rewrite/MemOrderChain.lean.
    treechain.py --bdc RESEARCH_TREE [--env K=V ...] FIXTURE.mlir [...]
For each fixture, bdc's `emit.generate` runs in a subprocess (cwd RESEARCH_TREE, the flow's knobs below unless
overridden). For every mem_controller with more than two accessors (bdc/emit.py `elif tree:`) it prints the
accessors in the controller's operand order (bdc's `ordered`: program order within a block), each one's block, kind
and whether Dynamatic marked it `mem_interface<MC>` with no `handshake.deps` (bdc's _mc_marked), and, from the
Verilog, which station's completion drives each station's program-order token `c` (through bd_fork / bd_link /
bd_pipe). Per block chain it then says:
  chain=consecutive   every station but the block's first takes its token from its predecessor's completion, and
                      nothing else feeds a token (MemOrderChain's `chain` premise, per block);
  shape               L / S in program order;
  storeLast           exactly one store, the block's last accessor (MemOrderChain.StoreLast);
  marks               every accessor of the CONTROLLER MC with no deps (needed for NoRAWLast, Dynamatic's part);
  oneblock            every accessor of the controller in this block (accessors of other blocks are not chained to
                      it; MemOrderChain says nothing about them);
  ADMIT               all of the above: the shape on which research's M3 change rests on MemOrderChain's theorems
                      (loads_sequential_storeLast / final_sequential_storeLast), given Dynamatic's no-RAW.
M2 (research's valslow M2; printed for any controller whose stores sit in more than one block, one of them a
single-block loop B with control_merge H): for each other store block P, whether the block CFG reaches P from B
(it must not: P runs once per call, before the loop), and for each accessor in B whether its station waits for one
of H's outputs (so its first access comes after H took the entry token, which the per-block join at P's terminator
puts after P's stores).
--mutate chain (the checker's negative control) cuts every store station's token in the Verilog: each such block must
then say BROKEN.
Untrusted: Python over bdc's output; the Lean is MemOrderChain.lean.
"""
import argparse, json, os, re, subprocess, sys

DUMP = r'''
import json, sys
sys.argv = ["emit"]
from bdc import emit
text, func, delays = emit.generate(PATH)
nodes = [{"op": n.op, "name": str(n.attrs.get("handshake.name")), "bb": str(n.attrs.get("handshake.bb")),
          "ops": list(n.operands), "res": list(n.results),
          "mc": str(getattr(n.attrs.get("handshake.mem_interface"), "raw", n.attrs.get("handshake.mem_interface"))),
          "deps": any(k.split(".")[-1] == "deps" for k in n.attrs)} for n in func.nodes]
json.dump({"nodes": nodes}, open(OUTJ, "w"))
open(OUTV, "w").write(text)
'''
FLOW = {"BDC_AUTO": "1", "BDC_HOST_MEM": "1", "BDC_STORE_LOOPTOKEN": "2", "BDC_MEM_TOKLINK": "1",
        "BDC_STORE_LOOPTOKEN_FIFO": "3", "BDC_MEM_2PORT": "1", "BDC_STORE_OPLINK": "2", "BDC_MEM_TOKLINK_DEPTH": "2",
        "BDC_STORE_LOOPTOKEN_MC": "1", "BDC_MEM_FASTFALL": "2", "BDC_SHIFT_MASK": "1"}


def run_bdc(bdc, fixture, env, tmp):
    outj, outv = os.path.join(tmp, "g.json"), os.path.join(tmp, "g.v")
    code = DUMP.replace("PATH", repr(os.path.abspath(fixture))).replace("OUTJ", repr(outj)).replace("OUTV", repr(outv))
    e = dict(os.environ); e.update(env); e["PYTHONPATH"] = bdc
    p = subprocess.run([sys.executable, "-c", code], cwd=bdc, env=e, capture_output=True, text=True, timeout=1200)
    if p.returncode != 0:
        return None, None, p.stderr
    return json.load(open(outj)), open(outv).read(), p.stderr


def bbv(s):
    m = re.search(r"(\d+)", s or "")
    return int(m.group(1)) if m else -1


def inst_body(v, inst):
    m = re.search(r"\b(bdc_\w+)\s+" + re.escape(inst) + r"\s*\((.*?)\);", v, re.S)
    return (m.group(1), m.group(2)) if m else (None, None)


def source_of(v, net, zmap, depth=0):
    """Follow a token net back through bd_link / bd_pipe (req_out -> req_in) and bd_fork (req_out list -> req) to a
    station's z_req. Returns (station, [via ...]) or (None, [via ...])."""
    if net in zmap:
        return zmap[net], []
    if depth > 8:
        return None, ["?"]
    for m in re.finditer(r"\b(bd_link|bd_pipe)\s*(?:#\([^;]*?\))?\s*(\w+)\s*\(([^;]*?)\);", v, re.S):
        body = m.group(3)
        if re.search(r"\.req_out\(" + re.escape(net) + r"\)", body):
            ri = re.search(r"\.req_in\((\w+)\)", body)
            s, via = source_of(v, ri.group(1), zmap, depth + 1) if ri else (None, [])
            return s, via + [m.group(2)]
    for m in re.finditer(r"\bbd_fork\s*#\([^;]*?\)\s*(\w+)\s*\(([^;]*?)\);", v, re.S):
        body = m.group(2)
        ro = re.search(r"\.req_out\(\{([^}]*)\}", body)
        if ro and net in [x.strip() for x in ro.group(1).split(",")]:
            rq = re.search(r"\.req\((\w+)\)", body)
            s, via = source_of(v, rq.group(1), zmap, depth + 1) if rq else (None, [])
            return s, via + [m.group(1)]
    return None, ["?" + net]


def check(g, v):
    nodes = g["nodes"]
    prod = {r: n for n in nodes for r in n["res"]}
    out = []
    for mc in nodes:
        if mc["op"] != "mem_controller":
            continue
        ordered = []
        for o in mc["ops"]:
            p = prod.get(o)
            if p is not None and p["op"] in ("load", "store") and p not in ordered:
                ordered.append(p)
        if len(ordered) <= 2:
            continue
        pm = re.search(r"\b(bdc_memport_\w+)\s*(?:#\([^;]*?\))?\s*u" + re.escape(mc["name"]) + r"_uport\b", v, re.S)
        if pm and "bank" in pm.group(1):
            out.append(f"  {mc['name']}: {len(ordered)} accessors, BANKED two-port ({pm.group(1)}: BDC_MEM_BANK, two "
                       f"load-first pairs on separate banks; not a tree, MemOrder2 per bank)")
            continue
        zmap = {}
        info = []
        for a in ordered:
            mod, body = inst_body(v, "u" + a["name"])
            z = re.search(r"\.z_req\((\w+)\)", body or "")
            c = re.search(r"\.c_req\((\w+)\)", body or "")
            if z:
                zmap[z.group(1)] = a["name"]
            info.append((a, mod, c.group(1) if c else None))
        marks = all(a["mc"] == "#handshake.mem_interface<MC>" and not a["deps"] for a in ordered)
        blocks = {}
        for a, mod, c in info:
            blocks.setdefault(bbv(a["bb"]), []).append((a, mod, c))
        mcname = mc["name"]
        out.append(f"  {mcname}: {len(ordered)} accessors ({pm.group(1) if pm else 'port ?'}), blocks {sorted(blocks)}, marks "
                   f"{'MC/no-deps (all)' if marks else 'NOT all MC/no-deps'}")
        for b, accs in sorted(blocks.items()):
            names = [a["name"] for a, _, _ in accs]
            shape = " ".join("S" if a["op"] == "store" else "L" for a, _, _ in accs)
            edges, ok = [], True
            for k, (a, mod, c) in enumerate(accs):
                if c is None:
                    ok = ok and k == 0
                    edges.append(f"{a['name']}: no token" + ("" if k == 0 else " (NOT CHAINED)"))
                    continue
                src, via = source_of(v, c, zmap)
                good = k > 0 and src == accs[k - 1][0]["name"]
                ok = ok and good
                edges.append(f"{a['name']}.c <- {' <- '.join(reversed(via))}{' <- ' if via else ''}{src}.z"
                             + ("" if good else " (NOT its predecessor)"))
            nst = sum(a["op"] == "store" for a, _, _ in accs)
            storelast = nst == 1 and accs[-1][0]["op"] == "store"
            loadafter = any(accs[j][0]["op"] == "store" and any(x[0]["op"] == "load" for x in accs[j + 1:])
                            for j in range(len(accs)))
            oneblock = len(blocks) == 1
            admit = ok and storelast and marks and oneblock
            why = [w for w, c in (("chain", ok), ("storeLast", storelast), ("marks", marks), ("oneblock", oneblock))
                   if not c]
            out.append(f"    bb{b}: {shape:<10} chain={'consecutive' if ok else 'BROKEN'} storeLast={storelast} "
                       f"loadAfterStore={loadafter} -> {'ADMIT' if admit else 'not admitted (' + ', '.join(why) + ')'}")
            out.append("      " + "; ".join(edges))
    return out


def m2check(g, cstsource=False):
    """research's M2: a controller whose stores sit in more than one block, one of them a single-block loop B (a
    control_merge H with two operands, one of them from a control cond_br in B). For every other store block P:
    whether the block CFG can reach P from B (it must not: P runs before the loop, once per call), and for every
    accessor of the controller in B whether its station must wait for H (some operand's first token needs one of H's
    outputs: through forks, constants, joins, arithmetic, a mux's select, a station's result; not through a source, a
    function argument, or a merge unless every input waits)."""
    nodes = g["nodes"]
    prod = {r: n for n in nodes for r in n["res"]}
    cons = {}
    for n in nodes:
        for o in n["ops"]:
            cons.setdefault(o, []).append(n)
    ctrl = lambda n: n["op"] in ("br", "cond_br")
    # block CFG from control-carrying branches: a terminator's result read by a control_merge of another block
    succ = {}
    for n in nodes:
        if ctrl(n) and n["op"] in ("br", "cond_br"):
            for r in n["res"]:
                for c in cons.get(r, []):
                    if c["op"] == "control_merge":
                        succ.setdefault(bbv(n["bb"]), set()).add(bbv(c["bb"]))
    def reach(a):
        seen, st = set(), [a]
        while st:
            x = st.pop()
            for y in succ.get(x, ()):
                if y not in seen:
                    seen.add(y); st.append(y)
        return seen
    out = []
    for mc in nodes:
        if mc["op"] != "mem_controller":
            continue
        accs = []
        for o in mc["ops"]:
            p = prod.get(o)
            if p is not None and p["op"] in ("load", "store") and p not in accs:
                accs.append(p)
        sbb = sorted({bbv(a["bb"]) for a in accs if a["op"] == "store"})
        if len(sbb) < 2:
            continue
        for B in sbb:
            hs = [n for n in nodes if n["op"] == "control_merge" and bbv(n["bb"]) == B and len(n["ops"]) == 2]
            loopH = [h for h in hs if any(prod.get(o) is not None and prod[o]["op"] == "cond_br"
                                          and bbv(prod[o]["bb"]) == B for o in h["ops"])]
            if len(loopH) != 1:
                continue
            H = loopH[0]
            memo = {}
            def dep(v, depth=0):
                if v in memo:
                    return memo[v]
                memo[v] = False                      # a cycle does not establish waiting
                p = prod.get(v)
                if p is None or depth > 400:
                    r = False
                elif p is H:
                    r = True
                elif p["op"] == "source" or (cstsource and p["op"] == "constant"):
                    r = False
                elif p["op"] in ("merge", "control_merge"):
                    r = all(dep(o, depth + 1) for o in p["ops"])
                elif p["op"] == "mux":
                    r = dep(p["ops"][0], depth + 1) or all(dep(o, depth + 1) for o in p["ops"][1:])
                else:
                    r = any(dep(o, depth + 1) for o in p["ops"])
                memo[v] = r
                return r
            bacc = [a for a in accs if bbv(a["bb"]) == B]
            waits = {a["name"]: any(dep(o) for o in a["ops"]) for a in bacc}
            others = [P for P in sbb if P != B]
            rb = reach(B)
            out.append(f"  M2 {mc['name']}: loop block bb{B} (H={H['name']}); other store blocks "
                       + ", ".join(f"bb{P} {'REACHABLE from the loop' if P in rb else 'not reachable from the loop'}"
                                   for P in others)
                       + "; loop accessors wait for H: " + ", ".join(f"{k}={'yes' if w else 'NO'}" for k, w in waits.items()))
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--bdc", required=True)
    ap.add_argument("--env", action="append", default=[])
    ap.add_argument("--tmp", default="/tmp/treechain")
    ap.add_argument("--mutate", choices=["chain", "cstsource"], help="negative control: every bdc_store_seq station's token cut "
                    "from its source (Verilog): each tree block with a store after the first accessor must say BROKEN; cstsource: "
                    "the M2 walk treats every constant as source-triggered: an access whose operands are constants "
                    "must then say NO")
    ap.add_argument("fixtures", nargs="+")
    a = ap.parse_args()
    env = dict(FLOW)
    for kv in a.env:
        k, val = kv.split("=", 1); env[k] = val
    os.makedirs(a.tmp, exist_ok=True)
    ntree = 0
    for f in a.fixtures:
        k = f.split("/frontend/")[-1].split("/")[0] if "/frontend/" in f else f
        g, v, err = run_bdc(a.bdc, f, env, a.tmp)
        if g is None:
            last = [l for l in err.splitlines() if l.strip()][-1:] or [""]
            print(f"{k}: EMIT-FAILED {last[0][:160]}")
            continue
        if a.mutate == "chain":
            v = re.sub(r"(bdc_store_seq_\w+\s+\w+\s*\([^;]*?\.c_req\()(\w+)", r"\1n_cut_req", v, flags=re.S)
        lines = check(g, v) + (m2check(g, a.mutate == "cstsource") if a.mutate != "chain" else [])
        if lines:
            ntree += 1
            print(f"{k}:")
            print("\n".join(lines))
    print(f"# {ntree} fixture(s) with an arbiter-tree controller, of {len(a.fixtures)}")


if __name__ == "__main__":
    main()
