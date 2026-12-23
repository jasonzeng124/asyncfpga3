import pickle, sys, collections
agg, top = pickle.load(open(sys.argv[1] + '/agg.pkl', 'rb'))
for r in sorted(agg, key=lambda r: -agg[r]['alloc'])[:30]:
    t = top.get(r, {})
    s = ', '.join(f'{k[0]}:{k[1]} {v/3600:.1f}' for k, v in sorted(t.items(), key=lambda kv: -kv[1])[:7] if v > 360)
    print(f'{r:16s} {s}')
