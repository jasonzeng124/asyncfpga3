import sys, time, pathlib
sys.argv = [sys.argv[0], sys.argv[1]]
sys.path.insert(0, '/tmp/bot/tmp/wt_c/cells/verify')
import tighten as T
sdf = pathlib.Path(sys.argv[1])
edges, ct, a, b = T.parse_sdf(sdf)
dead, jp = T.false_arcs(edges)
T.prune_dead(edges, dead)
back = T.back_map(edges); stops = T.storage_nodes(edges)
timing = T.Timing(edges, stops)
t0 = time.time()
sites = T.mux_ack_sites(jp)
for parent, kind, legs, why in sites:
    if why: print(parent, why); continue
    D = next(iter({s for _,_,_,_,z,_ in legs for s in back.get(z,())}))
    avoid = {o for _,_,_,o,_,_ in legs}
    seg1, ok = T.cross_shortest(timing, D, {l[2] for l in legs}, avoid)
    for k, jo, ctl, o, z, fb in legs:
        s3, ok3 = T.cross_shortest(timing, jo, {D}, avoid)
        print(parent, 'D', D, 'k', k, 'seg1', seg1.get(ctl), 't2', timing.early(ctl).get(jo), 'seg3', s3.get(D))
print('W time %.1f s' % (time.time() - t0))
