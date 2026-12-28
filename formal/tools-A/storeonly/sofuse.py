#!/usr/bin/env python3
"""sofuse.py -- formal A111 (research's on-call ask of 12-22 17:29: does the LANDED `_so_completion_feedback` in bdc/emit.py
implement A108 Q5 (iv)?). Untrusted, read-only on research's tree.

    sofuse.py RESEARCH_TREE AUTO.mlir[:TAG] ...

Runs bdc's own Emitter (in process, cwd RESEARCH_TREE's bdc/, the caller's BDC_* environment, BDC_AUTO=1 expected) on
each already-auto'd input and, for every memory controller whose only kernel accessor is one store with a `_stdone`
completion, recomputes the assert's walk on bdc's graph in four ways and prints one line:
  landed : bdc's own `_so_completion_feedback` (what the emitter decided; plus whether the store's operands got links)
  socheck: formal's socheck.py `cycle` with cut = any node whose handshake.name starts with slt_exit (A108)
  own    : the walk with ONLY this controller's own exit join `slt_exit_<its mc name>` exempt (stricter)
  fuse   : the walk on the graph AFTER compute_fusion, a fused region taken as one node (its cell joins every external
           input before any result: an edge from each member's inputs to each member's results), cut as landed
and: the fusable ops (bdc's FUSABLE_OPS) on the forward walk from the completion, the store's operand count and the
producers of operands beyond the first two. A line ends in AGREE when landed = socheck = fuse (as sets of nodes met),
else in DIFFER. SOFUSE_MUT=feedback (negative control): the completion is made to feed the store's address producer;
every store's landed / socheck / own / fuse must then be > 0.
"""
import os
import sys

TREE = os.path.abspath(sys.argv[1])
sys.path.insert(0, os.path.join(TREE, "bdc"))
os.chdir(os.path.join(TREE, "bdc"))
import emit  # noqa: E402
parse = emit.parse  # bdc's own parser (a pip package named parse may shadow it)

CAP = {}
_init = emit.Emitter.__init__


def _hook(self, func, table=None):
    _init(self, func, table)
    CAP["em"] = self
    raise StopIteration          # the analysis needs the emitter's state, not the Verilog


emit.Emitter.__init__ = _hook


def walk(nodes, si, producer, consumers, cut, group=None):
    """fwd from the completion, back from the operands, neither entering a node for which cut(i); group(i) = the nodes
    taken together with i (a fused region), default {i}."""
    group = group or (lambda i: (i,))
    fwd, todo = set(), list(consumers.get(nodes[si].results[2], []))
    while todo:
        i = todo.pop()
        if i in fwd or cut(i):
            continue
        for j in group(i):
            fwd.add(j)
            for r in nodes[j].results:
                todo.extend(consumers.get(r, []))
    back, todo = set(), [producer[o] for o in nodes[si].operands[:2] if o in producer]
    while todo:
        i = todo.pop()
        if i in back or cut(i):
            continue
        for j in group(i):
            back.add(j)
            todo.extend(producer[o] for o in nodes[j].operands if o in producer)
    return fwd, back


def hname(n):
    return str(n.attrs.get("handshake.name") or "")


def main():
    bad = 0
    for arg in sys.argv[2:]:
        path, _, tag = arg.partition(":")
        tag = tag or path
        CAP.clear()
        try:
            funcs = [f for f in parse.parse_module(open(path).read(), filename=path) if not f.is_declaration]
            emit.Emitter(funcs[0])
        except StopIteration:
            pass
        except Exception as ex:      # noqa: BLE001
            print(f"{tag}: bdc refused ({type(ex).__name__}: {str(ex)[:80]})")
            continue
        em = CAP["em"]
        func = em.func
        nodes = func.nodes
        producer, consumers = {}, {}
        for i, n in enumerate(nodes):
            for r in n.results:
                producer[r] = i
            for o in n.operands:
                consumers.setdefault(o, []).append(i)
        fz = em.fusion
        members = {}
        if fz is not None:
            for i, reg in fz.region_of.items():
                members.setdefault(id(reg), set()).add(i)
        group = (lambda i: tuple(members[id(fz.region_of[i])]) if fz is not None and i in fz.region_of else (i,))
        for mi, mc in enumerate(nodes):
            if mc.op != "mem_controller":
                continue
            accs = sorted({producer[v] for v in mc.operands if v in producer and nodes[producer[v]].op in ("load", "store")})
            if len(accs) != 1 or nodes[accs[0]].op != "store":
                continue
            si = accs[0]
            st = nodes[si]
            if len(st.results) != 3 or not st.results[2].endswith(emit.STORE_DONE_SFX):
                continue
            mname = hname(mc)
            if os.environ.get("SOFUSE_MUT") == "feedback":   # negative control: the completion feeds the address producer
                if st.operands[0] in producer:
                    consumers.setdefault(st.results[2], []).append(producer[st.operands[0]])

            def cut_land(i):
                return nodes[i].op == "join" and hname(nodes[i]).startswith("slt_exit")

            def cut_sock(i):
                return hname(nodes[i]).startswith("slt_exit")

            def cut_own(i):
                return nodes[i].op == "join" and hname(nodes[i]) == "slt_exit_" + mname

            landed = emit._so_completion_feedback(nodes, si, producer, consumers)
            f0, b0 = walk(nodes, si, producer, consumers, cut_land)
            fs, bs = walk(nodes, si, producer, consumers, cut_sock)
            fo, bo = walk(nodes, si, producer, consumers, cut_own)
            ff, bf = walk(nodes, si, producer, consumers, cut_land, group)
            fall, ball = walk(nodes, si, producer, consumers, lambda i: False)
            linked = all(o in em.so_oplink for o in st.operands[:2])
            fus = sorted({nodes[i].op for i in f0 if nodes[i].op in emit.FUSABLE_OPS})
            extra = [nodes[producer[o]].op if o in producer else "arg" for o in st.operands[2:]]
            exits = sorted({hname(nodes[i]) for i in (fall & ball) if nodes[i].op == "join" and hname(nodes[i]).startswith("slt_exit")})
            agree = (len(landed) == len(f0 & b0) and (f0 & b0) == (fs & bs) and (f0 & b0) == (ff & bf))
            if not agree:
                bad += 1
            print(f"{tag}: {mname}: {hname(st)}: links={'yes' if linked else 'no'} landed={len(landed)} "
                  f"socheck={len(fs & bs)} own={len(fo & bo)} fuse={len(ff & bf)} uncut={len(fall & ball)} "
                  f"exits_on_uncut={exits or '-'} fusable_fwd={fus or '-'} "
                  f"regions={len(members)} ops={len(st.operands)} extra={extra or '-'} "
                  + ("AGREE" if agree else "DIFFER"))
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
