"""MIRS: "merge inputs reached from one fork, without storage" -- a static check of one deadlock class.

Ported from the independent audit's audit/t259/mirs.py (claude/audit, T259, ON CALL 2026-12-08), which found it as the
class of the 2026-12-07 kmp deadlock (research/data/memorder/xblock/README.md, kmp_deadlock_stuck.txt). The audit's
validation, repeated here before adoption: with the cross-block token's handoff links removed (the state between bdc's two
fixes of 12-07) it flags exactly the 8 force-mc tests that deadlocked in the FA0 runs and none of the other 16; on the
current code it flags none of the 149 fixtures (research/data/memorder/xblock/mirs/).

The class. A four-phase merge M (control_merge, merge, or a mux's data inputs) takes one input per firing, and input a's
request must return to zero before M fires again. If one fork F sends a token to input a of M along a path with no
storage, and another output of F reaches input b != a of M with no storage either, then M.a's request falls only after
F's input falls, which needs every output of F taken; and F's output toward M.b is taken only by M's NEXT firing, which
needs M.a back at zero. Both paths carrying the token in one round is a deadlock.

"Taken": a channel with storage (a link, rule M's merge links, a fork-output link) takes a token at once; any other node
takes its input only when its outputs are taken (fork: all; join / station / unit: its outputs; mux / merge /
control_merge: its outputs; cond_br: either). Paths are walked forward over unlinked channels and never through M itself
(a path through M is a ring: ring_depths' and xblock_ring_check's business). Absorbed memory channels are skipped; a
station's operands lead to its results. A path that passes a cond_br records (the root of its condition, polarity); two
paths needing opposite polarities of one root are exclusive and not reported.

What it is not: a liveness proof. It approximates path conditions by one decision per condition root per path, so it can
over-report (the audit saw 3 of 9 over-reports on its own random kernels, 0 on the 24 tests); it does not model the reset
phase of a decoupled bd_link (BD_LINK_DC). A hit makes bdc refuse the emission (emit_func), as xblock_ring_check refuses.
"""
import collections

CAP = 20000


def mirs_hits(func, absorbed, dead, linked, depth, merge_out, merge_res, fork_out, instname, vname):
    """(hits, undecided): every (fork, merge) pair of the class above as one-line descriptions, and every walk that
    exceeded CAP states (reported by the caller as a warning: the check could not decide there)."""
    nodes = func.nodes
    absorbed = set(absorbed)
    dead = set(dead)
    store = set(v for v in linked if depth.get(v, 1) > 0)
    for i, n in enumerate(nodes):
        nm = instname(n, i)
        if n.op == "control_merge" and len(n.results) == 2:
            if nm in merge_out:
                store.update(n.results)
            if nm in merge_res:
                store.add(n.results[0])
        if n.op in ("fork", "lazy_fork"):
            for r in n.results:
                if vname(r) in fork_out:
                    store.add(r)
    prod = {}
    for i, n in enumerate(nodes):
        for r in n.results:
            prod[r] = i
    cons = collections.defaultdict(list)          # value -> [(node, operand index)]
    for i, n in enumerate(nodes):
        for k, v in enumerate(n.operands):
            cons[v].append((i, k))
    merges = {i for i, n in enumerate(nodes) if (n.op in ("control_merge", "merge") and len(n.operands) >= 2)
              or (n.op == "mux" and len(n.operands) >= 3)}

    def live_results(i):
        return [r for r in nodes[i].results if r not in absorbed and r not in dead]

    def root(v):
        """the value a condition is a copy of (through forks / buffers / one-input merges): one decision per token"""
        for _ in range(64):
            i = prod.get(v)
            if i is None:
                return v
            n = nodes[i]
            if n.op in ("fork", "lazy_fork", "buffer") or (n.op == "merge" and len(n.operands) == 1):
                v = n.operands[0]
            else:
                return v
        return v

    def reach(start_val, m):
        """{input k of m: [decisions]} over unlinked channels, never through m."""
        hits = collections.defaultdict(list)
        start = (start_val, frozenset())
        seen, todo = {start}, [start]
        while todo and len(seen) < CAP:
            v, conds = todo.pop()
            if v in absorbed or v in dead or v in store:
                continue                              # storage takes it
            for (c, k) in cons.get(v, []):
                n = nodes[c]
                if c == m:
                    if not (n.op == "mux" and k == 0) and len(hits[k]) < 64:
                        hits[k].append(conds)
                    continue
                outs = live_results(c)
                if n.op == "cond_br":
                    r = root(n.operands[0])
                    nxt = [(o, conds | {(r, oi)}) for oi, o in enumerate(n.results) if o in outs and (r, 1 - oi) not in conds]
                else:
                    nxt = [(o, conds) for o in outs]
                for s2 in nxt:
                    if s2 not in seen:
                        seen.add(s2)
                        todo.append(s2)
        return hits, len(seen) >= CAP

    def compatible(ca, cb):
        return not any((r, 1 - p) in cb for (r, p) in ca)

    out, undecided, keys = [], [], set()
    forks = [i for i, n in enumerate(nodes) if len(live_results(i)) >= 2 and n.op != "cond_br"]
    for f in forks:
        outs = live_results(f)
        for m in merges:
            if m == f:
                continue
            per = []
            for o in outs:
                h, capped = reach(o, m)
                if capped:   # a walk this large is not a check any more: say so rather than pass it silently
                    undecided.append(f"fork {instname(nodes[f], f)} output {vname(o)} toward {instname(nodes[m], m)}: "
                               f"walk exceeded {CAP} states (MIRS cannot decide)")
                per.append((o, h))
            for a in range(len(per)):
                for b in range(len(per)):
                    if a == b:
                        continue
                    found = None
                    for ka, la in per[a][1].items():
                        for kb, lb in per[b][1].items():
                            if ka == kb or found:
                                continue
                            if any(compatible(ca, cb) for ca in la for cb in lb):
                                found = (ka, kb)
                    if found:
                        key = (f, m, frozenset((per[a][0], per[b][0])))
                        if key in keys:
                            continue
                        keys.add(key)
                        out.append(f"fork {instname(nodes[f], f)} outputs {vname(per[a][0])} / {vname(per[b][0])} reach "
                                   f"inputs {found[0]} / {found[1]} of {nodes[m].op} {instname(nodes[m], m)} with no "
                                   f"storage on either path")
    return out, undecided
