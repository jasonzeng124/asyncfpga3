#!/usr/bin/env python3
"""dbg_path.py side json sdf SRC_CELL_RX DST_CELL_RX [DST_PIN_RX] -- longest comb path (floor.py's graph) from the outputs
of cells matching SRC to input pins of cells matching DST; prints the path."""
import sys, re, collections
sys.path.insert(0, '/tmp/bot/tmp/h13c/bin')
import floor
side, js, sdf, srx, drx = sys.argv[1:6]
prx = sys.argv[6] if len(sys.argv) > 6 else '.'
cells, b2n, drv, sinks = floor.load_json(js)
role, group = (floor.classify_ours(cells, drv) if side == "ours" else floor.classify_dyn(cells, b2n))
G = floor.Graph(sdf, cells, role, group, 1.0, {})
starts = {}
for (cn, p), d in G.launch.items():
    if re.search(srx, cn):
        starts[(cn, p)] = d
print('starts', len(starts))
arr, pred = G.longest_from(starts)
best = None
for (cn, p), t in arr.items():
    if re.search(drx, cn) and re.search(prx, p) and (cn, p) not in starts:
        if best is None or t > arr[best]:
            best = (cn, p)
print('best', best, arr.get(best))
x = best
path = []
while x in pred:
    path.append(x); x = pred[x]
path.append(x)
for y in reversed(path):
    print('%9.0f %-10s %s . %s' % (arr[y], role.get(y[0], 'out'), y[0][:110], y[1]))
