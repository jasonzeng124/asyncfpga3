# Rule A'j: the operator's data at its captures (CA_JOINAWARE=1, CA_BENCHCAP=1), rows "A'j parent" (rule A or j)

Code: research/tools/corner_audit.py (CA) rule_a_joined (CA:675-923) and walk_floor (CA:598-672), HEAD e1a3615e58.
Prerequisite: 40_ruleA.md (A.0 definitions, A' rows). Runs in every worker run after A' (CA:375-385), on
aprime = {parent: margin of row "A' parent"} (keys starting "A' " only: A'm rows are NOT in aprime).

## Aj.1 Inputs (per run)
(G, back, S) = routed_graph(sdf); celltype = parse_sdf(sdf)[1] (instance -> SDF CELLTYPE);
and_nodes = {o in S : skew.RE_CTREE_C.search(o)} (always, independent of BD_SKEW_AND_JOIN; 30_skew_arb.md has the regex);
(binc, srcs_of, feed) as A.2; early_edges = G minus fastfall_side_arcs(G); chains = find_chains(G);
jcells = canon_routed_cells(cells of the routed JSON beside the SDF) (10_graph.md);
en_of[inst] = U over c in S with inst(c) NOT matching RE_BD_LATCH of {dst : (dst, _) in latch_enables(G, c), inst(dst) ==
  inst}  (RE_BD_LATCH = \.(?:lat|ucap)\.(?:pair\[\d+\]|odd)\.u(?:\$LUT[56])?$, T:1257; latch_enables: 10_graph.md /
  20_tighten_rules.md rule H);
sel_req[q] = (rq, kind + " " + par) for (kind, par, reqs, sels) in T.select_consumers(jpath) (in its order), q in sels,
  rq = [r in reqs : inst(r) == inst(q)] non-empty (a later entry for the same q overwrites);
clk_of[n] = the single CK bit of each SLICE_FFX cell n whose CK net bit is an output bit of a cell of type BUFG*;
req_pin[c] = c_inputs(c)[0] for c in S matching RE_LINK_C = \.ctl\.u\.u/O6$ when that pin exists;
  c_inputs(node) = (inst + "/" + P["I0"], inst + "/" + P["I1"]) with P = T.orig_ports(jcells[inst]) (logical LUT input ->
  physical pin; None where missing) (CA:739-742).
hs_sources(pin) = sorted(s in starts_reaching(back, pin, S) : s in S and inst(s) not matching RE_BD_LATCH) (CA:746-748).
out_arc(pin, worst) = max (worst) / min of {w : (d, w) in E(pin), is_output(d), inst(d) == inst(pin)}, 0 if none.
short(n) = (inst(n) if "/" in n else last space-separated token of n) with everything up to and including the first
  ".udut." removed when present (text only).

## Aj.2 walk_floor (CA:598-672): the level walk used here (C version in _walkc.c gives the same tables)
wk(L, longest, floor=None, ro=True) = walk_floor(G if longest else early_edges, S, binc, feed, L, longest, and_nodes,
floor, req_only = req_pin if ro else None) -> (levels, preds). Python loop (the specification):
  seeds = {L: 0}, seed_pred = {L: None}; for lvl in 0..K (K = skew.K, 30_skew_arb.md):
    tab = copy(seeds); pred = copy(seed_pred); seeded = keys(seeds); frontier = list(seeds) (insertion order)
    repeat while frontier non-empty (at most |G|+1 rounds, else CombinationalCycle):
      nxt = []; for pn in frontier (in order): tv = tab[pn] (value AT PROCESSING TIME);
        for (d, w) in E(pn) (in order): skip if (pn, d) in feed or d in seeded;
          if d not in tab or better(tv + w, tab[d]) (better = > for longest, < for earliest; strict):
            tab[d] = tv + w; pred[d] = (lvl, pn); if d not in S: nxt.append(d)   (duplicates allowed)
      frontier = nxt
    levels.append(tab); preds.append(pred)
    next seeds: for o in S (SET ORDER -- ORDER HAZARD: the order of next level's frontier and dict insertion; it can
    change pred tie-breaks, hence path_to results below, never an arrival value), o != L:
      if not longest and o in and_nodes:  best = the (v, ip) with the LARGEST v = tab[ip] + arc over (ip, arc) in
        binc[o] (binc order, strict >: first max wins) with (o, ip) not in feed and ip in tab; if any:
        seeds[o] = max(v, floor.get(o, v)); seed_pred[o] = (lvl, ip)          [AND node: fires on its LAST input]
      else: over (ip, arc) in binc[o] with (o, ip) not in feed, ip in tab, and (longest or o not in req_only or
        ip == req_only[o]): seeds[o] = better of tab[ip] + arc (first wins ties); seed_pred[o] = (lvl, ip)
    stop when no seeds.
  Arrival VALUES are path optima (label-correcting converges; no cycle without a stop, stops are not expanded).
  at(levels, p, maxl=None) = (levels[k][p], k) for the smallest k (< maxl when given) with p in levels[k].
  path(pred, lvl, pin) = [n for (_, n) in skew.path_to(pred, lvl, pin) or []] (30_skew_arb.md: the predecessor chain).

## Aj.3 Per site: for each request site (A.0, on G) whose parent is in aprime, in request_sites order
1. inside = [p in G-key order : is_output(p), p under parent]; downstream, upstream as A.0 (upstream tested on inside
   only); peers = sorted(p in inside : inst(p) not in links, p not in downstream, p not in upstream, inst(p) not under
   parent + ".ujoin.")  (= A' peers).
2. BD_PEERS_CELL: envd = #{p in peers : p in reaches(G, tail, S)}; envd > 0 -> row "j" (below, text (a)).
3. The data cone (CA:775-808): DFS (stack, LIFO) from peers over G; seen starts = set(peers). For each newly seen d:
   a. d in sel_req -> caps[d] = (rq, "select", label); not expanded.
   b. d an input pin (not is_output) with no out-arc: if inst(d) in clk_of and port(d) in {"D", "CE"} and
      entries(clk_of[inst(d)]) non-empty -> caps[d] = (entries(clk), "clocked", inst(d)); clocked += 1.
      else if celltype[inst(d)] not in {SLICE_LUTX, CARRY4, SELMUX2_1} -> odd += {d}. Not expanded.
      entries(clk) = sorted(q in reaches(G, tail, S) : not is_output(q), clk_of.get(inst(q)) == clk).
   c. d an input pin with an out-arc to a stop: if inst(d) matches RE_BD_LATCH, en_of[inst(d)] non-empty and d not in
      it -> caps[d] = (sorted(en_of[inst(d)]), "latch", inst(d)); elif inst(d) under parent and some (o, _) in E(d)
      with o in S and head in reaches(G, o, S) -> ownjoin += 1 (CA_BENCHCAP_OWNJOIN default on); else odd += {d}.
      Not expanded.
   d. otherwise expanded if d not in S.
   The classification is per pin, so caps / odd do not depend on the DFS order.
4. bnd = cell_boundary(G, back, S, parent) minus consts; ups = set(upstream_bd_links(bnd)) U {odd 1-bit links as A'};
   srcs = [c for link in sorted(ups) for c in (link + ".ctl.u.u/O6", link + ".ctl.ub/O6") if c in S]  (a LIST).
5. reach_tail = reaches(G, tail, S); rs = sorted(reach_tail & S); J = rs[0] if len(rs) == 1 and rs[0] in and_nodes
   else None  (the operator's request reaches exactly one storage node, a C-tree join).
6. For each launch L in srcs (order):
   lo = wk(L, True)[0]; dat = {p: at(lo, p, 3) for p in caps if it is not None}  (data within levels 0..2); empty -> next L.
   Join credit (only if J): (rq, ck) = c_inputs(L); anc = hs_sources(rq) if rq else []; ack = hs_sources(ck) if ck else [].
     floor = {}, ctext = "", l_cred = 0. For (ip, arc) in binc[J] (order), skipping (J, ip) in feed, ip in reach_tail,
     or anc empty or ack empty:
       for L0 in anc + ack (list concatenation; anc first):
         (e2, e2p) = wk(L0, False, None, ro = (L0 in anc)); ri = at(e2, ip); rS = at(wk(L0, True)[0], L);
         pp = path(e2p, ri.level, ip) if ri else []; ps = [n in pp : n in S, n != L0];
         lc = [i : RE_LINK_C.search(pp[i]) and pp[i] != L0];
         INVALID (abandon this ip: no credit from it) if ri is None or rS is None or rS.level != 0 or L in ps or some
           n in ps is neither in and_nodes nor a link C node or len(lc) > 1 or (lc non-empty and (lc[0] == 0 or
           pp[lc[0] - 1] != c_inputs(pp[lc[0]])[0 if L0 in anc else 1])).
         cands += (ri.t - rS.t, L0, ri.level, " > ".join(short(n) for n in ps), rS.t)
       if all valid and cands: c = min(cands) (tuple order); if c[0] + arc > floor.get(J, -inf):
         floor[J] = c[0] + arc; l_cred = c[4]; ctext = "join %s: sibling from %s credited %+d ps (worst of %d launches:
         %s > %s)" % (short(J), ",".join(sorted(short(q) for q in srcs_of[ip])[:2]), c[0], len(cands), short(c[1]), c[3]).
   (ea, eap) = wk(L, False); (ef, efp) = wk(L, False, floor) if floor else (ea, eap).
   For (p, (t_d, k_d)) in sorted(dat.items()):
     (evs, kind, label) = caps[p]; a_d = out_arc(p, worst=True) if kind == "latch" else 0.
     For (tag, tabs, preds) in (("cred", ef, efp), ("own", ea, eap)):
       best = the (r.t + a_e, r.level, e) with the SMALLEST first component over e in evs (in evs order, strict <),
         r = at(tabs, e) not None, a_e = out_arc(e, worst=False) if latch, 19000 (CA_BENCHCAP_PS) if clocked, else 0.
       pe = path(preds, best.level, best.e); if best is None or tail not in pe: p becomes odd (odd += {p}); skip p.
     (t_e, k_e, e), pe = cred result; t_o = own result's time.
     g_o = g(t_d + a_d); gg = g(t_d + a_d + t_e + 2 * l_cred) if t_e > t_o else g_o   (g as A.0)
     m = t_e - (t_d + a_d) - gg ; m_own = t_o - (t_d + a_d) - g_o
     keep the strict minimum m over (L, p) (first wins) with its fields.
7. Row (CA:893-916):
   (a) odd non-empty or no minimum: {"rule": "j", "margin": aprime[parent], "knob": None, sized False, text
       "%s joined: not applied, keeps A': %s%s"} (why: "its data reaches %d input(s) that are not a latch's data or a
       select (%s)" with the first 3 of sorted(short(q) + "/" + port) -- or "no capture of its data from its upstream
       links (%d capture pin(s) in its cone, none reached from %s within 2 crossings)"; the bench suffix when
       clocked or ownjoin > 0). Rule "j" is not sized (SIZED_RULES = "AEFHIKLBC", CA:193).
   (b) else {"rule": "A", "margin": int(m), sized True, "knob": parent if (ctext == "" or m_own == m) else None, text
       "%s %d links joined: %d capture(s); worst %s %s  launch %s: data %d (%dx: %s) at %s  capture %d (%dx: %s) at
       %s%s  guard %d  margin %d  (own-request bound %d)%s"}. Then row "A' parent" becomes rule "a" (CA:383-384).
   Key "A'j " + parent.
NOTE: in 6, a p that fails "tail in pe" is added to odd, so ONE such capture turns the whole site into a "j" row.

COST: per site: one cone DFS O(V+E); per launch L (2 x |ups|, shared across sites fed by the same link): one late and
one early level walk; with a join credit, per sibling input ip: one early + one late level walk per L0 in anc + ack
(shared by L0 across sites) and one predecessor path per L0 (linear in path length); one extra early walk with the
floor per (L, floor) -- not shareable (the floor value is per site). Path work is predecessor-chain following, not
enumeration. A port: precompute per corner the early / late level walks of every link C node and every hs_source
once; only the floored early walks are per site.
