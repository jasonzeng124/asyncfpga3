# Rule A: the request is the last thing its cell emits (tighten's A, corner_audit's A' and A'm)

Code: cells/verify/tighten.py (T), research/tools/corner_audit.py (CA), tree HEAD e1a3615e58. Flow configuration only
(CONVENTIONS.md). Graph terms (G, E(u), S = stops, back, Timing, walk, reaches, cell_boundary, req_guard, chains,
find_chains, chain_endpoints, is_output, pin_split, routed_graph) are defined in 10_graph.md; skew.walk's level walk in
30_skew_arb.md. This part says what rule A computes from them.

## A.0 Common definitions

- inst(p) = pin_split(p)[0] = p up to its last "/" (T:322). "x under P" := inst(x) startswith P + "." (strictly below
  P: inst(x) == P is NOT under P). For a tuple R of prefixes, "inside R" := inst == r or inst startswith r + "." for
  some r in R (CA:519 lambda `inside`).
- Guard (the flow's, patched by CA.worker, CA:270): g(t) = max(int(0.03 * t), 50) + SLACK, SLACK = 0 (T:156; tighten is
  never passed --slack by corner_audit). int() truncates the double product. CHECKED: int(0.03 * t) == (3 * t) // 100
  for every integer t in [0, 2 000 000] (python3, 12-22), so a port may use integer arithmetic on that range (arrivals
  are ints; negative t does not occur: arrivals are sums of non-negative arc weights -- UNSURE if a corner SDF can carry
  a negative arc; 10_graph.md says).
- Const drivers: is_const(p) := inst(p) in {"$PACKER_GND_DRV", "$PACKER_VCC_DRV"} (T:919-923). In the flow,
  T.cell_boundary is wrapped so its result drops const pins: srcs := {s in cell_boundary(...) : not is_const(s)}
  (CA:328-330, spec["drop_const"] True). The result is a NEW Python set built by iterating the original set.
  ORDER HAZARD: srcs is a set of str; its iteration order (hash order with PYTHONHASHSEED=1 plus insertion history)
  decides ties in check / check_bundled (which source / pin is printed) but never a margin value.
- Request sites (T.request_sites, T:1099-1136), on graph G (tighten: the pruned parse; A': routed_graph):
  for inst in sorted({inst(u) : u in E} U {inst(v) : (v, w) in E(u)}) with inst endswith ".uor":
    parent = inst[:-4]; or_out = first u in E-key order with inst(u) == inst and is_output(u); none -> no site.
    base = first b in chains-key order with b.rpartition(".")[0] == parent (ORDER HAZARD: chains' key order is the
    iteration order of a set of pins in find_chains, T:1078-1088; matters only if a parent has 2+ chains whose base is
    parent + "." + name).
    if base: (head, tail) = chain_endpoints(G, back, chains[base]) (head = first pin of back-key order with inst ==
    links[0] and not output; tail = first pin of E-key order with inst == links[-1] and output, T:1091-1096); if both
    exist -> site (parent, head, tail, links = chains[base]).
    otherwise -> site (parent, head', or_out, []) with head' = the first pin of back-key order whose instance is the
    ".uor" instance itself and that is not an output (an input pin of the OR), else or_out (T:1132-1135).
  Sites come out in sorted(parent + ".uor") order. n = len(links).
- Peers of a site (T.site_peers, T:867-885; CA's A' recomputes the same set inline, CA:458-466, plus the join filter):
    downstream(parent, tail) = D1 U {p in reaches(G, tail, S) : p in S}, where D1 = DFS from tail over E following only
      arcs into pins with inst == parent or under parent, not expanding pins in S (tail itself is in D1)
      (T.downstream_of, T:844-864; BD_PEERS_CELL=1).
    upstream(head) = {p in E-keys : is_output(p) and head in reaches(G, p, S)}    (reaches includes its start pin and
      the stops it touches, expands no stop except the start: T:803-813).
    peers = sorted({p in E-keys : is_output(p), p under parent, inst(p) not in links, p not in downstream,
                    p not in upstream})                                                  (tighten A)
    A' adds: and not (inst(p) startswith parent + ".ujoin.")                             (CA:463-466)
  sorted() = Python str order (code-point lexicographic).
  COST: upstream() as written is one reaches() per output pin of the WHOLE graph per site: O(sites x V x reach). A
  port computes it as ONE backward reachability from head over reversed arcs that does not pass through stops
  (p is upstream iff head is reachable from p without expanding a stop other than p itself): O(V+E) per site, and
  only outputs under parent are ever tested, so restrict to those.

## A.1 tighten's rule A row (section "A." of tighten.log; T:1994-2120)

> TARGET (60.3): under corner sign-off the request (early) walks take MIN weights and the data (late) walks MAX, at each of two corners.

Inputs: G = tighten's graph (corner SDF parse, chain arcs scaled in a forked run, false arcs pruned: 10_graph.md),
back, S = storage_nodes(G), timing = Timing(G, S), chains = find_chains(G).
  hop = median_hop(G) (T:1439: sorted positive arc weights, element [len // 2]; 1 if none).
  link_ps = chain_link_costs(timing.early_edges, chains) (T:1446: {base: float mean of the n-1 cheapest link steps}).
For each site (parent, head, tail, links) in sites order:
 1. peers = site_peers(...) (A.0). If empty: print "nothing inside ... to wait for"; no constraint row.
 2. ups = upstream_bd_links(cell_boundary(G, back, S, parent))  -- sorted tuple of the distinct group(1) of
    RE_UPSTREAM_BD_LINK = ^(.*?)\.(?:ctl\.(?:u\.u|ub|ua|uld|ult)|lat\.(?:pair\[\d+\]|odd)\.u\$LUT[56])$ over
    inst(s) of the boundary pins (T:1139-1191).
    region = (parent,) + ups ; srcs = cell_boundary(G, back, S, region) minus const pins (A.0);
    confine = region if ups else parent.
 3. res = check(timing, srcs, peers, tail, g, confine)                                   (T:992-1010)
      for s in srcs (set order): E_s = timing.early(s, confine); L_s = timing.late(s, confine);
        if tail not in E_s: next s.  t_e = E_s[tail].
        for p in peers (sorted): if p in L_s: t_l = L_s[p]; gg = g(t_l); m = t_e - t_l - gg;
          keep (m, gg, t_e, t_l, p, s) if m < current min (strict: the first minimum in (srcs order, peers order) wins).
    pairing = "common source".
    If res is None: res = check_bundled(...) (T:1013-1075):
      t_e = min over s in srcs (set order) of early(s, confine)[tail] where present; e_src = the FIRST s attaining it
      (strict <). None if no s reaches tail.
      then over s in srcs, p in peers with p in late(s, confine): m = t_e - t_l - g(t_l); strict min ->
      (m, gg, t_e, t_l, p, e_src, s_late).  pairing = "bundled channel".
    If still None: print "nothing outside ... reaches its request -- not audited"; no row.
 4. lag = upstream_data_lag(timing, back, confine, ups, srcs) if bundled else 0 (T:1194-1254):
      for each link in ups (sorted), each latch pin q in srcs (set order) with inst(q) under link and the part after
      the LAST occurrence of link + "." matching RE_LATCH_STOP ^(?:.*\.)?lat\.(?:pair\[\d+\]|odd)\.u\$LUT[56]$:
        controllers(q) = {x in back[i] : i an input pin (not is_output) of inst(q) in G-key order, x in S, inst(x)
          under link, ".lat." not in inst(x)}  U  {b-node of link' : x in back[i], inst(x) endswith ".ctl.ult",
          link' = inst(x)[:-8], b-node = first output pin of instance link' + ".ctl.ub" in G-key order}
        lag = max(lag, timing.late(ctl, confine)[q]) over ctl in controllers(q) that reach q.
      (prints WARNING lines when none: they go into tighten.log text.)
    margin := m - lag ; t_l := t_l + lag (the printed guard stays gg, computed BEFORE the lag: g(t_l) of the raw t_l).
 5. chain_ps = early(s, parent)[tail] - early(s, parent)[head] if both present, else None (s = res[5], i.e. the
    common source or the early source e_src).
 6. Recommendation (printed only; corner_audit never sizes from it): base = first chain b with b.rpartition(".")[0] ==
    parent (if n); legacy = chain_ps / n if chain_ps and n else hop; (want, per, how) = line_links(n, margin,
    link_ps.get(base), list(link_ps.values()), legacy) (T:1496-1546; margin >= 0: want = max(0, n - int(margin // per));
    else want = n + ceil(-margin / per); per is a float, // is float floor division).
    verdict: want > n "PAD to {want} -- VIOLATION" ; want == 0 "0 links -- the request already trails without help";
    want < n "tighten to {want}"; else "already exact".
 7. Printed row (the one corner_audit parses; T:2088-2090):
      f"  {parent:<22} {n:>2} links {shown:>9}   req {t_e:>5}  peak {t_l:>5}  guard {gg:>4}  margin {margin:>6}   {verdict}"
    shown = f"{chain_ps} ps" or "-". Then the lines "latest peer: ...", "priced at {per:.0f} ps/link ({how})" (if
    want != n; .0f rounds half-even on the binary double), "upstream link data lag: ..." (if lag), the pairing lines,
    "paired through upstream link(s) ..." (if ups). Chains not audited get "not an outgoing request" lines (T:2122-2127).
 corner_audit (parse_logs, CA:941-971): in section A, every line starting with two spaces that contains
 "margin\s+(-?\d+)" gives constraint key "A " + first token (= parent; a duplicate key gets " #2", " #3", ...),
 rule "A", margin = that int, knob = parent. Only the row line matches (the continuation lines have no "margin N").

COST (per run): one early() and one late() Timing walk per (source s in srcs, confine) -- confined single-source
shortest / longest walks (10_graph.md; the longest walk re-expands pins, ~8x on horner x8), then |srcs| x |peers|
lookups. No path enumeration. Sources per site = the region's boundary pins (tens to hundreds).
Algorithmic options for the port (margins only; see the caveat):
- check_bundled needs min_s early(s)[tail] and, per peer p, max_s late(s)[p] (margin = t_e - t_l - g(t_l) strictly
  decreases in t_l, so the worst source for p is the one with the largest t_l). Both are ONE multi-source pass each,
  seeded at 0 from every s in srcs, PROVIDED a source that is a stop is expanded only from its own seed (a
  single-source walk from s0 stops at s1 in S; a naive multi-source pass would expand s1 again with s0's label).
- check() (common source) is a min over s of a pair (early(s)[tail], late(s)[p]) from the SAME s: not separable; one
  early + one late pass per source, as today, but each pass can be one backward pass from tail (early) and the late
  tables restricted to the peers.
CAVEAT: the source / pin printed (first strict minimum in srcs SET order, then sorted peers) reaches tighten.log and
verify.txt text (the "latest peer" / "paired by common source" lines), never a margin, key, knob or size. A port that
reproduces the logs byte for byte must reproduce Python's set iteration order of srcs (hash of str with
PYTHONHASHSEED=1 + insertion history); one that reproduces proposals and constraint rows need not.

## A.2 corner_audit's A' and A'm (CA.rule_a_from_link, CA:400-545; added rows "A' parent" / "A'm parent")

Run in every worker run after tighten / skew / arb_fork (spec["rule_a_link"] True, CA:362-374). Graph:
(G', back', S') = T.routed_graph(sdf) (10_graph.md; the same corner SDF, scaled chains, false arcs cut).
BD_SKEW_AND_JOIN=1: skew.AND_NODES := {o in S' : RE_CTREE_C.search(o)} (CA:411-412; 30_skew_arb.md).
timing' = Timing(G', S'); (binc, srcs_of, feed) = incoming arcs per pin in G' order, feed = {(o, i) : o in S', (i, w)
in binc[o], o in srcs_of[i]} (CA:555-566); early_edges = G' minus fastfall_side_arcs(G') (CA:569-575).
W_early(c) = skew.walk(early_edges, S', binc, feed, c, longest=False)[0]; W_late(c, term) = skew.walk(G', S', binc,
feed, c, longest=True, term)[0]: lists of level tables, level k = arrivals after crossing k storage nodes
(30_skew_arb.md). at(levels, p) = (levels[k][p], k) for the SMALLEST k with p in levels[k], else None (CA:441-445).

For each site of request_sites(G', back', find_chains(G')) (A.0), in that order:
 1. peers = sorted A'-peer set (A.0, with the ".ujoin." filter). Empty -> no row.
 2. bnd = cell_boundary(G', back', S', parent) minus consts; ups0 = upstream_bd_links(bnd);
    odd = {m.group(1) : q in bnd, m = re.match(r"^(.*?)\.lat\.odd\.u$", inst(q))}; ups = tuple(sorted(set(ups0) | odd))
    (CA_ODD_LINKS unset). region = (parent,) + ups; srcs = cell_boundary(G', back', S', region) minus consts.
 3. Common-source gate (CA:473-489): the code tests `not ups or check(timing', srcs, peers, tail, g, confine=region)
    is not None` (check is not called when ups is empty).
    If that is TRUE:
       unc = [p in peers (sorted) : NOT exists s in srcs with p in late(s, region) and tail in early(s, region)]
             when ups is non-empty (CA_MUX_PEERS unset); unc = [] when ups is empty.
       unc empty -> no A' row (tighten's A is exact here; in particular a cell with no upstream link never has an A').
       else peers := unc; partial := True (the row will be "A'm").
    If FALSE (ups non-empty and no common source at all): partial = False, peers unchanged (the row will be "A'").
 4. Foreign-source refusal (CA:516-526): inside := inside region (A.0). For s in srcs (set order; any() short-circuits,
    result order-free): s is foreign iff not inside(s) and not is_const(s) and some p in peers is in late(s, region)
    and (s in S' or some x in starts_reaching(back', s, S') is not inside). Any foreign s -> no row.
    starts_reaching(back, pin, S, limit=20000) (T:926-941): DFS backwards from pin over back sets skipping const
    sources; a pin with no sources is a start; a source in S is a start (not expanded); stops when |seen| >= 20000
    (a LIMIT that truncates the search: port it exactly, including the DFS order = back[p] set iteration order and
    list-pop LIFO -- ORDER HAZARD: which pins are seen before the limit depends on set order; only matters on cones
    of > 20000 pins).
 5. lap (BD_PEERS_CELL=1, CA:533-537): if some peer is in reaches(G', tail, S'): lap = base(links[0]) + "." if links
    else inst(tail) + "/" (base(x) = RE_LINK ^(?P<base>.+)\.chain\.g\[(?P<i>\d+)\]\.u$ group base); else lap = None.
    The late walk W_late(c, lap) does not leave pins whose name starts with lap (skew.walk's term: 30_skew_arb.md).
 6. Launches (CA:538-555): for link in ups (sorted), for c in (link + ".ctl.u.u/O6", link + ".ctl.ub/O6"), c in S':
      wf = W_early(c); wt = W_late(c, lap); r = at(wf, tail) -> (t_r, k_r) or skip;
      ds = [(at(wt[: k_r + 2], p), p) for p in peers]  (levels 0 .. k_r + 1 only), drop None; empty -> skip;
      ((t_d, k_d), peer) = max(ds)  (Python tuple order: largest t_d, then largest k_d, then largest pin string);
      gg = g(t_d); m = t_r - t_d - gg; keep the strict minimum m over launches (first launch wins ties).
    None kept -> no row.
 7. Row: {"rule": "A", "margin": int(m), "knob": parent, text =
      "%s%s %d links  from %s: req %d (%dx)  data %d (%dx, %s)  guard %d  margin %d" % (parent,
      " [peers no common source reaches: %d]" % len(peers) if partial else "", n, c, t_r, k_r, t_d, k_d, inst(peer), gg, m)}
    Key: "A'm " + parent if partial (an ADDED constraint; tighten's "A parent" row unchanged) else "A' " + parent, and
    then tighten's "A parent" row (if present) gets rule "a" (reported, not sized) (CA:362-370).
COST: per site with an upstream link: up to 2 x |ups| launches, each one early + one late level walk from a C node
(unconfined, crossing storage: the level walks of 30_skew_arb.md), plus the check() of A.1 on G' (region-confined)
and |srcs| late/early lookups for unc and foreign. Level walks from the same C node are shared by every site fed by
that link (memoized by launch in CA_FAST): per corner, one early and one late level walk per upstream-link C node,
then O(|peers|) lookups per site. No path enumeration.
