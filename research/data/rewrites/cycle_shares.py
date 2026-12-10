import glob, re, collections, statistics as st, os
tot = collections.defaultdict(list)   # type -> list of share of P per route
ns = collections.defaultdict(float); cnt = collections.Counter()
chainsh = collections.defaultdict(float)
routes = 0; Psum = 0
perk = {}
for f in glob.glob('' + (__import__('sys').argv[1] if len(__import__('sys').argv) > 1 else '/tmp/bot/runs/rwcand') + '/*.cyc'):
    txt = open(f).read().splitlines()
    m = re.search(r'P=(\d+)', txt[0]) if txt else None
    if not m: continue
    mt = [re.search(r"= (\d+)$", l) for l in txt if l.strip().startswith("TOTAL")]
    if not mt or not mt[0]: continue
    P = int(mt[0].group(1)); routes += 1; Psum += P
    share = collections.Counter()
    for l in txt[1:]:
        mm = re.match(r'\s+(\S+)\s+chain\s+(\d+)\s+\(\s*\d+ el\)\s+inter-wire\s+(\d+)\s+other\s+(\d+)', l)
        if not mm: continue
        n, c, w, o = mm.group(1), int(mm.group(2)), int(mm.group(3)), int(mm.group(4))
        if n.startswith('ulink') or 'link' in n.split('_')[-1]: t = 'link'
        else:
            t = re.sub(r'^u', '', n); t = re.sub(r'\d+.*$', '', t)
        share[t] += c + w + o; chainsh[t] += c
    for t, v in share.items():
        tot[t].append(v / P); ns[t] += v; cnt[t] += 1
    perk[os.path.basename(f)[:-4]] = (P, share)
print(f"routes {routes}")
print("type  routes_with_it  mean_share_when_present  total_ns_all_routes  share_of_all_P  chain_part")
for t in sorted(ns, key=lambda t: -ns[t])[:20]:
    print(f"{t:22s} {cnt[t]:4d}  {st.mean(tot[t]):.3f}  {ns[t]/1000:9.0f}  {ns[t]/Psum:.3f}  {chainsh[t]/max(ns[t],1):.2f}")
