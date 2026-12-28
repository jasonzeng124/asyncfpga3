#!/usr/bin/env python3
"""ptcheck.py -- does bdc's BDC_STORE_LOOPTOKEN build the pattern that Formal/Rewrite/StoreToken.lean proves things
about? (shard A, 2026-11-29; FOR-RESEARCH A70)

    ptcheck.py --bdc RESEARCH_TREE [--level 1|2] [--env K=V ...] FIXTURE.mlir [...]

For each fixture, bdc's own `emit.generate` runs in a subprocess (cwd RESEARCH_TREE, env BDC_STORE_LOOPTOKEN=level,
BDC_AUTO=1, BDC_HOST_MEM=1 unless overridden). The check then reads the graph bdc ends with (func.nodes after every
rewrite it does) and the Verilog. For every memory controller with a store it prints one line:

  PATTERN <shape> ...   the Lean premises hold on bdc's graph (named below), so the named theorem applies;
  KEPT ...              the controller keeps the per-block join (the knob did not rewrite it);
  FAIL <reason>         the knob rewrote it, and the graph is not the pattern.

Exit status 1 on any FAIL.

What is checked, against the Lean structures (Formal/Rewrite/StoreToken.lean, Formal/Rewrite/MemOrder.lean):
  Ring.OK    joinS   one join J reads every store's completion (`<store>_stdone`), each exactly once, plus one more
                     operand (c); no other node reads a completion.
             steer   J's only reader is a cond_br (the ring steer), with J as its data.
             tapS    the steer's condition is output 1 of a 2-way fork whose input is the loop terminator T's original
                     condition; the fork's other output is T's condition.
             xb      the steer's exit result sits at the same position as T's exit result x (same polarity).
  ExitM.OK   mux / zx / tapI
                     the ring's exit is read by a mux whose select is a 2-way fork of M's index (M: the
                     control_merge that reads x); the ring's exit is at x's position among M's operands. Its result
                     c_fin goes into a 2-input join with ctrlEnd, and that join is the controller's ctrlEnd operand.
  ExitD.OK   endJ    the ring's exit goes straight into that 2-input join (x is M's only operand, or ctrlEnd itself).
  memJ               (Verilog) the controller's `u<mc>_uend` bd_join reads that join's request.
  out_after_stores   (Verilog) when the function has a data result, the end's bd_join reads the controller's memEnd.
  (=2 nests) exitjoin  the ring's exit and x go into one 2-input join, which has taken x's place at x's reader
                     (exitjoin_after_stores; orig_exit_after: the per-block join gave x the same guarantee).
  MemOrder.Acc.Kept chain   (=2 in-place controllers, Verilog) one load and one store on the controller, and the store
                     station's program-order token (bdc_store_seq_*'s c) is the load station's completion, through
                     its fork and, with BDC_MEM_TOKLINK, one bd_link, or with BDC_MEM_TOKLINK_DEPTH=D > 1 one D-stage
                     bd_pipe (`--mutate chain` cuts it: must FAIL). With BDC_MEM_2PORT=1 (the controller's port is
                     bdc_memport_2p_*) the line names MemOrder2.lean, the two-port statement, instead of MemOrder.lean.
Not checked, because no theorem uses it: the ring's mux, the entry fork, the tap on the loop merge's index.
Trusted: the node semantics in the Lean header (bdc's fork / join / cond_br / mux / control_merge cells at the
token level). This script reads bdc's data structures; it does not re-derive them.
"""
import argparse
import json
import os
import re
import subprocess
import sys

DUMP = r'''
import json, sys
sys.argv = ["emit"]
from bdc import emit
text, func, delays = emit.generate(PATH)
nodes = []
for n in func.nodes:
    nodes.append({"op": n.op, "name": str(n.attrs.get("handshake.name")), "bb": str(n.attrs.get("handshake.bb")),
                  "ops": list(n.operands), "res": list(n.results), "sig": n.type_sig or ""})
json.dump({"nodes": nodes}, open(OUTJ, "w"))
open(OUTV, "w").write(text)
'''


def run_bdc(bdc, fixture, env, tmp):
    outj, outv = os.path.join(tmp, "g.json"), os.path.join(tmp, "g.v")
    code = DUMP.replace("PATH", repr(os.path.abspath(fixture))).replace("OUTJ", repr(outj)).replace("OUTV", repr(outv))
    e = dict(os.environ)
    e.update(env)
    p = subprocess.run([sys.executable, "-c", code], cwd=bdc, env=e, capture_output=True, text=True, timeout=1200)
    if p.returncode != 0:
        return None, None, p.stderr
    return json.load(open(outj)), open(outv).read(), p.stderr


def bbv(n):
    m = re.search(r"value=(\d+)", n.get("bb") or "") or re.match(r"\s*(\d+)", n.get("bb") or "")
    return int(m.group(1)) if m else None


def mutate(g, kind):
    """One defect in the graph bdc built, for the checker's negative controls (each must FAIL)."""
    nodes = g["nodes"]
    ring = [n for n in nodes if n["op"] == "join" and any(o.endswith("_stdone") for o in n["ops"])
            and not n["name"].startswith("stdone_join")]
    for J in ring:
        st = [n for n in nodes if n["op"] == "cond_br" and n["ops"][1] == J["res"][0]][0]
        if kind == "nojoin":            # the completions left out of the ring's join
            J["ops"] = [o for o in J["ops"] if not o.endswith("_stdone")]
        elif kind == "polarity":        # the ring steer's two outputs swapped
            st["res"] = st["res"][::-1]
        elif kind == "cond":            # the ring steer reads another i1 stream (the ring mux's select, a copy of
            # the loop merge's index) and the ring mux reads the test: the steer no longer follows T
            mx = [n for n in nodes if n["op"] == "mux" and n["res"][0] == J["ops"][0]][0]
            st["ops"][0], mx["ops"][0] = mx["ops"][0], st["ops"][0]
        elif kind == "end":             # ctrlEnd' = join(ctrlEnd, ctrlEnd): it no longer reads the ring
            for n in nodes:
                if n["op"] == "join" and len(n["ops"]) == 2 and any(
                        m["op"] == "mem_controller" and m["ops"][-1] == n["res"][0] for m in nodes):
                    n["ops"] = [n["ops"][0], n["ops"][0]]
    return g


def inst_body(vtext, modpat, inst):
    m = re.search(r"\b" + modpat + r"\s+" + re.escape(inst) + r"\s*\((.*?)\);", vtext, re.S)
    return m.group(1) if m else None


def ls_chain(vtext, store, load):
    """In-place controllers (MemOrder.lean's `chain`): the store station's program-order token is the load station's
    completion, through a fork and, with BDC_MEM_TOKLINK, one bd_link. Returns a description, or None."""
    sb = inst_body(vtext, r"bdc_store_seq_\w+", "u" + store)
    if sb is None:
        return None
    m = re.search(r"\.c_req\((\w+)\)", sb)
    if not m:
        return None
    tok, via = m.group(1), []
    # BDC_MEM_TOKLINK: one bd_link; BDC_MEM_TOKLINK_DEPTH=D > 1 (research 37f9d18aa4): a D-stage bd_pipe. Either is an
    # in-order buffer, so the store's k-th token is still the load's k-th completion (MemOrder2's Kept, any depth).
    lk = re.search(r"\b(bd_link|bd_pipe)\s*#\(([^;]*?)\)\s*(\w+)\s*\(\s*\.rst\(rst\),\s*\.req_in\((\w+)\)[^;]*?"
                   r"\.req_out\(" + re.escape(tok) + r"\)", vtext, re.S)
    if lk:
        n = re.search(r"\.N\((\d+)\)", lk.group(2))
        via.append(lk.group(3) + (f" (bd_pipe N={n.group(1) if n else '?'})" if lk.group(1) == "bd_pipe" else ""))
        tok = lk.group(4)
    for fk in re.finditer(r"bd_fork\s*#\(\.N\(\d+\)\)\s*(\w+)\s*\(\.rst\(rst\),\s*\.req\((\w+)\)[^;]*?"
                          r"\.req_out\(\{([^}]*)\}", vtext, re.S):
        if tok in [x.strip() for x in fk.group(3).split(",")]:
            via.append(fk.group(1)); z = fk.group(2)
            lb = inst_body(vtext, r"bdc_load_\w+", "u" + load)
            if lb and re.search(r"\.z_req\(" + re.escape(z) + r"\)", lb):
                return f"u{store}.c <- {' <- '.join(reversed(via))} <- u{load}.z"
    return None


def inplace_note(nodes, prod, mc, stores, vtext):
    """'' for a store-only controller; '; in-place, LS chain ...' when the chain is found; None when it is not."""
    loads = [prod[v] for v in mc["ops"][2:-1] if v in prod and nodes[prod[v]]["op"] == "load"]
    if not loads:
        return ""
    if len(loads) != 1 or len(stores) != 1:
        return None
    ch = ls_chain(vtext, nodes[stores[0]]["name"], nodes[loads[0]]["name"])
    if ch is None:
        return None
    # BDC_MEM_2PORT=1 (research 37f9d18aa4): the controller's port is bdc_memport_2p_* (load on port A, store on port B,
    # no arbiter between them). MemOrder.lean's Kept assumes the arbiter's single serving order; MemOrder2.lean is the
    # two-port statement (access intervals, no total order).
    two = re.search(r"\bbdc_memport_2p\w*\s*(?:#\([^;]*?\))?\s*u" + re.escape(mc["name"]) + r"_uport\s*\(", vtext, re.S)
    return f"; in-place, LS chain {ch} " + ("(MemOrder2: two ports)" if two else "(MemOrder)")


LEANREC = []   # (--lean) the ring and its exit join for each ExitD / ExitM / exitjoin PATTERN controller


def check(g, vtext):
    nodes = g["nodes"]
    prod, cons = {}, {}
    for i, n in enumerate(nodes):
        for r in n["res"]:
            prod[r] = i
        for o in n["ops"]:
            cons.setdefault(o, []).append(i)
    out = []
    for mi, mc in enumerate(nodes):
        if mc["op"] != "mem_controller":
            continue
        stores = []
        for v in mc["ops"][2:-1]:
            if v in prod and nodes[prod[v]]["op"] == "store" and prod[v] not in stores:
                stores.append(prod[v])    # a store's address and data both reach the controller
        if not stores:
            continue
        mname = mc["name"]
        dones = []
        for s in stores:
            r = [x for x in nodes[s]["res"] if x.endswith("_stdone")]
            if len(r) != 1:
                out.append(("FAIL", mname, f"store {nodes[s]['name']}: {len(r)} completion results"))
                break
            dones.append(r[0])
        else:
            readers = {d: cons.get(d, []) for d in dones}
            if any(len(v) != 1 for v in readers.values()):
                out.append(("FAIL", mname, "a completion has " + str({d: len(v) for d, v in readers.items()})
                            + " readers, expected 1 (joinS)"))
                continue
            J = {v[0] for v in readers.values()}
            if len(J) != 1:
                out.append(("KEPT" if all(nodes[j]["name"].startswith("stdone_join") for j in J) else "FAIL", mname,
                            f"completions read by {len(J)} different joins"))
                continue
            j = J.pop()
            JN = nodes[j]
            if JN["op"] != "join":
                out.append(("FAIL", mname, f"completion read by {JN['op']}, not a join"))
                continue
            if JN["name"].startswith("stdone_join"):
                out.append(("KEPT", mname, f"per-block join {JN['name']}"))
                continue
            rest = [o for o in JN["ops"] if o not in dones]
            if sorted(o for o in JN["ops"] if o in dones) != sorted(dones) or len(rest) != 1 or JN["ops"][0] != rest[0]:
                out.append(("FAIL", mname, f"ring join operands {JN['ops']} are not (c, every completion once)"))
                continue
            cnext = JN["res"][0]
            rd = cons.get(cnext, [])
            if len(rd) != 1 or nodes[rd[0]]["op"] != "cond_br" or nodes[rd[0]]["ops"][1] != cnext:
                out.append(("FAIL", mname, "c' is not read by exactly one cond_br as its data (steer)"))
                continue
            ST = nodes[rd[0]]
            condS = ST["ops"][0]
            if condS not in prod or nodes[prod[condS]]["op"] != "fork" or len(nodes[prod[condS]]["res"]) != 2:
                out.append(("FAIL", mname, "the steer's condition is not an output of a 2-way fork (tapS)"))
                continue
            F = nodes[prod[condS]]
            other = [r for r in F["res"] if r != condS][0]
            ro = cons.get(other, [])
            if len(ro) != 1 or nodes[ro[0]]["op"] != "cond_br" or nodes[ro[0]]["ops"][0] != other:
                out.append(("FAIL", mname, "the condition fork's other output is not the condition of one cond_br (T)"))
                continue
            T = nodes[ro[0]]
            bT = bbv(T)
            if any(bbv(nodes[s]) != bT for s in stores):
                out.append(("FAIL", mname, f"stores not all in T's block {bT}"))
                continue
            hs = [i for i, n in enumerate(nodes) if n["op"] == "control_merge" and bbv(n) == bT]
            back = [r for r in T["res"] if any(r in nodes[h]["ops"] for h in hs)]
            if len(back) != 1:
                out.append(("FAIL", mname, "T's back edge into its block's control_merge not found"))
                continue
            ix = 1 - T["res"].index(back[0])
            x = T["res"][ix]
            cexit = ST["res"][ix]
            cback = ST["res"][1 - ix]
            if (len(cons.get(cback, [])) != 1 or nodes[cons[cback][0]]["op"] != "mux"
                    or nodes[cons[cback][0]]["res"][0] != JN["ops"][0]):
                out.append(("FAIL", mname, "the steer's back result does not go to the mux that makes c (polarity)"))
                continue
            ce = cons.get(cexit, [])
            if len(ce) != 1:
                out.append(("FAIL", mname, f"the ring's exit has {len(ce)} readers"))
                continue
            N = nodes[ce[0]]
            ctrl = mc["ops"][-1]
            shape = None
            if N["op"] == "mux":
                ms = [i for i, n in enumerate(nodes) if n["op"] == "control_merge" and x in n["ops"]]
                if len(ms) != 1:
                    out.append(("FAIL", mname, "x is not an operand of exactly one control_merge M"))
                    continue
                M = nodes[ms[0]]
                px = M["ops"].index(x)
                sel = N["ops"][0]
                zins = N["ops"][1:]
                if len(zins) != len(M["ops"]) or zins[px] != cexit:
                    out.append(("FAIL", mname, f"mux inputs {zins}: the ring's exit is not at x's position {px} (zx)"))
                    continue
                if (sel not in prod or nodes[prod[sel]]["op"] != "fork" or nodes[prod[sel]]["ops"][0] != M["res"][1]
                        or len(nodes[prod[sel]]["res"]) != 2):
                    out.append(("FAIL", mname, "the mux's select is not a 2-way fork of M's index (tapI)"))
                    continue
                cfin = N["res"][0]
                rf = cons.get(cfin, [])
                if len(rf) != 1:
                    out.append(("FAIL", mname, "c_fin has more than one reader"))
                    continue
                E = nodes[rf[0]]
                IT = nodes[prod[sel]]
                shape = ("ExitM", f"M={M['name']} px={px}", "memEnd_after_stores")
            elif N["op"] == "join":
                E = N
                if E["res"][0] == ctrl:
                    shape = ("ExitD", "", "memEnd_after_stores_d")
                else:
                    # =2's nests: join(x, c_exit) in x's place
                    if sorted(E["ops"]) == sorted([x, cexit]) and len(cons.get(x, [])) == 1 and cons[x][0] == ce[0]:
                        ip = inplace_note(nodes, prod, mc, stores, vtext)
                        if ip is None:
                            out.append(("FAIL", mname, "in-place: not one load and one store whose token is the "
                                        "load's completion (MemOrder's chain)"))
                        else:
                            LEANREC.append({"kind": "exitjoin", "mname": mname, "F": F, "J": JN, "ST": ST, "E": E,
                                            "cond": F["ops"][0], "condS": condS, "cnext": cnext, "cexit": cexit,
                                            "other": ST["res"][1 - ix], "xb": ix == 0, "ctrl": E["res"][0],
                                            "dones": dones, "x": x, "stores": [nodes[s]["name"] for s in stores]})
                            out.append(("PATTERN", mname, f"exitjoin {E['name']} (x={x}) -> exitjoin_after_stores "
                                        f"(orig_exit_after: the per-block join's guarantee at x's reader); stores="
                                        f"{[nodes[s]['name'] for s in stores]} T={T['name']}{ip}"))
                    else:
                        out.append(("FAIL", mname, f"the ring's exit goes into join {E['name']} which is neither "
                                    f"ctrlEnd' nor join(x, c_exit)"))
                    continue
            else:
                out.append(("FAIL", mname, f"the ring's exit is read by {N['op']}"))
                continue
            if E["op"] != "join" or len(E["ops"]) != 2 or E["res"][0] != ctrl:
                out.append(("FAIL", mname, f"ctrlEnd' {ctrl} is not a 2-input join reading c_fin (endJ)"))
                continue
            # Verilog: memEnd = join(memStart held, ctrlEnd')
            inst = "u" + re.sub(r"[^A-Za-z0-9_]", "_", mname)
            m = re.search(r"bd_join #\(\.N\(2\)\) " + re.escape(inst) + r"_uend \(\s*\.rst\(rst\), \.req_in\(\{([^}]*)\}\)",
                          vtext)
            if not m or ("n_" + re.sub(r"[^A-Za-z0-9_]", "_", ctrl) + "_req") not in m.group(1):
                out.append(("FAIL", mname, f"Verilog: {inst}_uend does not read {ctrl} (memJ)"))
                continue
            note = ""
            ends = [n for n in nodes if n["op"] == "end"]
            memend = mc["res"][-1]
            if ends:
                en = ends[0]
                einst = "u" + re.sub(r"[^A-Za-z0-9_]", "_", en["name"])
                mj = re.search(r"bd_join #\(\.N\(\d+\)\) " + re.escape(einst) + r"_ujoin \(\s*\.rst\(rst\), "
                               r"\.req_in\(\{([^}]*)\}\)", vtext)
                if mj:
                    if ("n_" + re.sub(r"[^A-Za-z0-9_]", "_", memend) + "_req") not in mj.group(1):
                        out.append(("FAIL", mname, f"Verilog: the end's join does not read {memend}"))
                        continue
                    note = f"; end join {einst}_ujoin reads {memend} (out_after_stores)"
                else:
                    note = "; no data result (the call's end is the memEnd ports)"
            ip = inplace_note(nodes, prod, mc, stores, vtext)
            if ip is None:
                out.append(("FAIL", mname, "in-place: not one load and one store whose token is the load's completion "
                            "(MemOrder's chain)"))
                continue
            note += ip
            if shape[0] == "ExitD":
                LEANREC.append({"kind": "ExitD", "mname": mname, "F": F, "J": JN, "ST": ST, "E": E,
                                "cond": F["ops"][0], "condS": condS, "cnext": cnext, "cexit": cexit,
                                "other": ST["res"][1 - ix], "xb": ix == 0, "ctrl": E["res"][0], "dones": dones,
                                "memend": memend, "x": x, "stores": [nodes[s]["name"] for s in stores]})
            elif shape[0] == "ExitM":
                LEANREC.append({"kind": "ExitM", "mname": mname, "F": F, "J": JN, "ST": ST, "E": E,
                                "cond": F["ops"][0], "condS": condS, "cnext": cnext, "cexit": cexit,
                                "other": ST["res"][1 - ix], "xb": ix == 0, "ctrl": E["res"][0], "dones": dones,
                                "memend": memend, "x": x, "stores": [nodes[s]["name"] for s in stores],
                                "IT": IT, "N": N, "M": M["name"], "idx": M["res"][1], "idx1": sel, "zs": zins,
                                "px": px, "cfin": cfin})
            out.append(("PATTERN", mname, f"{shape[0]} {shape[1]} -> {shape[2]}; stores="
                        f"{[nodes[s]['name'] for s in stores]} T={T['name']} x={x} xb_pos={ix}{note}"))
    return out


def lean_inst(kname, r, level, bdcrev):
    """One Lean file: bdc's ring and exit join for one controller, the shape decided, the theorem applied."""
    names = []
    def cid(v):
        if v not in names: names.append(v)
        return names.index(v)
    def node(kind, n):
        return "⟨.%s, %s, %s⟩" % (kind, [cid(v) for v in n["ops"]], [cid(v) for v in n["res"]])
    gl = [node("fork", r["F"]), node("join", r["J"]), node("steer", r["ST"]), node("join", r["E"])]
    w = ("{ cond := %d, condT := %d, condS := %d, comps := %s, cNext := %d, cExit := %d, other := %d, xb := %s, "
         "ctrlEnd' := %d, tap := 0, jn := 1, st := 2, ej := 3 }" % (
             cid(r["cond"]), cid(r["condS"]), cid(r["condS"]), [cid(d) for d in r["dones"]], cid(r["cnext"]),
             cid(r["cexit"]), cid(r["other"]), "true" if r["xb"] else "false", cid(r["ctrl"])))
    wty, shp, wd = "WitD", "shapeD", "w"
    if r["kind"] == "ExitM":
        gl += [node("fork", r["IT"]), node("mux", r["N"])]
        w = "{ d := %s, idx := %d, idx1 := %d, zs := %s, px := %d, cFin := %d, itap := 4, mx := 5 }" % (
            w, cid(r["idx"]), cid(r["idx1"]), [cid(z) for z in r["zs"]], r["px"], cid(r["cfin"]))
        wty, shp, wd = "WitM", "shapeM", "w.d"
    mod = re.sub(r"(^|_)([a-z0-9])", lambda m: m.group(2).upper(), kname) + re.sub(r"(^|_)([a-z0-9])", lambda m: m.group(2).upper(), r["mname"])
    chans = "\n".join("- %d: `%s`" % (i, v) for i, v in enumerate(names))
    nl = [("fork (the tap)", r["F"]), ("join (the completions)", r["J"]), ("cond_br (the ring steer)", r["ST"]),
          ("join (the exit)", r["E"])]
    if r["kind"] == "ExitM":
        nl += [("fork (the tap of %s's index)" % r["M"], r["IT"]), ("mux (c_fin)", r["N"])]
    nodesdoc = "\n".join("- %d: %s `%s`" % (i, k, n["name"]) for i, (k, n) in enumerate(nl))
    if r["kind"] == "ExitD":
        thm = """/-- **%s, controller %s: memEnd after every store completion.** In every behaviour of bdc's nodes above (their
token semantics, `Sem`), with the controller's memEnd join reading the exit join (`hmem`: `u%s_uend` reads `%s` in bdc's
Verilog), memEnd's k-th token is offered after completions 0..e of every store, e being the k-th exit of the loop test.
Stores: %s. -/
theorem memEnd_after_stores (ch : Nat → Ch) (hS : Sem g ch) (memEnd : Ch) (hmem : Waits memEnd (ch %d))
    {k : Nat} (hk : memEnd.ex k) {e : Nat} (he : side (ch %d) %s e = true) (hc : cnt (side (ch %d) %s) e = k)
    (s : Fin w.comps.length) {j : Nat} (hj : j ≤ e) :
    (ch (w.comps.get s)).ex j ∧ (ch (w.comps.get s)).t j < memEnd.t k :=
  memEnd_after_stores_g g ch hS w hw memEnd hmem hk he hc s hj
""" % (kname, r["mname"], re.sub(r"[^A-Za-z0-9_]", "_", r["mname"]), r["ctrl"], ", ".join(r["stores"]), cid(r["ctrl"]),
       cid(r["cond"]), "true" if r["xb"] else "false", cid(r["cond"]), "true" if r["xb"] else "false")
    elif r["kind"] == "ExitM":
        xbs = "true" if r["xb"] else "false"
        thm = """/-- **%s, controller %s (a merge exit): memEnd after every store completion.** In every behaviour of
bdc's nodes above (`Sem`), with the controller's memEnd join reading the exit join and memEnd four-phase (`hmem`,
`hordM`: `u%s_uend` reads `%s` in bdc's Verilog): for every call k' <= k whose c_fin came through the loop (the
mux's k'-th select, a copy of control_merge %s's index, chose input %d, the ring's exit), memEnd's k-th token is
offered after completions 0..e of every store, e being that run's last execution of the loop test. Stores: %s. -/
theorem memEnd_after_stores (ch : Nat → Ch) (hS : Sem g ch) (memEnd : Ch) (hmem : Waits memEnd (ch %d))
    (hordM : memEnd.Ord) {k : Nat} (hk : memEnd.ex k) {k' : Nat} (hk' : k' ≤ k) (hx : (ch %d).v k' = %d)
    {e : Nat} (he : side (ch %d) %s e = true) (hc : cnt (side (ch %d) %s) e = cnt (isP (ch %d) %d) k')
    (s : Fin w.d.comps.length) {j : Nat} (hj : j ≤ e) :
    (ch (w.d.comps.get s)).ex j ∧ (ch (w.d.comps.get s)).t j < memEnd.t k :=
  memEnd_after_stores_gM g ch hS w hw memEnd hmem hordM hk hk' hx he hc s hj
""" % (kname, r["mname"], re.sub(r"[^A-Za-z0-9_]", "_", r["mname"]), r["ctrl"], r["M"], r["px"], ", ".join(r["stores"]),
       cid(r["ctrl"]), cid(r["idx"]), r["px"], cid(r["cond"]), xbs, cid(r["cond"]), xbs, cid(r["idx"]), r["px"])
    else:
        thm = """/-- **%s, controller %s (a nest): the joined exit after every store completion.** In every behaviour of
bdc's nodes above, the exit join `join(x, c_exit)` (in x = `%s`'s place) offers its m-th token after completions 0..e
of every store, e being the m-th exit of the loop test; the per-block join gave x the same guarantee
(`StoreToken.orig_exit_after`). Stores: %s. -/
theorem exitjoin_after_stores (ch : Nat → Ch) (hS : Sem g ch)
    {m : Nat} (hm : (ch %d).ex m) {e : Nat} (he : side (ch %d) %s e = true) (hc : cnt (side (ch %d) %s) e = m)
    (s : Fin w.comps.length) {j : Nat} (hj : j ≤ e) :
    (ch (w.comps.get s)).ex j ∧ (ch (w.comps.get s)).t j < (ch %d).t m :=
  exitjoin_after_stores_g g ch hS w hw hm he hc s hj
""" % (kname, r["mname"], r["x"], ", ".join(r["stores"]), cid(r["ctrl"]), cid(r["cond"]), "true" if r["xb"] else "false",
       cid(r["cond"]), "true" if r["xb"] else "false", cid(r["ctrl"]))
    txt = """import Formal.Rewrite.StoreGraph

/-!
# Formal.Rewrite.StoreGraph.Inst.%s -- GENERATED by formal/tools-A/storetoken/ptcheck.py --lean (shard A)

bdc's graph for kernel `%s` with BDC_STORE_LOOPTOKEN=%s (research %s), controller `%s`: the %s nodes the store
token's argument walks, as bdc's final graph has them (extracted by ptcheck.py, untrusted; channel ids below). The
shape is decided by `decide`; the theorem is `StoreGraph`'s.

Channels:
%s

Nodes:
%s
-/

namespace Formal.Rewrite.StoreGraph.Inst.%s
open Formal.Rewrite.StoreToken Formal.Rewrite.StoreGraph

def g : List Node := [%s]

def w : %s := %s

theorem hw : %s g w = true := by decide

%s
end Formal.Rewrite.StoreGraph.Inst.%s
""" % (mod, kname, level, bdcrev, r["mname"], "six" if len(gl) == 6 else "four", chans, nodesdoc, mod,
       ",\n  ".join(gl), wty, w, shp, thm, mod)
    return mod, txt


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--bdc", required=True, help="a research tree (its bdc/ is imported)")
    ap.add_argument("--level", default="1")
    ap.add_argument("--env", action="append", default=[], help="K=V, also set (BDC_STORE_NOJOIN=1 ...)")
    ap.add_argument("--tmp", default="/tmp/ptcheck")
    ap.add_argument("--mutate", choices=["nojoin", "polarity", "cond", "end", "chain"],
                    help="negative control: put one defect into bdc's graph before checking (must FAIL)")
    ap.add_argument("--lean", default=None, help="write one Lean file per ExitD / ExitM / exitjoin PATTERN controller here")
    ap.add_argument("--rev", default="?", help="the research revision named in the Lean files")
    ap.add_argument("fixtures", nargs="+")
    a = ap.parse_args()
    env = {"BDC_AUTO": "1", "BDC_HOST_MEM": "1"}
    if a.level != "0":
        env["BDC_STORE_LOOPTOKEN"] = a.level
    for kv in a.env:
        k, v = kv.split("=", 1)
        env[k] = v
    os.makedirs(a.tmp, exist_ok=True)
    bad = 0
    for f in a.fixtures:
        g, v, err = run_bdc(a.bdc, f, env, a.tmp)
        k = f.split("/frontend/")[-1].split("/")[0] if "/frontend/" in f else f
        if g is None:
            last = [l for l in err.splitlines() if l.strip()][-1:] or [""]
            print(f"{k}: EMIT-FAILED {last[0][:200]}")
            bad += 1
            continue
        if a.mutate == "chain":   # the store station's token cut from the load's completion (Verilog)
            v = re.sub(r"(bdc_store_seq_\w+\s+\w+\s*\([^;]*?\.c_req\()(\w+)", r"\1n_cut_req", v, flags=re.S)
        LEANREC.clear()
        res = check(mutate(g, a.mutate) if a.mutate and a.mutate != "chain" else g, v)
        if a.lean and not a.mutate:
            os.makedirs(a.lean, exist_ok=True)
            for r in LEANREC:
                mod, txt = lean_inst(k, r, a.level, a.rev)
                open(os.path.join(a.lean, mod + ".lean"), "w").write(txt)
                print(f"{k}: {r['mname']}: wrote {mod}.lean")
        if not res:
            print(f"{k}: no controller with a store")
        for st, mname, msg in res:
            print(f"{k}: {mname}: {st} {msg}")
            bad += st == "FAIL"
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
