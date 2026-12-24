import sys, os, collections
sys.path.insert(0, sys.argv[1] + '/cells/verify')
import tighten as T
sdf, lines = sys.argv[2], sys.argv[3:]
import pathlib
edges, _, _, _ = T.parse_sdf(pathlib.Path(sdf))
dead, jp = T.false_arcs(edges); T.prune_dead(edges, dead)
back = T.back_map(edges)
chains = T.find_chains(edges)
npins = len(set(edges) | {d for v in edges.values() for d, _ in v})
for line in lines:
    links = [c for c in chains if c[0].startswith(line + '.') or c[0] == line] if False else None
    # tail = the output pin of the line's last element (largest g index), src = the net driving g[0]'s live input
    g = sorted({p.rsplit('/', 1)[0] for p in edges if p.startswith(line + '.chain.g[')},
               key=lambda s: int(s.split('.chain.g[')[1].split(']')[0]))
    tail = [p for p in edges if p.startswith(g[-1] + '/O')][0]
    g0in = [p for p in back if p.startswith(g[0] + '/') and not p.split('/')[-1].startswith('O')]
    src = next(iter(back[g0in[0]])) if g0in and back[g0in[0]] else None
    src = src[0] if isinstance(src, tuple) else src
    seen, q = {tail}, collections.deque([tail])
    while q:
        p = q.popleft()
        for d, _ in edges.get(p, ()):
            if d not in seen:
                seen.add(d); q.append(d)
    print('%s: pins %d, reachable from tail %d, src %s reachable %s' % (line.replace('bridge_i.udut.', ''), npins, len(seen),
          (src or '?').replace('bridge_i.udut.', ''), src in seen))
