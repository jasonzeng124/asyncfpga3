#!/usr/bin/env python3
"""socheck.py -- research's store-only operand links (research/data/storeonly, bdc/emit.py `so_link`) against the
premises of Formal/Rewrite/StoreOnly.lean (shard A, 2026-12-22, FOR-RESEARCH A108).

    socheck.py --bdc RESEARCH_TREE [--env K=V ...] [--mutate order|feedback] AUTO.mlir [...]

For each fixture, bdc's own `emit.generate` runs (formal/tools-A/storetoken/ptcheck.py's run_bdc: cwd RESEARCH_TREE,
BDC_STORE_LOOPTOKEN=2, BDC_AUTO=1, BDC_HOST_MEM=1, plus --env). For every memory controller whose only kernel accessor
is one store, it checks and prints:

  wiring  (Verilog; StoreOnly `Link` / `Station.OK.join`): the station's a_ and d_ pins are each driven by a bd_pipe
          (N >= 1) whose output nets (req, ack, data) appear nowhere but in their declaration, that bd_pipe and the
          station: the link hands its tokens to the station and to nothing else. A pin driven straight by a producer
          (no link) is reported as `direct` (depth 0, also covered by the Lean).
  zout    (Verilog): the station's z_req / z_ack nets appear only at the station and one bd_pipe (the completion's FIFO
          link, BDC_STORE_LOOPTOKEN_FIFO), whose output is the store's `_stdone` channel.
  cycle   (bdc's graph; StoreOnly's liveness abstraction): the nodes reachable forward from the store's completion
          (`_stdone`) and the nodes from which the store's address or data operand is reachable (its producers,
          transitively). If the two sets meet, the completion feeds back into the store's own operands: the cycle is
          counted, and counted again with the ring's exit join `slt_exit_*` cut: if that leaves none, every such
          cycle passes the inner loop's exit join, i.e. the outer control (one token) waits for the ring's exit
          (the nest). Empty = the store's operand links are on no cycle through the completion (single loops).

`--require-link`: a pin driven straight by its producer FAILs (the patch puts a link on both).
A FAIL is also a cycle through the completion that does not pass a `slt_exit_*` join.
`--mutate order`: the station's address VALUE is taken from the link's INPUT (research's mut_order); wiring must FAIL.
`--mutate feedback`: the store's address producer gets the completion as one more operand; cycle must FAIL.
Trusted: bdc's data structures and Verilog text as emitted; the parse below is regex over bdc's own fixed format.
"""
import argparse
import os
import re
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "storetoken"))
from ptcheck import run_bdc  # noqa: E402


REQUIRE_LINK = False


def inst_blocks(vtext):
    """(module, params, instance, body) for every instance statement in the module body."""
    out = []
    for m in re.finditer(r"^\s{4}(\w+)\s*(#\((?:[^()]|\([^()]*\))*\))?\s*(\w+)\s*\((.*?)\);", vtext, re.S | re.M):
        out.append((m.group(1), m.group(2) or "", m.group(3), m.group(4)))
    return out


def port(body, p):
    m = re.search(r"\.%s\(([^()]*)\)" % re.escape(p), body)
    return m.group(1).strip() if m else None


def uses(vtext, net):
    return len(re.findall(r"(?<![\w$])%s(?![\w$])" % re.escape(net), vtext))


def wiring(vtext, st_inst):
    insts = inst_blocks(vtext)
    st = [b for b in insts if b[2] == st_inst]
    if len(st) != 1:
        return False, [f"station {st_inst}: {len(st)} instances"]
    body = st[0][3]
    ok, notes = True, []
    for pin in ("a", "d"):
        req, ack, dat = port(body, pin + "_req"), port(body, pin + "_ack"), port(body, pin + "_data")
        drv = [b for b in insts if b[2] != st_inst and port(b[3], "req_out") == req]
        if not drv:
            notes.append(f"{pin}: {req} direct (no link)" + (" BAD" if REQUIRE_LINK else ""))
            ok = ok and not REQUIRE_LINK
            continue
        if len(drv) != 1 or drv[0][0] not in ("bd_pipe", "bd_link"):
            ok = False
            notes.append(f"{pin}: {req} driven by {[(b[0], b[2]) for b in drv]}, not one bd_pipe / bd_link")
            continue
        mod, par, inst, pb = drv[0]
        n = re.search(r"\.N\((\d+)\)", par)
        nst = 1 if mod == "bd_link" else (int(n.group(1)) if n else 0)
        bad = []
        if nst < 1:
            bad.append(f"N={nst}")
        if port(pb, "ack_out") != ack or port(pb, "data_out") != dat:
            bad.append("ack/data not the pipe's")
        for net in (req, ack, dat):
            # declaration + pipe port + station port
            if uses(vtext, net) != 3:
                bad.append(f"{net} used {uses(vtext, net)}x (want 3: wire, pipe, station)")
        if bad:
            ok = False
        notes.append(f"{pin}: {inst} {mod} N={nst}" + (" BAD " + "; ".join(bad) if bad else " -> station only"))
    return ok, notes


def zout(vtext, st_inst):
    insts = inst_blocks(vtext)
    body = [b for b in insts if b[2] == st_inst][0][3]
    zr, za = port(body, "z_req"), port(body, "z_ack")
    rd = [b for b in insts if b[2] != st_inst and port(b[3], "req_in") == zr]
    ok = len(rd) == 1 and rd[0][0] == "bd_pipe" and port(rd[0][3], "ack_in") == za and uses(vtext, zr) == 3 \
        and uses(vtext, za) == 3
    out = port(rd[0][3], "req_out") if rd else None
    return ok and out is not None and "_stdone" in out, f"z -> {[(b[0], b[2]) for b in rd]} -> {out}"


def cycle(g, si, cut=None):
    nodes = g["nodes"]
    prod, cons = {}, {}
    for i, n in enumerate(nodes):
        for r in n["res"]:
            prod[r] = i
        for o in n["ops"]:
            cons.setdefault(o, []).append(i)
    st = nodes[si]
    done = [r for r in st["res"] if r.endswith("_stdone")][0]
    fwd, todo = set(), list(cons.get(done, []))
    while todo:
        i = todo.pop()
        if i in fwd or (cut and nodes[i]["name"].startswith(cut)):
            continue
        fwd.add(i)
        for r in nodes[i]["res"]:
            todo.extend(cons.get(r, []))
    back, todo = set(), [prod[o] for o in st["ops"][:2] if o in prod]
    while todo:
        i = todo.pop()
        if i in back or (cut and nodes[i]["name"].startswith(cut)):
            continue
        back.add(i)
        todo.extend(prod[o] for o in nodes[i]["ops"] if o in prod)
    meet = sorted(fwd & back)
    return [nodes[i]["name"] for i in meet]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--bdc", required=True)
    ap.add_argument("--env", action="append", default=[])
    ap.add_argument("--tmp", default="/tmp/socheck")
    ap.add_argument("--mutate", choices=["order", "feedback"])
    ap.add_argument("--require-link", action="store_true")
    ap.add_argument("fixtures", nargs="+")
    a = ap.parse_args()
    global REQUIRE_LINK
    REQUIRE_LINK = a.require_link
    env = {"BDC_STORE_LOOPTOKEN": "2", "BDC_AUTO": "1", "BDC_HOST_MEM": "1"}
    env.update(dict(kv.split("=", 1) for kv in a.env))
    bad = 0
    for fx in a.fixtures:
        tmp = os.path.join(a.tmp, re.sub(r"\W", "_", fx))
        os.makedirs(tmp, exist_ok=True)
        g, vtext, err = run_bdc(a.bdc, fx, env, tmp)
        if g is None:
            print(f"{fx}: bdc failed: {err.strip().splitlines()[-1] if err.strip() else '?'}")
            bad += 1
            continue
        nodes = g["nodes"]
        prod = {r: i for i, n in enumerate(nodes) for r in n["res"]}
        for mc in nodes:
            if mc["op"] != "mem_controller":
                continue
            acc = sorted({prod[v] for v in mc["ops"][2:-1] if v in prod and nodes[prod[v]]["op"] in ("load", "store")})
            if len(acc) != 1 or nodes[acc[0]]["op"] != "store":
                continue
            si = acc[0]
            sname = nodes[si]["name"]
            if a.mutate == "feedback":
                done = [r for r in nodes[si]["res"] if r.endswith("_stdone")][0]
                pa = prod.get(nodes[si]["ops"][0])
                if pa is not None:
                    nodes[pa]["ops"] = nodes[pa]["ops"] + [done]
            v = vtext
            if a.mutate == "order":
                insts = inst_blocks(v)
                b = [x for x in insts if x[2] == "u" + sname][0]
                req = port(b[3], "a_req")
                drv = [x for x in insts if port(x[3], "req_out") == req and x[2] != "u" + sname]
                if drv:
                    inq, ind = port(drv[0][3], "req_in"), port(drv[0][3], "data_in")
                    nb = b[3].replace(f".a_data({port(b[3], 'a_data')})", f".a_data({ind})")
                    v = v.replace(b[3], nb)
            okw, notes = wiring(v, "u" + sname)
            okz, zn = zout(v, "u" + sname)
            meet = cycle(g, si)
            cutmeet = cycle(g, si, cut="slt_exit") if meet else []
            okc = not cutmeet
            if not (okw and okz and okc):
                bad += 1
            print(f"{fx}: {mc['name']}: store {sname}: wiring {'OK' if okw else 'FAIL'} [{'; '.join(notes)}]; "
                  f"zout {'OK' if okz else 'FAIL'} [{zn}]; cycle through the completion: "
                  + ("none" if not meet else f"{len(meet)} nodes on it ({'slt_exit on it' if any(x.startswith('slt_exit') for x in meet) else 'NO slt_exit'}); "
                     f"without slt_exit: {len(cutmeet)} nodes" + ("" if okc else " FAIL")))
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
