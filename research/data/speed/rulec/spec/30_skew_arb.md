# 30 -- rule E (cells/verify/skew.py) and rule J (cells/verify/arb_fork.py)

Flow configuration (CONVENTIONS): skew is imported by corner_audit's worker with `sys.argv = [prog, SDF]` (no flags;
research/tools/corner_audit.py:227-228), so every argv knob is at its default; env: BD_SKEW_AND_JOIN=1,
BD_SKEW_STEER_SELF=1, BD_SKEW_MUXN=1, BD_SKEW_E_JOIN unset. corner_audit then sets `skew.GUARD_LO, skew.GUARD_HI =
0.90, 1.10` and the same on arb_fork (research/tools/corner_audit.py:273-274), `skew.VERBOSE = True`
(research/tools/corner_audit.py:275), and runs `skew.main()` after `T.main()` in the same process, stdout+stderr captured
into `skew_log` (research/tools/corner_audit.py:348-354), then `arb_fork.main([sdf])` into `arb_log`
(research/tools/corner_audit.py:355-368), then `parse_logs` (research/tools/corner_audit.py:369).

Knobs not in the flow (one line each):
- `--osc` arc exclusion: not in the flow (OSC=[]; skew.py:134-138, 846-860).
- `--slack`: not in the flow (SLACK=0; skew.py:145-149).
- `--own-gate-laps-off-strict`: not in the flow (STRICT_LAPS=False; skew.py:155-157).
- `BD_SKEW_GATE_LAPS_OFF`: unset or "1" passes, anything else exits at import (skew.py:176-178). GATE_LAPS_OFF=True always (skew.py:173).
- `--e-join` / BD_SKEW_E_JOIN: not in the flow (E_JOIN=False; skew.py:199-202); e_join_credit / e_join_chains / ej_* (skew.py:655-716, 1041-1213, 1408-1414) are never called; `jn`, `wjn` stay None.
- `BD_SKEW_E_JOIN_DEBUG`: not in the flow (skew.py:203).
- `--select-pads`: not in the flow (PADS=None; skew.py:213-216, 1622-1625).
- walk() `floor` / `fhit`: E_JOIN only (skew.py:417-421, 576-578); None in the flow.
- walk() `_resume`: CA_FAST only (skew.py:471-477): levels 0..n-1 handed back as computed; exact, no result change.
- `_WALKC` (cells/verify/_walkc.c): the same loop compiled, "same arcs in the same order, so the same tables,
  predecessors and seeds" (skew.py:454-460; cells/verify/_walkc.c:1-16); returns None (then the Python loop runs) when it
  cannot represent the input or exceeds `cap`. Spec = the Python loop. _walkc.c:884-1001 is a usable C reference.
- CA_TRIM: no branch in skew.py / arb_fork.py; it only changes the graph via corner_audit's false_arcs wrapper
  (research/tools/corner_audit.py:248-271).

## 0. Inputs and the graph

- SDF = argv[1] = the corner SDF path (skew.py:217-220, 224). jpath = SDF.with_name(SDF.stem + "_routed.json")
  (cells/verify/tighten.py:1654-1655, returned by false_arcs).
- `edges, celltype, n_io, n_ic = T.parse_sdf(SDF)` (skew.py:826). In the flow T.parse_sdf is corner_audit's wrapper:
  chain arcs scaled `w = int(round(w * f))` (round half-even) per spec['scale'] (research/tools/corner_audit.py:279-314).
  E(u) = edges[u], ordered list of (v, w), w int >= 0 (regexes take `\d+`: cells/verify/tighten.py:309, 314).
  `edges` is a defaultdict(list) (cells/verify/tighten.py:483): key order = first appearance of the src pin in the parse.
- false arcs: `dead, jpath = T.false_arcs(edges)`; if dead: prune in place, keeping each list's order and every key
  (cells/verify/tighten.py:1571-1578); if `|T.storage_nodes(edges)|` changed -> stderr "ABORT: pruning removed a feedback
  loop", return 2 (skew.py:833-840).
- `sites = T.select_consumers(jpath)`; None (no JSON) -> stderr message, return 2 (skew.py:862-866).
- S = `stops = T.storage_nodes(edges)` (skew.py:868): the SET of output pins with an arc to an input pin of their own
  instance (cells/verify/tighten.py:568-580). **ORDER HAZARD**: S's iteration order (CPython 3.12 str-hash set order,
  PYTHONHASHSEED=1, built in edges order) is read by walk() (§1.4).
- AND = AND_NODES = {o in S : RE_CTREE_C.search(o)}, RE_CTREE_C = `\.g[234]\.u\.u/O[56]$` (skew.py:243-245, 869-873).
  Membership only.
- side = `T.fastfall_side_arcs(edges)` (set of (src, dst); cells/verify/tighten.py:378-386, 327-361);
  `early_edges = {src: [(d, w) in E(src) order if (src, d) not in side] for src in edges order}` (skew.py:352-356, 874-875).
- `_incoming(edges, stops)` (skew.py:338-349, 882):
  - binc[d] = list of (s, w), appended iterating edges keys in order, then each E(s) in order (so binc order = parse
    order of the arcs into d). binc is built from the FULL pruned graph, not early_edges.
  - srcs_of[d] = set of s (membership/size only; order never read).
  - feed = {(o, ip) : o in S, (ip, _) in binc[o], o in srcs_of[ip]} -- a storage node's own feedback input. Membership only.
- Request graph (lap cut, skew.py:804-811, 994): sel_pins = {c[4] for c in checks if c[0] == "bd_steer"};
  `req_edges = {p: a for p, a in early_edges.items() if p not in sel_pins}` (key dropped: such a pin is reached, never
  expanded). bd_mux / bdc_muxn select pins keep their arcs.
- `fwd(x, longest, term)` = walk(edges if longest else req_edges, S, binc, feed, x, longest, term) (skew.py:884-889).

## 1. walk(Ew, S, binc, feed, x, longest, term) (skew.py:407-589)

Returns (out, pred_out): lists, one entry per crossing level k = 0..; out[k] = {pin: arrival (int ps rel. to x)},
pred_out[k] = {pin: (k', pin') or None}. better = `>` if longest else `<` (strict) (skew.py:422). K = 6 (skew.py:247).
cap = |keys(Ew)| + 1 (skew.py:461).

1. seeds = [(x, 0, None)] (ordered map pin -> (value, pred)) (skew.py:463).
2. For lvl = 0..K (skew.py:478):
   1. tab, pred := copies of seeds in seeds order; seeded := keys(seeds); frontier := keys(seeds) as a list; done := {}
      (skew.py:482-486).
   2. FIFO label-correcting passes while frontier non-empty (skew.py:487-541):
      - passes += 1; if passes > cap: raise CombinationalCycle(min(frontier) by str order) (skew.py:488-490).
      - nxt := []; for pn in frontier, in order: tv := tab[pn]; if done[pn] == tv: skip; done[pn] := tv
        (skew.py:492-496). For (d, w) in Ew.get(pn, []) in list order (skew.py:498):
        - skip if (pn, d) in feed (skew.py:499-500); skip if d in seeded (skew.py:516-517);
        - v := tv + w; if d not in tab or better(v, tab[d]): tab[d] := v (new keys appended), pred[d] := (lvl, pn);
          and if d not in S and not (term and d.startswith(term)): nxt.append(d) (duplicates allowed)
          (skew.py:518-540).
      - frontier := nxt.
      Note: tv is read at expansion time (Gauss-Seidel within a pass); a pin is appended to nxt on every strict
      improvement; `done` dedups by value. A stop, or a pin under `term`, is RECORDED (tab/pred) but never expanded.
   3. out.append(tab); pred_out.append(pred) (skew.py:542-543).
   4. Crossing seeds for level lvl+1 (skew.py:544-586): seeds := {}. For o in S **in S's iteration order** (the code
      visits only o with some input pin in tab, sorted by S-position: skew.py:327-335, 545-550; identical to visiting all
      of S in order, cells/verify/_walkc.c:963-966):
      - skip if o == x or (term and o.startswith(term)) (skew.py:551-552).
      - I(o) := [(ip, arc) in binc[o] order : (o, ip) not in feed and ip in tab].
      - if not longest and o in AND: if I(o) non-empty: seeds[o] := (max over I(o) of tab[ip] + arc,
        (lvl, the FIRST ip attaining it in binc order)) (strict `>`; skew.py:553-575). (floor: E_JOIN only, skew.py:576-578.)
      - else: seeds[o] := best (min if shortest, max if longest) of tab[ip] + arc over I(o), pred (lvl, first ip in binc
        order attaining it) (strict better; skew.py:580-586).
   5. if seeds empty: break (skew.py:587-588).
3. return (out, pred_out) (skew.py:589).

Properties a port must keep:
- A stop o is in out[lvl] at its in-level arrival (relaxed like any pin: OR, min/max) AND, if seeded, in out[lvl+1] at
  its seed value (AND nodes on the shortest walk: max of reached inputs). level_at reads the first.
- The launch x is never re-seeded (o == x) and never expanded after level 0 (x in S, or x seeded at 0).
- Arrival values are order-independent (unique shortest/longest values over the level DAG). **Predecessors are not**:
  on a tie (two distinct pn giving the same final tab[d]), pred[d] is whichever relaxation reached that value first in
  the FIFO sequence above, which depends on frontier order, hence on seeds order, hence on S's set order
  (**ORDER HAZARD**). Without a tie, pred[d] is the unique argbest in-neighbour (each expandable pin is expanded at its
  final value), so a port may use topological DP per level and fall back to exact FIFO emulation only when a tie occurs
  on a chain that is read (§3, §5).
- Seed tie-break is binc order (deterministic, no hazard).
- Level key sets (which pins appear at which level) are topology-only; values and preds depend on weights.
- Abort: only a positive-weight cycle of non-stop pins reachable inside a level on a longest walk can exceed cap
  (weights >= 0; strict improvement). The exception aborts all of rule E (§4.6).

`CombinationalCycle(Exception)` (skew.py:230-237): carries the min frontier pin; caught in one_check -> ("abort", launch,
pin) (skew.py:1349-1350), or swallowed in the steer-self branch (skew.py:1378-1379).

Index helpers (`_cache`, `_feed_srcs`, `_stop_index`, skew.py:311-335): memo only, no semantics.

## 2. Table readers (skew.py:749-801)

- level_at(levels, pin) = (levels[k][pin], k) for the FIRST k with pin in levels[k], else None (skew.py:749-756). i.e.
  the fewest-crossings level, not the best value over levels.
- level_get(levels, k, pin) = levels[k].get(pin) (skew.py:759-761); level_item = levels[k][pin] (skew.py:764-766).
- path_to(pred_out, k, node) (skew.py:769-801): chain = [(k, node)], follow p = pred_out[k'][n'] until None; if a
  (k', n') repeats -> return None (pointer cycle) (skew.py:794-795); return chain reversed (launch first). Length <=
  sum of table sizes; O(length).

## 3. back_reach(pin, srcs_of, feed, binc, S) (skew.py:719-746) -- topology only

seen := {pin: 0}; cur := {pin}. For k = 0..K: BFS backwards from cur over srcs_of without crossing storage: for each
pn, s in srcs_of[pn]: skip if (s, pn) in feed or s in seen; seen[s] := k; if s not in S continue BFS from s
(skew.py:725-736). Then cur := {ip : o in (this level's visited) ∩ S, (ip, _) in binc[o], (o, ip) not in feed, ip not in
seen}, seen[ip] := k + 1 (skew.py:737-743); stop if cur empty. Result values = minimal crossing count; order-independent.
Cost (c): O(V + E) per pin, no weights; reusable for every corner / line / round of one route (ca_fast memoizes it:
research/tools/ca_fast.py:721-722).

## 4. main() (skew.py:821-1645)

### 4.1 Select gates (checks) -- topology only, from the routed JSON

select_consumers(jpath) (cells/verify/tighten.py:1713-1779): cells = canon_routed_cells(first module's cells)
(cells/verify/tighten.py:1744-1745, 461-479). Group names matching `^(.*)\.(u(?:\$LUT\d+)?|uack|uj0|uj1)$` by parent,
tag with `$LUT\d+` stripped (cells/verify/tighten.py:1747-1756). For parent in sorted order:
- "u" and "uack" present -> ("bd_steer", parent, req = [cn/ports[I0]], sel = [cn/ports[I1]]) over the "u" cells in cells
  order, ports = orig_ports(cell) (X_ORIG_PORT_A<k> = "I<n>" -> "A<k>"; cells/verify/tighten.py:1693-1710).
- "uj0" and "uj1" -> ("bd_mux", parent, req = I1 (ctl_req) pins, sel = I2 (s) pins) over uj0 then uj1 cells.
- kept only if req and sel both non-empty (cells/verify/tighten.py:1758-1779).

checks (skew.py:971-980): per site, by_cell[inst(q)]["req"] = q for q in reqs, ["sel"] for sels (last wins); for cell in
sorted(by_cell): if both: checks.append((kind, parent, cell, req pin rp, sel pin sp)).

MUXN=1 (skew.py:985-991): `muxn_sites, notes = T.muxn_decode_sites(jpath) or ([], [])`
(cells/verify/tighten.py:1782-1885): parents p (sorted) with `p.uj<k>.u` for k = 0..n-1, n >= 3, `p.uor`, all `p.ua<k>.u`;
decode LUT of k = driver of uj<k>'s logical-I1 net; it must be a SLICE_LUTX in p with a recorded permutation whose
function is ONE minterm; req net = the single positive literal of sel[0]; per k: the request pin (exactly one pin on
req_net, positive in the minterm) and the index pins (others it depends on, `sorted()` by pin name) -> site
(p, decode cell, rp, [sp...]); any failure -> a note "<p> (bdc_muxn, n inputs): <why> -- its select decode is not
checked", no site. Each (rp, sp) -> checks.append(("bdc_muxn", p, f"{cell}|{port(sp)}", rp, sp)); muxn_pairs += 1.
checks order = select_consumers rows, then muxn rows (k order, index pins sorted).

### 4.2 (5) steer-self producers (STEER_SELF=1) (skew.py:896-908) -- topology only

ctree_nodes = AND set recomputed (same regex). outs_of[inst(q)] = [q in binc key order if T.is_output(q)].
For (p, head, tail, links) in T.request_sites(edges, srcs_of, T.find_chains(edges)) (cells/verify/tighten.py:1099-1133;
insts sorted): ins = {ip : q in outs_of[p + ".uor"], (ip, _) in binc[q], (q, ip) not in feed}; if |ins| == 1:
ops[p] = tail. UNSURE / **ORDER HAZARD**: request_sites picks a cell's chain by `next(b for b in chains if
b.rpartition(".")[0] == parent)` over find_chains' dict, whose order comes from a set of pins
(cells/verify/tighten.py:1078-1088, 1123); it changes `tail` only if a `.uor` parent owns two chain bases.

steer_self_site(rp, sp) (skew.py:910-934) -> (J, wj, P, via) or None:
- drv = srcs_of[rp] must have exactly 1 element J, J in ctree_nodes; wj = [w : (d, w) in early_edges[J], d == rp];
  srcs_of[sp] must have exactly 1 element, dinst = its instance; wj non-empty.
- P = longest p in ops with dinst.startswith(p + ".") (unique: equal-length prefixes are equal strings).
- P -> (J, min(wj), P, ops[P]); else RE_LATCH_OUT (`^(.*?)\.lat\.`, skew.py:93) matches dinst -> (J, min(wj), None,
  None); else None.

### 4.3 one_check(kind, parent, cell, rp, sp) (skew.py:1219-1428)

1. br = back_reach(rp), bs = back_reach(sp) (skew.py:1221).
2. cand = sorted([(bs[q], br[q], q) for q in both, q in S, not T.is_const(q)]) -- ascending (select crossings, request
   crossings, pin name); T.is_const: instance in {"$PACKER_GND_DRV", "$PACKER_VCC_DRV"} (skew.py:1231-1234;
   cells/verify/tighten.py:919-923). Deterministic.
3. launches = [q of cand[:4]]; names = set of cand pins. (3): k0 = cand[0][0]; for (ks, _, q) in cand while ks == k0:
   m = RE_LATCH_OUT.match(inst(q)); cnode = m.group(1) + ".ctl.u.u/O6"; if m and cnode in names and cnode not in
   launches: append cnode, added.add(m.group(1)) (skew.py:1285-1297). Topology only.
4. ss = steer_self_site(rp, sp) (skew.py:1330); own = parent + "." (skew.py:1333).
5. For launch X in launches order (skew.py:1336-1419):
   - lap = (kind == "bd_steer") (lap_launch with STRICT_LAPS off; skew.py:814-818, 1337-1338).
   - walks: (X, shortest, term = own if lap else None) and (X, longest, None), via an LRU cache (64 entries; memo only)
     keyed (X, longest, term) (skew.py:1006, 1339-1352). Both are computed before anything is read: a
     CombinationalCycle in either -> return ("abort", X, pin).
   - e = level_at(out_f, rp), l = level_at(out_t, sp); if either None: next launch (skew.py:1353-1356).
   - (5) steer-self, if ss and RE_LATCH_OUT matches inst(X) as mx and cn = mx.group(1) + ".ctl.u.u/O6" in S
     (skew.py:1358-1385): (J, wj, P, via) = ss; inside = (mx.group(1) + ".",) + ((P + ".",) if P); joins = {n in
     ctree_nodes : P and inst(n).startswith(P + ".ujoin.")}; walks (cn, shortest, None) on req_edges and (cn, longest,
     None) (cache; CombinationalCycle -> fl = None); fl = self_request_floor(ce_out, ce_pred, cl_out, J, X, ...):
     - lx = level_at(cl_out, X); None or lx[1] != 0 -> None (skew.py:621-623).
     - for (ip, arc) in binc[J] order, (J, ip) not in feed: r = level_at(ce_out, ip) (skip None); chain =
       path_to(ce_pred, r[1], ip) (skip None or len < 2); nodes = chain pins; skip if via and via not in nodes; reject
       if any n in nodes[1:-1] has an instance not starting with some prefix in inside, or n in S and not (n in joins
       and n != J); best := (r[0] + arc, ip, r[1], chain) if best None or r[0] + arc > best[0] (strict: first in binc
       order) (skew.py:627-649).
     - -> (best[0] - lx[0], lx[0], ip, r[1], chain) (skew.py:650-652).
     If fl and fl[0] + wj > e[0] (strict): e := (fl[0] + wj, fl[3] + 1); note := (J, ip, cn, fl[0] + lx0, lx0, chain +
     [(fl[3]+1, J), (fl[3]+1, rp)]) (skew.py:1380-1385). Then tc := -lx0; g := GL*(e0 - tc) - GH*(l0 - tc) (float);
     if worst None or g < worst.g (strict, first wins): worst := (g, e0 - l0, X, e0, e1, l0, l1, tc, note path);
     continue (skew.py:1386-1394). tc is NOT clamped here.
   - otherwise (skew.py:1404-1419): tc := min(divergence(...), e0, l0) where divergence (skew.py:938-959): pr =
     path_to(pred_f, e1, rp), ps = path_to(pred_t, l1, sp); either None -> 0; n = length of the longest common prefix
     of pr and ps as (level, pin) tuples; n == 0 -> 0; else out_f[pr[n-1].level][pr[n-1].pin] (read from the
     SHORTEST walk's table). g := GL*(e0 - tc) - GH*(l0 - tc) (float, not truncated). If worst None or g < worst.g:
     worst := (g, e0 - l0, X, e0, e1, l0, l1, tc, path_to(pred_f, e1, rp) or []).
6. worst None -> ("orphan") (skew.py:1420-1421); else row (raw = e0 - l0, kind, parent, cell, rp, sp, X, t_req = e0,
   k_req = e1, t_sel = l0, k_sel = l1, t_c = tc, req_path) (skew.py:1422-1428); note (if binding) goes to
   floored[(parent, cell)].

GL, GH = GUARD_LO, GUARD_HI = 0.90, 1.10 (float('0.90'), float('1.10')) in the flow; module defaults 0.772/1.155
(skew.py:303-304) are overwritten (research/tools/corner_audit.py:273).

### 4.4 Gate loop and rows (skew.py:1430-1490)

- Gates in checks order; first "abort" -> print the ABORT block and return 2 (no rows printed at all) (skew.py:1435-1450).
  (CA_FAST: `_CHECK_MEMO` memoizes one_check per gate on what it read: skew.py:1431-1432,
  research/tools/ca_fast.py:715-720 -- exact.)
- orphan rows -> orphan list (count printed only).
- gm = guarded(t_req, t_sel, t_c) = **int(GL * (t_req - t_c) - GH * (t_sel - t_c))**, int() truncates toward 0
  (skew.py:1478-1481). Port: IEEE double, two products then one subtraction, no FMA contraction. Note gm of a float in
  (-1, 1) is 0 and counts as violated.
- row tuple R = (gm, raw, kind, parent, cell, rp, sp, launch, t_req, k_req, t_sel, k_sel, t_c, req_path).
- MUXN dedupe (skew.py:1482-1487): for rows of kind "bdc_muxn", per rp keep the row with the smallest (gm, raw), strict
  `<` (ties: first in checks order, i.e. the first index pin in sorted pin order); rows := non-muxn rows + kept muxn rows.
- rows.sort() on the whole tuple (ascending; req_path compared as a list of (int, str)) (skew.py:1488).
- bad = rows with gm <= 0; short = gm <= SLACK (= 0) (skew.py:1489-1490).
- return 1 if bad else 0 (skew.py:1645).

### 4.5 req_knob (skew.py:1527-1551)

last_stage[link] = max stage index i over instances of srcs_of keys matching RE_PIPE_STAGE `^(.*?)\.many\.stage\[(\d+)\]\.u(?:\.|$)`
(skew.py:87, 1527-1531). req_knob(path): for (_, pin) in reversed(path): inst = instance; mk = RE_REQ_SIDE
`^(.*?)(?:\.many\.stage\[(\d+)\]\.u)?\.(?:rdly|ctl)\.` .match(inst) (lazy group 1, greedy optional stage);
if None: return None if T.RE_SEL_LINK `(?:^|\.)(ulink_[A-Za-z0-9_]+)\.` or T.RE_SEL_LINK_STRUCT `^(.*?)\.(?:ctl|one|many)\.`
searches inst (cells/verify/tighten.py:249, 263), else continue; link, stage = groups; if stage and int(stage) !=
last_stage.get(link, int(stage)): None; return link.rpartition(".")[2] if "." in link else link (skew.py:1540-1551).

### 4.6 Printed output (skew_log) and what parse_logs reads

Header (skew.py:827-828, 872-873, 996-997):
```
rule E       {SDF}
             {n_io} cell arcs, {n_ic} routed net delays
             --and-join: {|AND|} positive C-element node(s) wait for their last reached input on the request walk
             lap cut: no request walk leaves the checked gate, nor any of {|sel_pins|} bd_steer select pin(s) by its select -> output arc
```
Summary (skew.py:1501-1519), after all gates: `             {len(checks) - muxn_pairs + len(muxn_sites)} select gates,
{len(rows)} measured, {len(bad)} violated`; `             --muxn: {len(muxn_sites)} bdc_muxnN decode LUT(s) in
{#distinct parents} mux(es), {muxn_pairs} (request, index) pin pair(s); a LUT's row is its worst pair`; each muxn note
indented 13; `             guardband {GL:.3f}*req vs {GH:.3f}*sel, from hw/README.md's five measured rings`;
`             element cost: {elem_src}` (t_elem = T.sdf_delay_element(SDF) of the unscaled file, fallback 274;
skew.py:1492-1500); if orphan: `             {len(orphan)} gate(s) share no launch with their own select within 6
crossings -- not checked`; `             --steer-self: {ss0} gate(s) whose request C-element can carry the select's own
channel request; {ss1} latch launch(es) bounded by it, binding at {ss2} gate(s)` (ss0 = gates with ss, ss1 = floored
launches, ss2 = rows bound by a note; skew.py:1331-1332, 1381, 1422-1424).

Per row, all rows (VERBOSE), in sorted order (skew.py:1553-1614):
```

  {flag} {kind} {parent}                      flag = "VIOLATED" if gm <= 0 else "ok      " (SLACK 0)
           launch {launch}
           divergence point {t_c} ps in (shared, not guarded)
           req  {rp}
                earliest {t_req} ps, {k_req} storage crossing(s)
           sel  {sp}
                latest   {t_sel} ps, {k_sel} storage crossing(s)
           margin {raw:+d} ps raw, {gm:+d} ps guarded[   the request beats its own select   if gm <= 0]
```
With a steer-self note the divergence line is `divergence point {t_c} ps in (the select source's C node, before the
launch: both legs guarded from it)` followed by `           request bound (--steer-self): {J} waits for the select's
own channel request {ip},` and `                {floor + l_cx} ps after {cn}; the launch follows that C node by at most
{l_cx} ps` (skew.py:1572-1578). For gm <= 0: knob = req_knob(req_path); None -> (parent, launch) to unattributed; else
`           fix: {need} more bd_delay element(s) on {knob} ({t_elem} ps ea, derated to {int(t_elem * GL)})`, need =
math.ceil((0 - gm) / (t_elem * GL)) (skew.py:1604-1614; t_elem == 0 would raise ZeroDivisionError -- UNSURE if reachable).
Then per unattributed: `  {parent}: launch {launch}: no link's DELAY is on the measured request path,` /
`    so no knob is attributable -- reported, not padded` (skew.py:1616-1621), and if bad the fixed 3-paragraph text
(skew.py:1627-1644).

parse_logs (research/tools/corner_audit.py:981-1015): a block opens at `^  (VIOLATED|SLACK   |ok      ) (\S+) (\S+)$`
(kind, parent) and closes at the next opener or a blank line; inside, stripped lines starting `launch ` -> launch
(token 2), `divergence point` -> tc = int(token 3), `req ` -> rp, `sel ` -> sp, `earliest` -> tr = int(tok 2), kr =
int(tok 4), `latest` -> ts, ks, `margin ` -> raw, g via `margin ([+-]\d+) ps raw, ([+-]\d+) ps guarded`, `fix:` ->
knob = ` on (\S+) \(`. Emits key "E {rp}" (duplicate keys get " #2", " #3" in print order: corner_audit.py:945-949)
= {rule "E", margin g, raw, knob (None unless a fix line), text "{kind} {parent} req {rp} {tr} ps ({kr} x) sel {sp}
{ts} ps ({ks} x) launch {launch} tc {tc} raw {raw:+d} guarded {g:+d}"}. rp is unique per row (one request pin per
checked cell; muxn rows deduped by rp), so print order does not reach parse_logs' keys.
report.txt "gaps" (base run): skew_log lines containing "not checked" or "no knob", stripped
(research/tools/corner_audit.py:1726-1727). skew.log = skew_log verbatim (research/tools/corner_audit.py:1185-1188).

## 5. Rule J: arb_fork.main([sdf]) (cells/verify/arb_fork.py)

> TARGET (60.2 c): a kernel J row below 0 gates (negative_sized.tsv, fix "unfixable"); sides per corner OPEN (60.3).

Inputs: the corner SDF FILE re-read line by line (not corner_audit's scaled/cut graph) and `<stem>_routed.json` beside
it (arb_fork.py:53-54). Hence J is a per-corner constant; CA_FAST forks copy the base run's rc and log
(research/tools/corner_audit.py:355-358, 1176). Any exception outside the per-client try (no JSON, no top module) ->
corner_audit prints `arb_fork raised {Type}: {msg}`, rc 2, no J rows (research/tools/corner_audit.py:365-367).

- top = modules with truthy attributes.top, cells = top[0]["cells"] RAW (no canon_routed_cells; contrast
  select_consumers' first module) (arb_fork.py:55-57).
- SDF scan per line (arb_fork.py:59-72): if `\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\((\d+):` -> ic[(unesc src, unesc dst)] =
  int(first number) (dict: LAST occurrence wins); elif `\(INSTANCE\s+(\S*?)\)` -> inst = unesc; elif
  `\(IOPATH\s+(\S+)\s+(\S+)\s+\((\d+):` and inst non-empty -> io[(inst, in, out)] = int (ports not unescaped; last
  wins). unesc removes every backslash. No split_c folding (contrast cells/verify/tighten.py:490-529).
- routes[bits[0]] = first netname (JSON order) with non-empty bits and a ROUTING attribute (arb_fork.py:74-78).
- driver[b] = (cell, port) for every output-port bit (last writer in cells/port order wins); fanout[b] += 1 for every
  non-output port bit (arb_fork.py:119-126). pins(cn) = {input port: its first bit} (port_directions order;
  arb_fork.py:128-131). out_bit(cn) = first of O6, O5, O that is an output port -> (port, first bit) (arb_fork.py:133-138).
- arbs = sorted(cn[:-len(".ustate$LUT6")] for cells ending ".ustate$LUT6") (arb_fork.py:140).
- Per a, st = a + ".ustate$LUT6", q = out_bit(st) bit; per (k, gcell) in ((1, a.ugrant$LUT5), (2, a.ugrant$LUT6)),
  ua = a.ua{k}.u (arb_fork.py:145-149), inside try (KeyError, StopIteration, ValueError -> print
  `  {a} client {k}: NOT RESOLVED ({Type} {e}) -- a gap, not a pass`, gaps += 1; arb_fork.py:150-174):
  - gport, g = out_bit(gcell); if gcell ends "$LUT5" and "O5" in its connections: ("O5", connections.O5[0]).
  - common = (set(pins(ua).values()) & set(pins(st).values())) - {q, g}; ext = [b in common if driver.get(b, ("",
    ""))[0].startswith(a + ".") is False] (undriven / constant bits included); a0 = min(ext, key=fanout[b])
    (ValueError if empty). **ORDER HAZARD**: on a fanout tie the first in `common`'s CPython set order wins (int bits:
    hash = value; str bits "0"/"1": hash-seed dependent).
  - src = f"{driver[a0][0]}/{driver[a0][1]}"; ua_a0, ua_g, st_a0, g_q = first input port (pins() order) of ua / ua / st
    / gcell whose bit is a0 / g / a0 / q.
  - d_ua = ic[(src, ua/ua_a0)], d_st = ic[(src, st/st_a0)].
  - c = shared_ps (arb_fork.py:106-117): pa, pb = route_path(a0, ua), route_path(a0, st); either falsy -> 0; n = common
    prefix length; hops = max(len - 1, 1) each; shared = max(n - 1, 0); **c = int(min(d_ua * shared / hops_a, d_st *
    shared / hops_b))** (true division, trunc).
    route_path(bit, cn) (arb_fork.py:80-104): r = routes[bit], bel = NEXTPNR_BEL (needs "/"; `site, lut =
    bel.split("/")`, ValueError if 3+ parts); f = r.split(";"); for i in range(0, len(f) - 2, 3): parent[f[i]] =
    f[i+1].split("->")[0] if "->" in f[i+1] else None (dict, first-insertion position, last value); hits = keys
    matching `^SITEWIRE/{re.escape(site)}/{lut[0]}[1-6]$`, need exactly 1; follow parent from it until None or a repeat;
    return reversed. UNSURE whether pip-name prefixes equal wire names on real routes; a port must replicate the string
    ops, not interpret them.
  - late = d_ua + io[(ua, ua_a0, "O6")]; early = d_st + io[(st, st_a0, "O6")] + ic[(st/O6, gcell/g_q)] + io[(gcell,
    g_q, gport)] + ic[(gcell/gport, ua/ua_g)] + io[(ua, ua_g, "O6")] (arb_fork.py:167-170).
  - **margin = int(GL * (early - c) - GH * (late - c))**; ok = margin > 0 (on the truncated int) (arb_fork.py:175-177).
  - row: `  {'ok      ' | 'VIOLATED'} {a} client {k}: A0 late {late} ps, grant early {early} ps, shared {c} ps, raw
    {early - late:+d}, guarded {margin:+d}` (arb_fork.py:178-179).
- Header: `rule J       {sdf}` / `             {len(arbs)} bd_arbiter(s); guardband {GL}*early vs {GH}*late past the
  shared part of A0's route` (repr floats: 0.9, 1.1) (arb_fork.py:141-143). Exit 1 if any violated, else 2 if any gap,
  else 0 (arb_fork.py:180-187).
- parse_logs: `^  (?:ok      |VIOLATED) (\S+) client (\d+):.*guarded ([+-]\d+)` -> key "J {a} c{k}", margin int,
  knob None, text = stripped line (research/tools/corner_audit.py:1016-1019). NOT RESOLVED lines give no constraint.

## 6. COST

Notation: V, E pins / arcs; G = |checks|; L_g = |launches(g)| <= 4 + |added_g| (|added_g| = links with a latch output
at the minimal select level whose C node is also a candidate; skew.py:1286-1297); W = distinct walk keys.

| computation | class | bound |
|---|---|---|
| graph prep: false arcs, S, AND, feed, binc/srcs_of, side arcs, lap cut | (c) topology (weights only copied) | O(V+E) per route |
| select_consumers, muxn_decode_sites, checks, ops, last_stage | (c) JSON / names | once per route |
| back_reach(rp), back_reach(sp) | (c) | 2G BFS, O(V+E) each, <= 7 levels; once per route |
| cand, launches, added; level index e1 / l1; orphan status; steer_self_site except wj | (c) | per route |
| walk per (launch, dir, term) | (a) per corner and per scale variant | <= 7 levels; per level FIFO passes <= arc depth + 1 of the level DAG (cap |keys|+1); O(depth * (V_k + E_k)) worst, ~O(V_k + E_k) typical |
| level_at, divergence, path_to, self_request_floor | per gate per launch | O(K) lookups + O(chain) (<= sum of level sizes); steer-self: <= |binc[J]| (LUT <= 6) chains |
| rows sort, print | | O(G log G) |
| rule J | per corner SDF, constant across lines / rounds | O(SDF lines + JSON) |

No path enumeration in the flow configuration. Rule E's "divergent tails" is ONE longest-common-prefix of two pred
chains per launch; path_to is a pointer chase; self_request_floor checks <= 6 recorded chains. The only enumerations
(e_join_chains' recursion, e_join_credit's Dijkstra over (pin, crossings)) are E_JOIN, off.

W per corner <= sum_g 2 L_g + (bd_steer gates: the shortest walk is keyed by term = own, so one per (launch, steer
parent)) + 2 per distinct steer-self C node cn (cn's shortest walk with term None differs from cn's own launch walk at a
steer). The Python LRU (64) recomputes evicted walks; a port should keep all.

What a C++ port can do once per route / per corner:
- Route: everything in class (c) above, including each walk's per-level reached sets (topology), so the deepest level
  any reader needs is known in advance: max over its users of e1, l1, level_at(c_early, ip) for J's inputs, and 0 for
  lx. A walk may stop after that level PROVIDED no deeper level of it would raise CombinationalCycle (Python computes
  all levels up to K or no seeds, and an abort anywhere voids rule E): check once per corner that no positive cycle of
  non-stop pins exists (SCC on E minus arcs out of S minus feed), else run full walks.
- Corner / scale: one forward walk per distinct key, independent -> parallel. Values can be computed by topological
  DP per level; preds must equal the FIFO's (§1), i.e. a tie among distinct in-neighbours on any chain read
  (divergence, req_path, steer-self chain) requires the exact FIFO with S in CPython set order. ca_fast's walk resume
  (skew.py:471-477) and per-gate memo show what is reusable across line-scale forks: a level is unchanged if no pin it
  expanded had an arc changed.
- Must stay per gate: back_reach-derived launches (cached per route), per-launch e/l/tc/g, worst-of-launches, the
  steer-self floor (weight- and pred-dependent). No single multi-source or backward pass can replace the per-launch
  walks: AND seeds depend on which inputs THIS launch reaches at a level, and tc needs this launch's pred chains.
- Python overhead the port removes: _walkc.c materializes every level's tab and pred as Python dicts
  (cells/verify/_walkc.c:939-961) and path_to builds tuple chains; back_reach and one_check run in Python.

## 7. Divergence hazards for a port (ranked)

1. Pred ties -> tc. tc (hence gm, and the req_path that picks the fix knob) is read off FIFO predecessor chains; on
   equal arrivals the pred is the first relaxation in FIFO order (skew.py:516-522), whose order depends on S's
   CPython set order through the seeds (skew.py:550; cells/verify/_walkc.c:963-966). Emulate the FIFO exactly
   (pass lists with duplicates, value-keyed done, in-pass reads) and take S's order from Python (or emulate str-hash
   set order with PYTHONHASHSEED=1), or prove tie-freeness per read chain.
2. Float guard: worst-of-launches compares the UNTRUNCATED double g with strict `<` (first launch wins on ties) and
   only the stored (t_req, t_sel, t_c) is truncated later with int() (toward 0) (skew.py:1388-1390, 1406, 1415, 1479).
   No FMA, 0.9/1.1 as parsed doubles; |g| < 1 -> gm 0 -> VIOLATED, printed "+0". Same in J (arb_fork.py:175-176) and
   J's c = int(min(true divisions)).
3. Walk semantics that look optional but are not: level_at = FIRST level holding the pin (not best over levels); AND
   seeds (max of inputs reached at that level, shortest walk only, first max in binc order) while the level's own table
   keeps the AND node at its min; seeded pins never relaxed inside their level; stops / `term` pins recorded but not
   expanded; launch never re-seeded; request walks on req_edges (side arcs removed AND every bd_steer select pin's
   out-arcs removed) with term = parent + "." at every bd_steer launch, select walks on the full graph; seeding reads
   binc of the full graph; steer-self rows replace e with (floor + wj, lvl + 1) and use tc = -l(C -> X) (negative,
   unclamped) while ordinary rows clamp tc to min(tc, e0, l0).
Others: the MUXN dedupe key (gm, raw) with first-in-checks ties (skew.py:1485); rule J reading the raw SDF with
last-wins dicts and no split_c folding, and its fanout-tie set order (arb_fork.py:155-158); rows.sort() over the full
tuple including req_path; an abort in any gate's walk erases every E row of that run (skew.py:1435-1450).
