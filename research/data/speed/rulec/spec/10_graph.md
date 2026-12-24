# 10. The timing graph and its walks (cells/verify/tighten.py)

All citations are to the tree at /tmp/bot/tmp/rulepar/old. "T" = cells/verify/tighten.py, "CA" = research/tools/corner_audit.py.

## 10.0 How the flow loads T (what is fixed before main runs)

- CA.worker sets `sys.argv = [prog, sdf]` (+ `--osc` pairs; none in the flow) (CA:227), then imports skew, which resets
  `sys.argv = [prog, SDF]` before `import tighten` (cells/verify/skew.py:222-226). So T's import-time argv is `[prog, <corner soak.sdf>]`:
  - `SDF` = the corner SDF path (T:162); `OSC = []` (T:108-109) -- even a spec `osc` never reaches T (skew drops it; CA cuts osc arcs in its parse wrapper instead, CA:306-312);
  - `SLACK = 0` (T:156-159), `EMIT = PADS = None` (T:138-145), `LIST = False` (T:121).
- CA.worker replaces these module globals; T looks every one of them up at call time, so main and T's own helpers use the replacements:
  - `req_guard(p, t) = max(int(a_frac * t), a_min) + SLACK` with a_frac = 0.03, a_min = 50 (CA:271-272; argparse defaults CA:1261-1262). T's own `max(int(0.2*t), 200) + SLACK` (T:1356-1359) is NOT used in the flow.
    `int()` truncates the float product `0.03 * t` (IEEE double). Checked (python3 -c): `int(0.03*t) == (3*t)//100` for every int 0 <= t < 3e6; a port should still compute the double product.
  - `line_links(n, ...)`: T's line_links, but a ZeroDivisionError returns `(n, 1, "line zeroed by corner_audit")` (CA:316-323). Reached through rule_h_links / rule_b_links / rule_c_links too (they call the global `line_links`, T:1553, 1560, 1568).
  - `cell_boundary(...)` = T's result minus `is_const` pins (CA:324-330; `drop_const` true unless `--keep-const-launch`, CA:1330).
  - `parse_sdf(path)` = T's parse, then per-run arc edits (CA:279-314): chain-arc scaling `w = int(round(w*f))` (CA:287; verify runs only; base run has no `scale`), `--cut`, `--drop-inst`, `--osc` (all empty in the flow). Spec: corner_audit part.
  - `audit_fastfall` wrapped only to copy its rows to `f_rows` (CA:331-338).
  - CA_TRIM (trim phase / knife-edge rule only): `false_arcs` wrapped to move a line's entry (CA:251-268): g[k]'s pin from g[k-1] loses its LUT arc, g[e]'s pin gets it back. T has no CA_TRIM branch; it only sees a different dead set (and chain_side_arcs' `fed` test, 10.9, then reads g[k] as the entry). Sizer rounds: unwrapped.
- Env read by T: `BD_RAM_GUARD_PS` (T:195; flow 400), `BD_PEERS_CELL` (T:841; rule A's, flow 1). Nothing else.
- CA_FAST (research/tools/ca_fast.py:564-785) memoizes T's functions (topology functions by graph fingerprint, walks by (graph fp, stops fp, start, longest, confine), ca_fast.py:738-766) and replaces earliest_disturbance by an equivalent Dijkstra (ca_fast.py:889-). Values: exact. Iteration ORDER of returned sets can differ from a plain run: `starts_reaching` returns `set(cached)` on every call (ca_fast.py:258-272, 726-727), and copying a CPython set can reorder it (python3 check: 1414 of 2000 random string sets iterate differently after `set(s)`). See 10.14 for where order reaches text.

## 10.1 Module constants

| name | value | where | used by |
|---|---|---|---|
| T_SU | {ADDRARDADDR: 566, DIADI: 737, WEA: 532} | T:175 | B port A |
| T_SU_B | {ADDRBWRADDR: 566, DIBDI: 737, WEBWE: 532} | T:178 | B port B |
| T_CO | 2454 | T:179 | C |
| T_HOLD | {ADDRARDADDR: 360, DIADI: 667, WEA: 197}; only max = 667 is used | T:184, 2708 | C |
| RAM_GUARD | `int(os.environ.get("BD_RAM_GUARD_PS","0") or 0)`; flow 400 | T:195 | B |
| T_DELAY_RISE_FALLBACK | 274 | T:244 | H, I, D |
| SLACK | 0 in the flow | T:156-159 | every guard |
| CONST_DRV | ("$PACKER_GND_DRV", "$PACKER_VCC_DRV") | T:919 | is_const |
| PEERS_CELL | env BD_PEERS_CELL != "0" (flow: True) | T:841 | rule A |
| walk round limit | 100000 rounds -> RuntimeError | T:668-670 | walk |
| shortest_to limit | 200000 expansions -> None | T:690, 703-704 | F |
| starts_reaching limit | 20000 seen pins (truncates) | T:926-928 | H, I, B, C, D |

## 10.2 Names and regexes

- Pin `p = "INST/PORT"`; `pin_split(p) = p.rpartition("/")` -> (inst, port) (T:322-324). `inst(p)`, `port(p)` below.
- `unescape(s)` deletes every backslash (T:318-319). Applied to every SDF instance / pin name (T:497, 503, 515); never to the routed JSON's names (already plain).
- RE_LINK `^(?P<base>.+)\.chain\.g\[(?P<i>\d+)\]\.u$` on an unescaped instance (T:315): a delay-line link; `.+` greedy. Line = `base`, stage = `int(i)`.
- RE_CHAIN_LINK `(.+)\.chain\.g\\?\[(\d+)\\?\]\.u$` (T:246): the same on ESCAPED names (measure_delay_element only).
- RE_SPLIT_C `^(?P<c>.*\.ctl\.u\.u)\$LUT(?P<h>[56])$` (T:440): a bd_c2n_split half.
- Others (used in part 20): RE_BD_LATCH (T:1257), RE_ACK_CHAIN (T:1260), RE_PIPE_STAGE (T:1263), RE_DC_B (T:1149), RE_DC_ACK (T:1152), RE_SEL_LINK (T:249), RE_UPSTREAM_BD_LINK / RE_LATCH_STOP (rule A, T:1139-1140, 1180-1181). RE_SEL_LINK_STRUCT (T:263) is unused.

## 10.3 parse_sdf(path) -> (edges, celltype, n_io, n_ic) (T:482-530)

Line by line over `path.read_text().splitlines()` (T:490); the FIRST matching test wins, in this order:
1. `RE_CELLTYPE` `\(CELLTYPE\s+"([^"]*)"\)` -> ct (T:308, 491-494).
2. `RE_INSTANCE` `\(INSTANCE\s+(\S*)\s*\)` -> `inst, half = split_c(unescape(g1))`; if half != "5": `celltype[inst] = ct` (T:307, 495-500). `(INSTANCE )` gives inst "" (the top cell).
   `split_c(x)` = (m.c, m.h) if RE_SPLIT_C matches else (x, None) (T:443-446).
3. `RE_IOPATH` `\(IOPATH\s+(\S+)\s+(\S+)\s+\((\d+):` and inst is not None (T:309, 501-512): `a, z = unescape(g1), unescape(g2)`, `d = int(g3)`.
   - if half: `io[(inst,half)][a] = max(d, io[(inst,half)].get(a, 0))`; if half == "5": skip the arc.
   - else / half "6": append `(inst/z, d)` to `edges[inst/a]`; add inst/a to SDF_IN_PINS, inst/z to SDF_OUT_PINS; n_io += 1.
4. `RE_INTERCON` `\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\((\d+):` (T:314, 513-525): `src, dst = unescape`, `d = int`.
   - if "$LUT" in src or dst: `h5 = split_c(inst(src))[1] == "5"`; `src, dst = split_c_pin(src), split_c_pin(dst)`; drop the arc if either is None; if h5: `held.append((inst(src), dst, d))`, not added now.
     `split_c_pin(p)` (T:449-458): not a split half -> p; `<C>$LUT6/q` -> `<C>/q`; `<C>$LUT5/O5` -> `<C>/O6`; any other `<C>$LUT5/q` -> None (dropped: the O5 half's input pins vanish).
   - append `(dst, d)` to `edges[src]`; n_ic += 1.
5. After the file: for each held `(C, dst, d)` in parse order: `lag = max([io[(C,"5")][a] - io[(C,"6")][a] for a in io[(C,"5")] if a in io[(C,"6")]] + [0])`; append `(dst, d + lag)` to `edges[C/O6]` (T:526-529).

Delay read: the FIRST number of the FIRST triple (rise, min field). The corner SDF writes every triple `v:v:v` and both triples alike (research/tools/corner_sdf.py:1-20, 103), so it is the corner value. A value not matching `\d+:` (negative, or no colon) makes the line not match: the arc is silently absent (none negative in sampled corner SDFs).

Order: `edges` is a defaultdict(list); key order = first `edges[k]` access in this parse (IOPATH: the input pin; INTERCONNECT: the source); each list in file order; held arcs appended at the END of `<C>/O6`'s list. Duplicate (src, dst) arcs stay as separate entries. Every later reader inherits these orders.

`SDF_IN_PINS`, `SDF_OUT_PINS`: module-global sets, only ever added to (T:401-402).

## 10.4 is_output(p) (T:405-425)

`p in SDF_OUT_PINS -> True; elif p in SDF_IN_PINS -> False; else port(p).startswith("O")`. Pins in no IOPATH (PS7 pins, pads, ...) use the name test. S and every "output" test below use this.

## 10.5 canon_routed_cells(cells) (T:461-479)

If no cell name contains "$LUT" and matches RE_SPLIT_C: return `cells` itself. Else a new dict in `cells` order: skip `<C>$LUT5`; `<C>$LUT6` is stored under `<C>`, its `connections` remapped `{p: (qb if bits == hb else bits)}` where `hb` = the $LUT5 twin's O5 bit list, `qb` = this cell's O6 bit list (only when both exist); every other cell unchanged.

## 10.6 false_arcs(edges, sdf=None) -> (dead, jpath) (T:1619-1688)

- `jpath = sdf.with_name(sdf.stem + "_routed.json")` (sdf None -> SDF) (T:1654-1655); missing -> `(set(), jpath)`.
- `top` = first module of `json["modules"]` (T:1658); cells = canon_routed_cells(top["cells"]), JSON order (T:1661).
- Per cell: `init = parameters.INIT` (a 0/1 string, MSB first, length 2^n: "10" LUT1, "1110" LUT2, 32 chars LUT5), `outs = [ports of connections starting with "O"]`; skip if no init or no outs, or len(init) not a power of 2 (T:1662-1670).
- `phys[j] = "A<k>"` for k = 1..6 with attribute `X_ORIG_PORT_A<k> = "I<j>"` (`orig[1:].isdigit()`; a later k overwrites the same j) (T:1673-1677).
- `bit(a) = init[len(init)-1-a]`; logical input j (0 <= j < n) is DEAD iff `bit(a) == bit(a ^ (1<<j))` for every a (T:1679-1682). For a dead j with `phys[j] = A`: add `(name/A, name/o)` for every o in outs (T:1683-1687). No phys record -> nothing.
- Cost: topology only (c); reads the JSON once.

## 10.7 prune_dead, back_map, no_storage, routed_graph

- `prune_dead(edges, dead)`: for every src in key order, `edges[src] = [(d,w) in edges[src] if (src,d) not in dead]` (order kept); returns the number cut (T:1571-1579).
- `back_map(edges)`: `back[dst].add(src)` over keys x list order (T:1582-1588). `back` key order = first appearance of each pin as a destination; values are SETS (order hazard, 10.14).
- `no_storage(edges, S) = {s: lst for s, lst in edges.items() if s not in S}` (T:1591-1593).
- `routed_graph(sdf)` (T:1596-1616; used by CA rule A', not by main): parse_sdf -> false_arcs -> prune -> S -> same two checks as main but raising RuntimeError -> back built inline. Same graph as main's (main prunes only `if dead`, an identity otherwise).

## 10.8 The stop set S and the cycle check

- `S = storage_nodes(edges)` = { src in keys(edges) : is_output(src) and some (dst,_) in edges[src] has inst(dst) == inst(src) and not is_output(dst) } (T:568-583), on the PRUNED graph (main T:1918). Only output pins; a LUT feeding its own input (latches, C-elements; a folded bd_c2n_split via its held arc).
- `state_nodes(g)` = pins on a cycle of g: an SCC of size > 1, or a pin with an arc to itself (iterative Tarjan, T:586-628). Result is a set; any SCC algorithm gives it.
- Main: `left = {p in state_nodes(no_storage(edges, S)) : is_output(p)}` (T:1925-1926); non-empty -> ABORT, rc 2 (20.0).
- Consequence for walks: with S's out-arcs removed, no output pin lies on a cycle, so the graph a walk expands (S as sinks) is acyclic, apart from arcs back into a start that is in S. UNSURE: a cycle through input-classified pins only (an arc between two pins is_output calls inputs, 10.4) would pass this check; none is known.

## 10.9 Delay lines

- `find_chains(edges)` (T:1078-1088): over `pins = set(edges) ∪ {all dsts}` -- SET iteration -- every inst matching RE_LINK gives `links[base][int(i)] = inst`; returns `{base: [links[base][i] for i in sorted]}`. Lists: by stage index (gaps allowed). Dict key order: first base met in SET order -> ORDER HAZARD (10.14).
- `chain_endpoints(edges, back, links)` (T:1091-1096): `head` = first key of `back` (key order) with inst == links[0] and not is_output; `tail` = first key of `edges` (key order) with inst == links[-1] and is_output; each None if absent. (The tail must have out-arcs.)
- `chain_side_arcs(edges)` -> {(src,dst): base}, edges key x list order (T:327-361):
  - `fed` = { inst(dst) : arc src->dst, dst an input pin of link i >= 1 of `base`, inst(src) == f"{base}.chain.g[{i-1}].u", and dst has an out-arc to an output pin of its own instance } (T:337-345). (A trimmed line's entry stage has no live arc from g[i-1]: not fed.)
  - side = every arc into an input pin of a FED link i >= 1 whose src instance is not g[i-1] (T:346-361).
- `is_fastrise_line(base, insts)` = base ends with ".uack" and `base[:-5] + ".ctl.ub"` not in insts; `insts = {inst(p) : p in keys(edges)}` (T:364-375).
- `FF = fastfall_side_arcs(edges)` = {arc in side : not fastrise(base)} (T:378-387); `FR = fastrise_side_arcs(edges)` = {arc in side : fastrise(base)} (T:390-394). Both SETS of arcs, membership-only except audit_fastfall (order-free there).

## 10.10 walk(edges, start, stops, longest, confine=None) -> table (T:636-687)

```
prefixes = None if confine is None else ((confine,) if str else confine)
inside(p) = any(inst(p) == x or inst(p).startswith(x + ".") for x in prefixes)   # cached per walk
best = {start: 0}; done = {}; frontier = [start]; rounds = 0
while frontier:
    rounds += 1; if rounds > 100000: raise RuntimeError
    nxt = []
    for pin in frontier:                         # list order
        t = best[pin]                            # current label, may be newer than when queued
        if done.get(pin) == t: continue          # already expanded at this label
        done[pin] = t
        for dst, d in edges.get(pin, ()):        # arc list order
            if prefixes and not inside(dst): continue     # arc skipped entirely, dst not recorded
            v = t + d
            if dst not in best or (v > best[dst] if longest else v < best[dst]):
                best[dst] = v                    # update keeps dst's dict position
                if dst not in stops: nxt.append(dst)
    frontier = nxt
return best
```
- Semantics: label of p = extremal (max if longest else min) over paths start -> p whose INTERIOR pins are not in `stops`, and (if confined) whose every pin after the start is inside. Stops are recorded, never expanded; the start is expanded even if it is a stop and is never tested against `confine`.
- The start: 0, except a longest walk from a start in S that has a path back to itself: its entry becomes that return length (> 0) and it is not re-expanded. Rule A's check() reads `late(s)[p]` with p == s when a peer is itself a start (a latch output inside the cell: cell_boundary adds inside stops, T:909-910). A port must keep this.
- Tie-break: strict improvement only; first writer of a key fixes its position. Table key order = first-relaxation order. No consumer in T.main iterates a walk table in an order-sensitive way (earliest_disturbance takes minima; 20.3), so only values matter. CA_FAST memo, research/tools/ca_fast.py:764-766: same table object for the same key.
- `_WALKC`: the cited tree has no compiled branch in T.walk (0 occurrences; skew.py:398 loads `_WALKC` for skew.walk only). Later trees add `if _WALKC is not None: r = _WALKC.twalk(...)`; research/data/speed/rule/walk/tools/rw_test.py:1-8 checks the compiled walk against this Python loop on the table's items IN ORDER (keys, values, value types), positive rings giving None (C) vs RuntimeError (Python). T:649-651: the `done` skip changes neither tables, order nor pass count.
- Cost: weights are ints >= 0 (10.3; CA's scaling keeps them >= 0), so one pass per (graph, start, confine) suffices: a topological pass over the reachable sub-DAG for either sense, O(V+E), or Dijkstra for shortest; start-in-S handled as a source copy (0, expanded) plus a sink copy (in-arcs only), entry = max(0, sink) for longest, 0 for shortest. The Python loop is round-synchronous label-correcting (re-expands a pin each time its label improves).

## 10.11 Timing(edges, stops) (T:944-989)

- `early_edges = {src: [arcs of edges[src] with (src,dst) not in FF]}`, `fall_edges` = same without FR, both over edges' keys in order (T:957-962).
- Tables, cached per (start, confine) (confine str vs tuple are different keys; same values):

| method | graph | sense | meaning |
|---|---|---|---|
| late(s, c) | edges | longest | data side (T:965-969) |
| early(s, c) | early_edges (no FASTFALL taps) | shortest | a rising request (T:971-976) |
| early_fall(s, c) | fall_edges (no FASTRISE taps) | shortest | a falling edge (T:978-983) |
| early_any(s, c) | edges | shortest | either polarity (T:985-989) |

- All with `stops = S`. CA_FAST routes each call to the walk memo (ca_fast.py:760-763): same values.

## 10.12 Other traversals and helpers

- `reaches(edges, start, stops)` (T:803-813): DFS; returns `seen` = start + every pin reachable with interior pins not in stops (stops included, not expanded; start expanded). Topology (c).
- `shortest_to(edges, start, target, limit=200000)` (T:690-709): Dijkstra on the FULL graph (through S, cycles allowed), heap of `(t, pin)` (ties pop in pin-string order). Pop: `if pin == target: return t` (before the stale test); skip stale `t > best[pin]`; `n += 1; if n > limit: return None`; relax `dst not in best or t+d < best[dst]`. Returns the exact distance, None if unreachable or > 200000 expansions (the cut-off depends on pop order). One Dijkstra with early exit per call.
- `is_const(p)` = inst(p) in CONST_DRV (T:922-923).
- `starts_reaching(back, pin, stops, limit=20000)` (T:926-941): backward DFS:
  ```
  seen = {pin}; out = set(); work = [pin]
  while work and len(seen) < limit:
      p = work.pop()
      srcs = back.get(p, ())
      if not srcs: out.add(p); continue          # a pin with no driver is a start (pin itself included)
      for s in srcs:                             # SET order
          if is_const(s): continue
          if s in stops: out.add(s)              # stop: a start, not crossed
          elif s not in seen: seen.add(s); work.append(s)
  return {p in out : not is_const(p)}
  ```
  Topology (c). If the cone exceeds 20000 seen pins the result is truncated in an order that depends on `back`'s set order: ORDER HAZARD.
- `cell_boundary(edges, back, stops, parent)` (T:888-911): `prefixes = (parent,)` if str else the tuple; `inside` = pins of keys ∪ dsts whose inst equals or starts with prefix + "."; `starts = {s in back[p] : p in inside, s not in inside} ∪ (inside ∩ stops)`. Flow: minus is_const (CA:330). Topology (c). Used by rule A only.

## 10.13 Prices

> TARGET (60.1): median_hop, measure_delay_element and the chain minima are design-wide today; a kernel-scope port must keep them so or show OUTCOME SAME.

- `measure_delay_element(text)` (T:266-288), on the FILE text (escaped names, NOT CA's scaled arcs, NOT false-arc pruned):
  - `wire` = every INTERCONNECT value (RE_IC, T:310) whose src and dst instances (`rsplit("/",1)[0]`) both match RE_CHAIN_LINK with the same group(1) (link-to-link hops);
  - `lut` = every IOPATH first value (RE_IOPATH_ARC, T:311) inside a CELL block (RE_CELL_BLOCK, T:312-313: `\(CELL\s*\(CELLTYPE "..."\)\s*\(INSTANCE\s+(\S*)\s*\)(.*?)\n\s*\)\n`, re.S, lazy body) whose instance matches RE_CHAIN_LINK (side-tap arcs included);
  - None if either list is empty; else `int(median(lut) + median(wire))`: `statistics.median` = middle element, or `(a+b)/2` (float) for an even count; int() truncates.
- `sdf_delay_element(sdf)` (T:294-305): the above, cached per (path, size, mtime_ns). Main: rules H/I use `sdf_delay_element(SDF) or 274` (T:2112; `or`: 0 also falls back), rule D `274 if None` (T:2723-2725). Constant across CA's verify forks of one corner (file-based).
- `median_hop(edges)` (T:1439-1443): `d = sorted(w for all arcs with w > 0)`; `d[len(d)//2]` (upper median), 1 if empty. On main's pruned (and, in verify runs, scaled) graph. Int.
- `chain_link_costs(edges, chains)` (T:1446-1493), main calls it on `timing.early_edges` (T:2002):
  - `where[inst] = (base, i)` for every chain link;
  - over every src whose inst is a link (base, i): an arc to an OUTPUT pin of the same inst from an input src gives `lut[src] = min(lut[src], w)`; an arc to any pin q of link (base, i+1) gives `hop[(base,i)][q] = min(..., w)`;
  - per chain, for i = 0..n-2: `step_i = min(w + lut[q] for q, w in hop[(base,i)] if q in lut)`; stop at the first i with none;
  - `out[base] = sum(steps)/len(steps)` (float true division) iff all n-1 steps exist (n >= 2). Dict order = chains order (only min/max/get are used: order-free).
- `line_links(n, margin, own_ps, route_ps, legacy_ps, floor=0)` -> (want, per, how) (T:1496-1539):
  - margin < 0: per = own_ps if truthy ("own chain"); else min(route_ps) if route_ps non-empty ("route minimum"); else legacy_ps ("no chain on this route to measure").
  - margin >= 0: per = own_ps ("own chain") / max(route_ps) ("route maximum") / legacy_ps (same message); then if legacy_ps truthy and legacy_ps > per: per = legacy_ps, how = "old price, dearer".
  - want = `max(floor, n - int(margin // per))` if margin >= 0 else `n + math.ceil(-margin / per)`.
  - `per` is usually a float (link costs, legacy spans / n); an int only when the legacy price is `hop` or `t_elem` (then `//` is exact integer floor). Float `margin // per` is PYTHON float floor division, not floor(a/b): CPython `mod = fmod(a,b); div = (a-mod)/b; if mod and (b<0) != (mod<0): div -= 1; fl = floor(div); if div - fl > 0.5: fl += 1` (e.g. `7.0 // 0.1 == 69.0` while floor(7.0/0.1) == 70). A port must use this algorithm. `-margin / per` is IEEE double division, then ceil. per == 0 -> ZeroDivisionError -> CA's `(n, 1, "line zeroed by corner_audit")` (10.0).
  - want > n  <=>  margin < 0, except the ZeroDivision fallback (want = n) and a negative price (only a legacy span, e.g. C's best / n with best < 0).
- `rule_h_links(n, m, own, route, t_exit, t_elem)` = line_links(n, m, own, route, `t_exit / n if (n and t_exit) else t_elem`) (T:1549-1553).
- `rule_b_links(n, m, own, route, chain_ps, hop)` = line_links(..., `chain_ps / n if (n and chain_ps) else hop`) (T:1556-1560).
- `rule_c_links(n, m, own, route, best)` = line_links(..., `best / n`, floor=1) (T:1563-1568).
- `req_guard`: see 10.0. Every rule's guard except B (T_SU + SLACK + RAM_GUARD) and C (T_CO + SLACK).

## 10.14 Order hazards (Python set order under PYTHONHASHSEED=1; dict order = insertion)

Margins in T.main are order-free (minima / maxima of values; `max` of `(t, pin)` tuples) EXCEPT through the structural `chains`-order choices 1(a) (rule A's tail) and 1(b) (rule H's t_exit). Order reaches:
1. `chains` key order (find_chains' SET iteration, T:1083-1088) -> (a) the FIRST base under a `.uor` parent (T:1123, 2058) and the FIRST `usetup`/`usetup_b` base above a RAM (T:2607-2609), ambiguous only if two candidate bases exist: a `.uor` parent has one line in cells/rtl/*.v and bdc/compute.py:71; two (`udly`, `udly_s`) only under BDC_SPEC_INC (bdc/emit.py:6205-6206; not in the flow); (b) `ack_chains[ctl]` overwrite if one controller drives two `.uack` heads (T:2114-2119); (c) the ORDER of rule C rows (T:2629-2632), hence of equal-margin C rows in report.txt / negative_sized.tsv (stable sorts by margin, CA:1653, 1721).
2. `starts_reaching` / `cell_boundary` result sets (and CA_FAST's copies) -> which start wins a margin tie in check / check_bundled (strict `<`, T:1008, 1057, 1071): printed t_e / t_l / guard / start / pin of rule A and B rows, A's `chain_ps` -> legacy price -> A's verdict text; B's `chain_ps` = first start reaching both line ends (T:2614-2618, `break`) -> B's "sized for this route" line. Truncation at 20000 (10.12).
3. `d_pins` and `back[p]` sets -> rule K's printed close / data / latest bit on a margin tie (T:2519-2536); rule H's `ext_src` text on a tie (T:2167-2173).
4. `link_pins`' `output_of[inst]` = the LAST output pin in set order if a link has two (T:717-724; LUT1/LUT2 links have one).

## 10.15 Cost summary

| computation | class |
|---|---|
| parse, false_arcs, prune, back_map, S, state_nodes, find_chains, side arcs, chain_endpoints, reaches, starts_reaching, cell_boundary, measure_delay_element | (c) topology / file: once per route; CA_FAST reuses them across forks with the same topology |
| walk (any sense) | (a) one pass per (graph, start, confine), O(V+E) topological, or O(E log V) Dijkstra for shortest |
| shortest_to | (a) one Dijkstra with early exit per call, full cyclic graph |
| median_hop | O(E log E) sort, per run (weights) |
| chain_link_costs | O(E) per run (weights) |
| earliest_disturbance (20.3) | one early_any table per reachable state node (shared) + one Dijkstra over S per controller |
