#!/usr/bin/env python3
"""ccheck.py VERIFY_DIR SDF [--prefix P] -- formal A114 F1: what limits rule C's bridge credit, and does X dominate?

For every clock-to-out line (tighten.py rule C: chains named *.uco, paired with the RAM in their own bd_mem) and every
start s that reaches the line's head (tighten.starts_reaching): the shortest-walk chain s -> ack (Timing.early_edges,
as rule C's ack) and the longest-walk chain s -> RAM/CLKARDCLK (Timing.edges, as A113's fixed clock leg), their shared
prefix, and on it:
  - storage nodes (tighten.storage_nodes; the walks' stop set) strictly inside the prefix or the two legs;
  - which prefix arcs are bridges of both cones (research's a113.patch reach(): BFS over every arc, not expanding a
    storage node other than s unless it is on one of the two chains), and for the first non-bridge arc, the bypass:
    where a path round it leaves and rejoins the prefix;
  - whether the divergence node X (last shared node) dominates both pins (the same BFS with X removed);
  - d = ack(shortest) - clock(longest) from s, and the X-relative value ack(shortest from X) - clock(longest from X),
    both with this SDF's single delay per arc (tighten.parse_sdf's column; credits in this SDF's ps, not MIN / MAX).
SDF needs SDF.stem + "_routed.json" beside it (tighten.false_arcs). Untrusted Python."""
import argparse, collections, pathlib, sys


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("verify", type=pathlib.Path)
    ap.add_argument("sdf", type=pathlib.Path)
    a = ap.parse_args()
    sys.path.insert(0, str(a.verify))
    import tighten as T
    edges, back, stops = T.routed_graph(a.sdf)
    _, celltype, _, _ = T.parse_sdf(a.sdf)
    timing = T.Timing(edges, stops)
    chains = T.find_chains(edges)
    rams = [i for i, t in celltype.items() if t and "RAMB" in t]
    G = collections.defaultdict(list)
    for u, lst in edges.items():
        for v, _ in lst:
            G[u].append(v)

    def pwalk(E, s, longest):
        best, pred, fr = {s: 0}, {s: None}, [s]
        while fr:
            nx = []
            for u in fr:
                t = best[u]
                for v, d in E.get(u, ()):
                    if v == s:          # the start reached again round a loop: another event (research's replay fix)
                        continue
                    w = t + d
                    if v not in best or (w > best[v] if longest else w < best[v]):
                        best[v], pred[v] = w, u
                        if v not in stops:
                            nx.append(v)
            fr = nx
        return best, pred

    def chain(pred, pin):
        out, seen = [], set()
        while pin is not None and pin not in seen:
            seen.add(pin)
            out.append(pin)
            pin = pred.get(pin)
        return out[::-1]

    def reach(s, q, cut_arc, cut_node, allow, want_path=False):
        seen, fr, par = {s}, [s], {s: None}
        if cut_node is not None:
            seen.add(cut_node)
        while fr:
            nx = []
            for u in fr:
                if u != s and u in stops and u not in allow:
                    continue
                for v in G.get(u, ()):
                    if (u, v) == cut_arc or v in seen:
                        continue
                    par[v] = u
                    if v == q:
                        if not want_path:
                            return True
                        p, x = [], v
                        while x is not None:
                            p.append(x)
                            x = par[x]
                        return p[::-1]
                    seen.add(v)
                    nx.append(v)
            fr = nx
        return False

    for base in sorted(b for b in chains if b.endswith(".uco")):
        links = chains[base]
        head, tail = T.chain_endpoints(edges, back, links)
        parent = base.rpartition(".")[0]
        own = [r for r in rams if r.startswith(parent + ".")]
        if len(own) != 1 or head is None:
            print(f"{base}: cannot pair ({len(own)} RAMs)")
            continue
        clk = f"{own[0]}/CLKARDCLK"
        srcs = sorted(T.starts_reaching(back, head, stops))
        print(f"== {base}  ack {tail}  clock {clk}  starts {len(srcs)}")
        for s in srcs:
            be, pe = pwalk(timing.early_edges, s, False)
            bl, pl = pwalk(timing.edges, s, True)
            if tail not in be or clk not in bl:
                print(f"  s={s}: {'ack' if tail not in be else 'clock'} unreached")
                continue
            ca, cb = chain(pe, tail), chain(pl, clk)
            n = 0
            for x, y in zip(ca, cb):
                if x != y:
                    break
                n += 1
            pre = ca[:n]
            allow = set(ca) | set(cb)
            st_pre = [x for x in pre[1:] if x in stops]
            st_leg = [x for x in ca[n:] + cb[n:] if x in stops]
            bridge = []
            for u, v in zip(pre, pre[1:]):
                bridge.append(not any(reach(s, q, (u, v), None, allow) for q in (tail, clk)))
            nb = 0
            for b_ in bridge:
                if not b_:
                    break
                nb += 1
            X = pre[-1]
            dom = n > 1 and not any(reach(s, q, None, X, allow) for q in (tail, clk))
            ex, _ = pwalk(timing.early_edges, X, False)
            lx, _ = pwalk(timing.edges, X, True)
            d = be[tail] - bl[clk]
            xrel = (ex[tail] - lx[clk]) if (tail in ex and clk in lx) else None
            print(f"  s={s} {'(storage)' if s in stops else ''}: prefix {n - 1} arcs, ack leg {len(ca) - n} arcs, clock "
                  f"leg {len(cb) - n} arcs; storage inside prefix {len(st_pre)} {st_pre[:3]}, inside legs {len(st_leg)}"
                  f"; bridges {sum(bridge)} of {len(bridge)} (leading run {nb}); X={X} dominates both: {dom}; "
                  f"d={d} X-relative={xrel}")
            if nb < len(bridge):
                u, v = pre[nb], pre[nb + 1]
                for q in (tail, clk):
                    p = reach(s, q, (u, v), None, allow, want_path=True)
                    if p:
                        on = set(pre)
                        idx = [i for i, x in enumerate(p) if x in on]
                        leave = max(i for i in idx if i < len(p) and p[i] in pre[:nb + 1]) if idx else None
                        rej = next((p[i] for i in range(1, len(p)) if p[i] in on and p[i] not in pre[:nb + 1]), None)
                        print(f"    first non-bridge arc {u} -> {v}: bypass to {'ack' if q == tail else 'clock'} leaves "
                              f"the prefix at {p[leave] if leave is not None else '?'} and "
                              f"{'rejoins it at ' + rej if rej else 'does not rejoin it (reaches the pin on its own)'}"
                              f" ({len(p) - 1} arcs)")
                        break


if __name__ == "__main__":
    main()
