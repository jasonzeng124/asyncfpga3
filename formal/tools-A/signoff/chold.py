#!/usr/bin/env python3
"""chold.py ARCS4_TSV -- formal A115 Q3 (rule Ch): how soon after a RAM's acknowledge RISES can that RAM's address,
write data or write enable pins change?

Why: the emitted ports (bdc/mem.py emit_port) select the RAM's payload with an AND-OR mux on the slot REQUEST (plain
port: m_addr = OR_k s_req[k] & s_addr[k]) or on the arbiter's GRANT (two-slot arbitrated port), and the station drops
its request p_req = joined & ~done as soon as done rises on p_ack (bdc/mem.py, udone). So the payload at the RAM pins
can change one path after the ack RISES, not after it falls. The hold bound is then
    hold >= best + delta,  delta = the shortest path from the ack to any ADDRARDADDR / DIADI / WEA pin of the same RAM,
with every arc at its MIN (a lower bound: any transition chain that starts at the ack is a path of this graph).

ARCS4_TSV: formal's per-arc table of a routed design (kind, src, dst, nextpnr_ps, fast_min_ps, fast_max_ps,
slow_min_ps, slow_max_ps, ...; IC interconnect, IO cell arcs, SH site arcs), as written for A113 Q-S6. For every
clock-to-out line (instances *.umemN.uco.*), the ack is the line's last element's output; prints delta at FAST_MIN and
SLOW_MIN, the pin reached, and the path. Untrusted Python."""
import collections, csv, heapq, re, sys


def main():
    path = sys.argv[1]
    G = {c: collections.defaultdict(list) for c in ("fast_min_ps", "slow_min_ps", "nextpnr_ps")}
    nodes = set()
    for r in csv.DictReader(open(path), delimiter="\t"):
        for c in G:
            G[c][r["src"]].append((r["dst"], int(r[c])))
        nodes.add(r["src"])
        nodes.add(r["dst"])
    # the uco lines: <base>.uco.<chain>.g[k].u/O6 (bd_delay); the ack is the output of the highest g[k]
    tails = {}
    for n in nodes:
        m = re.match(r"^(.*\.umem\d+)\.uco\..*?g\[(\d+)\]\.u/O6$", n)
        if m:
            b, k = m.group(1), int(m.group(2))
            if b not in tails or k > tails[b][0]:
                tails[b] = (k, n)
    pin = re.compile(r"\.uram/(ADDRARDADDR|DIADI|WEA)\d*$")
    for b in sorted(tails):
        k, ack = tails[b]
        print("%s: ack = g[%d] output (%d links)" % (b, k, k + 1))
        for c in ("fast_min_ps", "slow_min_ps", "nextpnr_ps"):
            E = G[c]
            dist, pred, h = {ack: 0}, {ack: None}, [(0, ack)]
            hit = None
            while h:
                d, u = heapq.heappop(h)
                if d > dist[u]:
                    continue
                if u.startswith(b + ".uram/") and pin.search(u):
                    hit = (d, u)
                    break
                if u.endswith("/CLKARDCLK"):        # a RAM clock: the next access's edge, not this one's payload
                    continue
                for v, w in E.get(u, ()):
                    if v not in dist or d + w < dist[v]:
                        dist[v], pred[v] = d + w, u
                        heapq.heappush(h, (d + w, v))
            if hit is None:
                print("  %-12s no path from the ack to a payload pin" % c)
                continue
            chain, x = [], hit[1]
            while x is not None:
                chain.append(x)
                x = pred[x]
            chain.reverse()
            short = lambda n: n.split(".udut.", 1)[1] if ".udut." in n else n
            cells = [short(n) for n in chain if n.endswith(("/O5", "/O6", "/O")) or "uram/" in n]
            print("  %-12s delta %5d ps to %s; %d arcs; through %s" % (
                c, hit[0], short(hit[1]), len(chain) - 1, " > ".join(cells)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
