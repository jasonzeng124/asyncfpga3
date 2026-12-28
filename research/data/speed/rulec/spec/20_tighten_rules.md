# 20. tighten.main, rule by rule (cells/verify/tighten.py:1888-2862)

"T" = cells/verify/tighten.py, "CA" = research/tools/corner_audit.py, both at /tmp/bot/tmp/rulepar/old. Graph, S, walks,
prices and the flow's patched globals (req_guard = max(int(0.03 t), 50) + 0, line_links' ZeroDivision fallback, cell_boundary
without constants): part 10. `g(t)` below = the flow's req_guard. `inst(p)`, `port(p)` = pin_split (T:322-324).
All printed numbers are Python ints unless marked; `{x:>5}` = right-aligned width 5 (`%5d`), `{s:<40}` = `%-40s`, `{per:.0f}` = `%.0f` of a double.

## 20.0 Preamble (T:1888-1992)

1. SDF missing -> stderr `no routed SDF at {SDF} -- run ./flow.sh first`, rc 2 (T:1889-1891).
2. `edges, celltype, n_io, n_ic = parse_sdf(SDF)` (T:1893; CA's wrapper, part 10.0).
3. `dead, jpath = false_arcs(edges)` (T:1895). If dead: `before = |S(edges)|`, `cut = prune_dead(edges, dead)`, `after = |S(edges)|`; after != before -> stderr `false arcs   ABORT: pruning removed {before - after} feedback loop(s). ...`, rc 2 (T:1896-1910); else stdout `false arcs   {cut} pin-to-output arcs cut -- pins the INIT proves the function ignores ({before} loops, unchanged)` (T:1911-1912). Elif jpath missing: `false arcs   no routed netlist at {jpath} -- NOT pruned, ...` (T:1913-1915).
4. `back = back_map(edges)` (T:1916); `stops = S = storage_nodes(edges)` (T:1918).
5. `left = {p in state_nodes(no_storage(edges, S)) : is_output(p)}` (T:1925-1926).
6. OSC: not in the flow (--osc; T:1936-1958).
7. left non-empty -> stdout `storage      ABORT: {len(left)} pin(s) lie on a cycle that contains no latch or C-element. ...`, then `               {p}` for the first 10 of sorted(left); rc 2 (T:1960-1967).
8. `timing = Timing(edges, S)`, `chains = find_chains(edges)` (T:1968-1969).
9. Info lines, not parsed (T:1975-1989): `toolchain    ...` (from `toolchain.txt` beside the SDF; CA copies it, CA:1326-1327), `routed SDF   {n_io} cell arcs, {n_ic} routed nets`, `state nodes  {|S|} LUT feedback loops -- start and stop points`, `delay lines  {len(chains)}`; `search slack ...` only if SLACK (never in the flow).
10. `problems = 0`, `sized = {}` (T:1991-1992). `sized` feeds only `--emit` (T:2836-2847; not in the flow).

Section order: A, H, I, F (only if it has rows), L, K (only if dc controllers exist), B, C, D. Each section opens with an empty line, `<X>. <title>`, and 78 `-` (e.g. T:1995-1997).

## 20.1 What corner_audit reads from this log (CA:941-1020)

- stdout and stderr of main go to one buffer = `tighten_log` (CA:340-347); rc -> `tighten_rc`.
- A line `^([A-Z])\. ` sets the section (CA:953-956). A row is taken iff section not None and not "F", the line starts with two spaces, and `re.search(r"margin\s+(-?\d+)")` matches (first match) (CA:957-960).
- `label = line.split()[0].rstrip(":")`; `key = "<sec> <label>"`, a repeated key gets ` #2`, ` #3`, ... in log order (CA:945-950, 962, 974); `margin = int(group 1)`; `text = line.strip()`.
- knob: A -> label; H -> `ack_knob(None, label)`; I -> `stage_delay_knob(X + "/O6", label + "/O6")` with X from the NEXT line's `from (\S+), latest bit`, and `text += "  [from X]"`; every other rule None (CA:963-973).
- F rows come from audit_fastfall's return value, not from the log (CA:975-980).
- SIZED_RULES = "AEFHIKLBC" (CA:190): D rows are listed (NEGATIVE, every-constraint list), never sized.
- report.txt: `audits exit: tighten {rc}` (CA:1679); each row's text (CA:1714-1725); every tighten log line containing `not audited`, stripped, under "gaps" (CA:1726). negative_sized.tsv: sized rows sorted by margin, stable on insertion (= log) order (CA:1653-1655).
- So per rule the output is: the margin row's exact text (label, margin), the next line for I, every `not audited` line, the log order of rows, and rc.

## 20.2 A -- how main calls the pairing (T:1994-2106)

- `hop = median_hop(edges)` (T:1998); `sites = request_sites(edges, back, chains)` (T:1999; sorted by `.uor` instance); `link_ps = chain_link_costs(timing.early_edges, chains)` (T:2002); info `link cost    one more link costs {min:.0f}-{max:.0f} ps on this route (LUT + routed hop, {len} chains of 2+ links)` if non-empty (T:2003-2006).
- Per site `(parent, head, tail, links)`, n = len(links), label = parent (T:2009-2012):
  1. `peers = site_peers(edges, S, parent, head, tail, links)`; empty -> `  {label:<22} {n:>2} links   nothing inside {parent} for this request to wait for` (T:2014-2018).
  2. `parent_srcs = cell_boundary(.., parent)`; `upstream_links = upstream_bd_links(parent_srcs)`; `region = (parent,) + upstream_links`; `srcs = cell_boundary(.., region)`; `confine = region if upstream_links else parent` (T:2020-2024).
  3. `res = check(timing, srcs, peers, tail, req_guard, confine)`; pairing "common source"; if None: `res = check_bundled(...same...)`, pairing "bundled channel" (T:2025-2035). Both None -> `  {label:<22} {n:>2} links   nothing outside {parent} reaches its request -- not audited` (gap) (T:2036-2039).
  4. `upstream_lag = upstream_data_lag(timing, back, confine, upstream_links, srcs)` if bundled else 0; `margin, guard, t_e, t_l, pin, s = res[:6]`; `late_src = res[6]` if bundled else s; if upstream_lag: `margin -= upstream_lag; t_l += upstream_lag` (guard NOT recomputed) (T:2041-2048).
  5. `chain_ps = early(s, parent)[tail] - early(s, parent)[head]` if both present, else None (confine = the string parent, a different walk from step 3's) (T:2050-2053).
  6. `base` = first chain in `chains` order with `base.rpartition(".")[0] == parent` if n else None (T:2058-2059); `legacy = chain_ps / n if (chain_ps and n) else hop` (T:2060); `want, per, how = line_links(n, margin, link_ps.get(base), list(link_ps.values()), legacy)` (T:2061-2062).
  7. verdict: want > n -> `PAD to {want} -- VIOLATION`, problems += 1; want == 0 -> `0 links -- the request already trails without help`; want < n -> `tighten to {want}`; else `already exact` (T:2064-2072).
  8. Row (parsed): `  {label:<22} {n:>2} links {shown:>9}   req {t_e:>5}  peak {t_l:>5}  guard {guard:>4}  margin {margin:>6}   {verdict}`, shown = `f"{chain_ps} ps"` or `-` (T:2076-2079). Then (not parsed) `  {'':<22} latest peer: {inst(pin)}`; `priced at {per:.0f} ps/link ({how})` if want != n; `upstream link data lag: {upstream_lag} ps` if non-zero; `paired by common source: {s}` or the three bundled lines (`request from {s}`, `data    from {late_src}`); `paired through upstream link(s) {', '.join(upstream_links)} (common source {s | 'not shared'})` if upstream_links (T:2080-2099).
- Then for base in sorted(chains) whose parent was not a site: `  {base:<22} {len:>2} links   not an outgoing request -- see rule {H if base ends .uack else B or C}` (T:2101-2106).
- Cost: per site, an early and a late CONFINED walk per start in srcs (check walks both for every start; check_bundled early for all, late for all once one start reaches the tail), one more early(s, parent), late(ctl, confine) per upstream controller. Topology parts (site_peers, cell_boundary, request_sites) are (c).

## 20.3 H -- the acknowledge is released after every latch bit has closed (T:2108-2212)

Helpers:
- `latch_enables(edges, ctl)` -> list [(pin, arc)] (T:1307-1329): [] if inst(ctl) matches RE_BD_LATCH `\.(?:lat|ucap)\.(?:pair\[\d+\]|odd)\.u(?:\$LUT[56])?$` (search, T:1257); else every arc (dst, d) of ctl (list order) with dst an input pin of a latch instance; plus, if `dc = dc_link_of(ctl)`, for every arc (lt_in, d1) of ctl into an input pin of `dc.ctl.ult`, every (lt_out, d2) in edges[lt_in], every (dst, d3) in edges[lt_out] with dst a latch input: `(dst, d1+d2+d3)` appended (duplicates kept).
- `dc_link_of(p)` = group 1 of `^(.*?)\.ctl\.ub$` on inst(p), else None (T:1149, 1155-1158). `dc_node(edges, link, name)` = first key of edges (key order) with inst == `link.ctl.name` and is_output, else None (T:1161-1165).
- `latch_data_pins(back, insts, en_pins)` = {p in keys(back) : inst(p) in insts, not is_output(p), p not in en_pins, some driver s in back[p] with not is_const(s) and inst(s) != inst(p)} (T:1332-1342). A SET.
- `loop_wire(edges, inst)` = max w over arcs (d, w) out of `inst/O5` and `inst/O6` with d an input pin of inst; 0 if none (T:1345-1353).
- `out_max(p)` = max weight of p's out-arcs, 0 if none; `out_min(p)` likewise min (inline at T:2130, 2265, 2309, 2436, 2442, 2521, 2530).
- `ack_knob(base, ctl_inst)` (T:1266-1277): base -> `RE_ACK_CHAIN.match(base).group(1) + ".uack"` with RE_ACK_CHAIN `^(.*?)(?:\.(?:one|many\.stage\[\d+\])\.u)?\.uack$` (T:1260); else for suffix in (".ctl.u.u", ".ctl.ub"): ctl_inst ends with it -> same on `ctl_inst[:-len(suffix)] + ".uack"`; else None.
- `earliest_disturbance(timing, start, targets, skip, falls)` -> (hit, best) (T:1402-1436):
  ```
  best = {start: 0}; heap = [(0, start)]; hit = None
  while heap:
      t, s = heappop(heap)                       # (t, pin-string) order
      if t > best.get(s, t): continue
      table = (early_fall(s) if falls else early(s)) if s == start else early_any(s)     # unconfined
      for pin, d in table.items():
          at = t + d
          if pin in targets and (hit is None or at < hit): hit = at
          if pin in S and pin != s and not skip(pin) and at < best.get(pin, inf):
              best[pin] = at; heappush(heap, (at, pin))
  ```
  No early exit: every non-skipped state node reachable this way is labelled. `hit` and `best` (as a membership set) are unique whatever the pop/scan order (research/tools/ca_fast.py:889-897, which replaces it under CA_FAST: same values, scans only each table's stop entries and nearest target).

Steps:
1. `t_elem = sdf_delay_element(SDF) or 274` (T:2112) (also rule I's).
2. `ack_chains`: for (base, links) in chains (dict order) with base ending ".uack": `head, tail = chain_endpoints(..)`; for ctl in back.get(head): `ack_chains[ctl] = (base, head, tail)` (later base overwrites) (T:2113-2119).
3. `controllers = sorted(s in S : latch_enables(edges, s) non-empty)` (T:2120; Python str order = code-point = byte order for these ASCII names; every later `sorted` of names likewise); none -> `  no bd_latch in this design` (T:2121-2122).
4. Per ctl (sorted): `enables = latch_enables(edges, ctl)`, `en_pins`, `insts = {inst(p)}`, `label = inst(ctl)` (T:2124-2127);
   `t_en = max(d + out_max(p) for (p, d) in enables)` (T:2130-2131);
   `d_pins = latch_data_pins(back, insts, en_pins)`; empty -> `  {label:<40} {len(insts):>2} latch LUT(s)   no data input that anything drives -- nothing to hold`, next (T:2132-2136);
   `own(p) = inst(p) in insts` (T:2138-2139).
5. Line: dc = dc_link_of(ctl). dc: `base = dc + ".uack"` if in chains else None, `head, tail = chain_endpoints(chains[base])` or (None, None) (T:2141-2146). Muller: `base, head, tail = ack_chains.get(ctl, (None,)*3)` (T:2147-2148). `n = len(chains[base])` if base else 0 (T:2149).
6. `t_exit` = 0 if no tail; dc: `dc_ack_exit(timing, dc, tail, dc)` = `early(b, dc)[a] + early(a, dc)[tail]` with b, a = dc_node(dc, "ub"/"ua"), 0 if any missing (T:1168-1179); Muller: `early_fall(ctl, base[:-5]).get(tail, 0)` (confined to the link prefix) (T:2150-2155).
7. `t_int, reached = earliest_disturbance(timing, ctl, d_pins, own, falls = dc is None)` (T:2159-2160).
8. `t_ext`: for dp in d_pins (SET), for s in starts_reaching(back, dp, S) (SET), skip s in reached or own(s); `at = early(s).get(dp)` (unconfined); keep the first strict minimum of `t_exit + at`, `ext_src = s` (T:2166-2173).
9. `arrivals = [(t_int, "sender"), (t_ext, "outside")]` minus None entries; empty -> `  {label:<40} {len(insts):>2} latch LUT(s)   no path from this node back to its own data -- not audited` (gap), next (T:2174-2179).
10. `t_d, via = min(arrivals)` -- tuple min: on equal t, "outside" < "sender" wins (T:2180).
11. `guard = g(t_en)`; `margin = t_d - t_en - guard` (T:2181-2182). (Guard on the ENABLE time, not on t_d.)
12. `want, per, how = rule_h_links(n, margin, link_ps.get(base), list(link_ps.values()), t_exit, t_elem)` (legacy `t_exit / n` if n and t_exit else t_elem) (T:2187-2188); `knob = ack_knob(base, label)` (T:2189).
13. verdict (T:2190-2203): want > n -> base: `PAD to {want} -- VIOLATION`; no base, knob: `PAD to {want} -- VIOLATION (no DACK line routed; priced at {per:.0f} ps per link)`; neither: `VIOLATION -- no DACK line here to pad`; problems += 1. Else no base -> `ok`; want == 0 -> `0 links -- the sender is slow enough on its own`; want < n -> `tighten to {want}`; else `already exact`.
14. Row (parsed): `  {label:<40} {n:>2} links   enable {t_en:>5}  data {t_d:>5} ({via})  guard {guard:>4}  margin {margin:>6}   {verdict}` (T:2206-2208). Then `  {'':<40} data released at {ext_src}` if via == "outside"; `  {'':<40} priced at {per:.0f} ps/link ({how})` if base and want != n (T:2209-2212).
- Sources: early_fall(ctl) or early(ctl) per controller (unconfined, Dijkstra start); early_any(s) for every state node any controller's Dijkstra labels (cached per run: <= |S| walks); early(s) per external start of a latch data pin; one confined early_fall / two confined early per controller for t_exit.
- Cost: (a) walks as listed; plus per controller one Dijkstra over the state graph whose arcs are the stop entries of the walk tables, O(sum of table sizes scanned) per controller in the Python loop (it scans whole tables). The full-closure labelling is the dominant term; a port can precompute per state node its stop entries once and its nearest target per controller.

## 20.4 I -- the stage closes only after the data it holds has arrived (T:2214-2357)

`stage_delay_knob(up, ctl)` -> (knob, chain base) or None (T:1280-1304): `link_of(x)` = inst(x) minus suffix ".ctl.u.u" or ".ctl.ub", else None. up's link None -> None. `base = link + ".rdly"`. ms = RE_PIPE_STAGE `^(.*)\.many\.stage\[(\d+)\]\.u$` (T:1263) on up's link, mc on ctl's link (or ""): same pipe and mc index == ms index + 1 -> `(pipe + ".sdelay", base)`; ms -> `(pipe, base)`; else `^(.*)\.one\.u$` -> (group 1, base), or (link, base).

Steps:
1. `FF_all = fastfall_side_arcs(edges)` (T:2236). `i_early(up) = early(up)`, `i_lat(up) = {inst(p) : (p,_) in latch_enables(up)}`, cached (speed only, T:2242-2254).
2. Per ctl in controllers (sorted), with enables / en_pins / insts / label / d_pins as in H; skip silently if d_pins empty (T:2256-2263).
3. `t_close_rel = min(d + out_min(p) for (p, d) in enables)` (T:2265-2266).
4. `feeders = ∪_{dp in d_pins} {s in starts_reaching(back, dp, S) : s in S and inst(s) matches RE_BD_LATCH}` (T:2271-2274).
5. `ups = [up in controllers (sorted) : up != ctl, ctl in early(up), some f in feeders with inst(f) in i_lat(up)]` (T:2275-2277). Empty -> `  {label:<40} data enters from outside the design, or from no link stage that also requests -- not audited` (gap), next (T:2278-2281).
6. dc = dc_link_of(ctl). Per up in ups (T:2284-2319):
   - `t_rise = early(up)[ctl]`;
   - dc: `t_close = t_rise + t_close_rel`; Muller: `t_ack = early(ctl).get(up)`, `t_fall = early_fall(up).get(ctl)`, skip up if either None; `t_close = t_rise + t_ack + t_fall + t_close_rel`;
   - `own_lat = {inst(p) : latch_enables(up)}`; `l_up = late(up)`; for f in feeders with inst(f) in own_lat and f in l_up: `l_f = late(f)`; for dp in d_pins with dp in l_f: arrival `(l_up[f] + l_f[dp] + out_max(dp) + loop_wire(inst(dp)), dp)`; none -> skip up;
   - `t_data, dpin = max(arrivals)` (tuple max: ties -> larger pin string; order-free); `guard = g(t_data)`; `margin = t_close - t_data - guard`; keep the first strict minimum over ups (sorted order) as `worst = (margin, guard, t_close, t_data, up, dpin)`.
7. worst None -> `  {label:<40} no upstream node both requests and feeds this latch -- not audited` (gap) (T:2320-2323).
8. `knob = stage_delay_knob(up, ctl)`; `n = len(chains.get(knob[1], ()))` if knob else 0; `fast = knob and any(RE_LINK base of dst == knob[1] for (_, dst) in FF_all)`; `per = (1 if fast else 2) * t_elem` (int); `want = max(0, n - int(margin // per))` if margin >= 0 else `n + ceil(-margin / per)` (int // int floors; `/` true division) (T:2325-2335).
9. `owned = knob and knob[0].endswith(".sdelay")` (T:2340). Verdict (T:2341-2351): margin < 0 -> `PAD to {want} -- VIOLATION` if knob else `VIOLATION -- no request line between them to pad`, problems += 1; elif no knob -> `ok`; elif want < n -> `tighten to {want}` if owned else `{n - want} link(s) of slack on {knob[0]}`; else `already exact`.
10. Row (parsed): `  {label:<40} {n:>2} links   close {t_close:>5}  data {t_data:>5}  guard {guard:>4}  margin {margin:>6}   {verdict}`; next line (parsed for the knob): `  {'':<40} from {inst(up)}, latest bit {dpin}` (T:2354-2357).
- Sources: early(up), early_fall(up), late(up) per controller; late(f) per feeder latch output (unconfined). Cost: (a) walks + an O(|controllers|^2) pair scan (membership in early tables, topology-like (c)).

## 20.5 F -- a fast-fall line is flushed before its input can rise again (T:2359-2400; audit_fastfall T:728-800)

`link_pins(edges, back)` (T:712-725): over set(edges) ∪ set(back) (SET order): for RE_LINK instances, `output_of[inst] = p` (is_output; last wins), else `inputs_of[inst].append(p)`. `arc_of(a, b) = max(d : (b, d) in edges[a])`, None if none (T:736-737).

audit_fastfall(edges, back, chains, timing) -> rows (T:728-800):
1. `side_by_base[RE_LINK base of dst] += [(src, dst)]` for every FF arc (T:731-735).
2. Per base in sorted(side_by_base): `links = chains.get(base, [])`; `head, tail = chain_endpoints(links)`; `srcs = {src}`; `|srcs| != 1` or head/tail None -> row `(base, len(links), f"side taps from {len(srcs)} nets", None, None, None)` (T:740-747).
3. `src` = the tap net; `late = timing.late(src)` (unconfined); `fall = prev = None`, `t_flush = 0`. For i, inst in enumerate(links) (T:748-785):
   - `ins = inputs_of[inst]`, `out = output_of[inst]`; missing -> fall = None, stop;
   - for ip in ins with `arc = arc_of(ip, out)` not None, for sp in back[ip]: (i > 0 and sp == prev) -> ripple: `r = fall + (arc_of(sp, ip) or 0)`, ripple_in += r, cand += r + arc; elif sp == src -> tap: `w = arc_of(sp, ip) or 0`, tap_in += w, cand += w + arc; elif i == 0 and ip in late -> cand += late[ip] + arc;
   - no cand -> fall = None, stop;
   - if ripple_in and tap_in: `t_flush = max(t_flush, max(ripple_in) - min(tap_in))`;
   - `fall, prev = min(cand), out`; `t_flush = max(t_flush, fall)`.
4. `t_exit = timing.early_fall(src).get(tail)` (unconfined); fall None or t_exit None -> row reason `chain not traceable in the SDF` (T:786-790).
5. `t_back = shortest_to(edges, tail, src)` (full graph, through S); None -> reason `no path from the tail back to its input` (T:791-795).
6. `t_reuse = t_exit + t_back`; `guard = g(t_flush)`; row `(base, len(links), t_flush, t_reuse, guard, t_reuse - t_flush - guard)` (T:796-799). All values order-free (min / max).

main (T:2374-2400): header only if rows. Per row in order: margin None -> `  {base:<40} {reason} -- not audited` (gap), problems += 1; margin < 0 -> `  {base:<40} {n:>2} links   flushed {t_flush:>5}  reusable {t_reuse:>5}  guard {guard:>4}  margin {margin:>6}   VIOLATION`, problems += 1. Then the 3 smallest margins >= 0 (stable sort on margin over row order) with `   ok`; then `  {len(rows)} fast-fall lines audited; worst margin {m or 'n/a'} ps{' (' + base + ')' if any}`, worst = first strict minimum over rows with a margin.
- corner_audit ignores these log lines (section F skipped, CA:957) and takes each row with a margin as key `F {base}`, margin int, knob None, text `"%s %d links flushed %d reusable %d guard %d margin %d" % (base, n, t_flush, t_reuse, guard, margin)` (CA:975-980).
- Sources: per FASTFALL line one late(src), one early_fall(src) (unconfined), one Dijkstra (shortest_to, early exit). Cost (a); the per-stage scan is O(arcs of the line).

## 20.6 L -- the latch has followed its input before it can close again (bd_link_dc only) (T:2402-2455)

1. `dcs = [ctl in controllers (sorted) : dc_link_of(ctl)]`; header if non-empty (T:2412-2416).
2. Per ctl: `link`, `label = inst(ctl)`, `lt = dc_node(link, "ult")`, `ld = dc_node(link, "uld")`, enables, insts. lt or ld None or no enables -> `  {label:<40} controller incomplete in the SDF -- not audited`, problems += 1 (T:2417-2427).
3. `t_ld = early(lt, link).get(ld)`, `t_b = early(ld, link).get(ctl)` (confined to the link); None -> `  {label:<40} lt -> ld -> b path not routed -- not audited`, problems += 1 (T:2428-2433).
4. `t_close = t_ld + t_b + min(d + out_min(p) for (p, d) in enables)` (T:2436-2438).
5. `t_follow = max(late(lt, link).get(p, 0) + out_max(p) + loop_wire(inst(p)) for (p, _) in enables)` (T:2441-2445).
6. `guard = g(t_follow)`; `margin = t_close - t_follow - guard`; verdict `VIOLATION -- add LDN to this link` (problems += 1) if margin < 0 else `ok` (T:2446-2452).
7. Row (parsed): `  {label:<40} {len(insts):>2} latch LUT(s)   reclose {t_close:>5}  follow {t_follow:>5}  guard {guard:>4}  margin {margin:>6}   {verdict}` (T:2453-2455). No knob.
- Sources: early(lt, link), early(ld, link), late(lt, link) per dc controller: 3 confined walks. Cost (a), small.

## 20.7 K -- the latch has captured its input before the request closes it (bd_link_dc only) (T:2457-2552)

1. Header if dcs (T:2472-2475). Per ctl in dcs: link, label, enables, en_pins, insts, d_pins (as H) (T:2476-2482).
2. `d_drivers = {s in back[dp] : dp in d_pins, not is_const(s)}`; `b_inputs = [p in keys(back) : inst(p) == inst(ctl), not is_output(p)]`; `outside = {s in back[p] : p in b_inputs, not is_const(s), not inst(s).startswith(link + ".")}` (T:2483-2488).
3. `shared(a, b)` = number of leading equal "."-separated components (T:2490-2496). `scored = sorted(((max(shared(inst(s), inst(d)) for d in d_drivers, default 0), s) for s in outside if not RE_DC_ACK.search(inst(s))), reverse=True)` with RE_DC_ACK `\.uack\.chain\.g\[\d+\]\.u$|\.ctl\.ua$` (T:1152, 2500-2504); `top = [s : (k, s) in scored, k == scored[0][0], k > 0]` (T:2505).
4. d_pins empty or `len(top) != 1` -> `  {label:<40} cannot tell the request from the acknowledge among b's inputs -- not audited`, problems += 1 (T:2506-2510).
5. `req_src = top[0]`; `t_req = early(req_src).get(ctl)` (unconfined); None -> `  {label:<40} {inst(req_src)} does not reach b -- not audited`, problems += 1 (T:2511-2517).
6. worst = first strict minimum over: (p, d) in enables (list order); `t_close = t_req + d + out_min(p)`; dp in d_pins (SET) with inst(dp) == inst(p); drv in back[dp] (SET), not const: `t_data = dict(edges[drv]).get(dp, 0) + out_max(dp) + loop_wire(inst(p))` (dict(): the LAST arc drv -> dp in list order); `guard = g(t_data)`; `margin = t_close - t_data - guard` (T:2518-2536).
7. None -> `  {label:<40} no data pin paired with the request -- not audited`, problems += 1 (T:2537-2541).
8. verdict: margin < 0 -> `VIOLATION -- the request from {inst(req_src)} needs {-margin} ps more lead`, problems += 1; else `ok` (T:2543-2548).
9. Row (parsed): `  {label:<40} {len(insts):>2} latch LUT(s)   close {t_close:>5}  data {t_data:>5}  guard {guard:>4}  margin {margin:>6}   {verdict}`; then `  {'':<40} request {inst(req_src)}, latest bit {dpin}` (T:2549-2552). ORDER HAZARD: on a margin tie the printed close / data / bit follow set order (the margin does not).
- Sources: one early(req_src) per dc controller. Cost (a) + direct arc reads.

## 20.8 B -- the RAM boundary, against the vendor's own setup windows (T:2554-2624)

1. `rams = [inst : celltype[inst] contains "RAMB"]` (celltype order = SDF parse order) (T:2555); none -> `  no RAM in this design` (T:2559-2560).
2. `ram_ports = [(ram, "CLKARDCLK", T_SU, "usetup", "") for ram in rams] + [(ram, "CLKBWRCLK", T_SU_B, "usetup_b", " port B") for ram in rams if some non-const driver of ram/CLKBWRCLK in back]` (T:2561-2564). `ram_pins[ram]` = pins of ram among keys(back), back order (T:2566-2572).
3. Per port: `clk = ram/clkpin`; `payload = sorted({p in ram_pins[ram] : port(p) starts with a key of tsu})` (T:2574-2576); clk not in back -> `  {ram}: clock pin not driven?`, next (T:2577-2579).
4. `srcs = starts_reaching(back, clk, S)` (T:2580). `guard_of(p, t) = tsu[k] + SLACK + RAM_GUARD` for the first key k (dict order) with port(p).startswith(k), else `200 + SLACK + RAM_GUARD` (T:2582-2587). Flow: 566 / 737 / 532 + 400 = 966 / 1137 / 932, independent of t.
5. `res = check(timing, srcs, payload, clk, guard_of)` (unconfined) (T:2589): over s in srcs (SET), `t_e = early(s)[clk]` (skip s if absent), p in payload (sorted) with p in late(s): `margin = t_e - late(s)[p] - guard_of(p)`; first strict minimum (T:992-1010).
6. None -> 4 lines starting `  {ram}{tag}: no common source between the clock and the payload` (no margin; not counted) (T:2590-2594).
7. Else `state = ok | VIOLATION` (margin < 0: problems += 1); row (parsed): `  {ram}{tag}: clk {t_e} ps, latest payload {port(pin)} {t_l} ps, t_su {guard} -> margin {margin} ps  {state}` (T:2596-2601). Label = ram for BOTH ports (port B's first token is the ram name), so port B rows get key `B {ram} #2` (all port A rows print first). ORDER HAZARD: on a margin tie, t_e / t_l / guard / port follow `srcs` set order.
8. `  {'':<{len(ram)}}  both measured from {s}` (T:2605).
9. Setup line: first base in `chains` order ending with `setup_sfx` and with `ram.startswith(base.rpartition(".")[0] + ".")` (T:2607-2609). If found: nn = its length; `h, t = chain_endpoints`; `chain_ps = early(st)[t] - early(st)[h]` for the FIRST st in srcs (SET order) reaching both (and nn > 0), else None (T:2613-2618); `want, per, how = rule_b_links(nn, margin, link_ps.get(setup), list(link_ps.values()), chain_ps, hop)`; `  {'':<{len(ram)}}  sized for this route: {want} links (one link is {per:.0f} ps here, {how})` (T:2619-2624). Not parsed.
- Sources: early(s) and late(s) (unconfined) for every start in the clock pin's cone. Cost (a), |cone| walks per port.

## 20.9 C -- clock-to-out: the acknowledge must trail the read data (T:2626-2713)

1. `co = [base in chains (dict order) : base ends ".uco"]` (T:2629); none -> `  no clock-to-out line in this design` (T:2630-2631). Row ORDER follows `chains` order (part 10.14).
2. Per base: `links`, `head, tail = chain_endpoints(links)`; `parent = base.rpartition(".")[0]`; `own = [r in rams : r.startswith(parent + ".")]` (T:2633-2655).
   - len(own) > 1 -> `  {base}: {len(own)} RAMs inside {parent} -- cannot tell which one this line belongs to`, problems += 1 (T:2656-2660).
   - no ram or head None -> `  {base}: cannot pair with a RAM in its own instance ({parent})`, problems += 1 (T:2661-2666).
3. `srcs = starts_reaching(back, head, S)`; `best = min(early(s)[tail] - early(s)[ram/CLKARDCLK] : s in srcs reaching both)` (unconfined; order-free) (T:2667-2674); None -> `  {base}: no path from the RAM clock to the acknowledge` (not counted) (T:2675-2677).
4. `margin = best - T_CO - SLACK` = best - 2454 (no RAM_GUARD) (T:2678); `want, per, how = rule_c_links(len(links), margin, link_ps.get(base), list(link_ps.values()), best)` (legacy best / n, floor 1) (T:2679-2680); margin < 0: problems += 1 (T:2681-2683).
5. Row (parsed): `  {base}: {len(links)} links, ack trails the clock edge by {best} ps, t_co {T_CO} -> margin {margin} ps  {state}`; then `  {'':<{len(base)}}  sized for this route: {want} links (one link is {per:.0f} ps here, {how})` (T:2685-2688).
6. `hold_lb = 2 * best`; `worst_hold = max(T_HOLD.values()) = 667`; `hstate = ok` if hold_lb >= 667 else `TOO SHORT` (problems += 1); `  {'':<{len(base)}}  hold is bounded below by 2x that: {hold_lb} ps vs {worst_hold} ps needed  {hstate}` (no "margin" token: not a constraint) (T:2707-2713).
- Sources: early(s) per start in the uco head's cone. Cost (a).

## 20.10 D -- the select is stable before the request edge that samples it (T:2715-2834)

`orig_ports(cell)` = {"I<j>": "A<k>"} for k = 1..6 whose `X_ORIG_PORT_A<k>` fully matches `I\d+` (later k overwrites) (T:1693-1710).
`select_consumers(jpath)` (T:1713-1779): None if jpath missing; cells = canon_routed_cells(first module's cells); for each cell name (JSON order) matching `^(.*)\.(u(?:\$LUT\d+)?|uack|uj0|uj1)$`, `tag` with `$LUT\d+` stripped, `by_parent[parent][tag].append(name)`. For parent in sorted(by_parent):
- "u" and "uack" present: req = [`cn/ports["I0"]`], sel = [`cn/ports["I1"]`] over cn in tags["u"] (where present); both non-empty -> ("bd_steer", parent, req, sel);
- "uj0" and "uj1": over cn in tags["uj0"] + tags["uj1"]: req from I1, sel from I2 -> ("bd_mux", parent, req, sel).
A parent may yield both (steer first).

Steps:
1. `t_elem = sdf_delay_element(SDF)`; None -> 274 and `  element cost: no bd_delay chain in this design to measure, falling back to {t_elem} ps/link -- ...`; else `  element cost: {t_elem} ps per bd_delay link, measured off this route's own chains (median LUT arc + median hop)` (T:2723-2731). (No `or`: here a 0 stays 0.)
2. `consumers = select_consumers(jpath)` (jpath from step 20.0.3); None -> `  no routed netlist at {jpath} -- ... rule D did not run. This is a gap, not a pass.`; [] -> `  no bd_steer or bd_mux instance in this design` (T:2732-2738).
3. Per (kind, parent, req_pins, sel_pins) (T:2742-2750): best = None; for rp in req_pins (list order): `srcs = starts_reaching(back, rp, S) ∪ ⋃_{sp} starts_reaching(back, sp, S)`; `res = check_bundled(timing, srcs, sel_pins, rp, req_guard)` (unconfined: `t_e = min_s early(s)[rp]`, worst over s, p of `t_e - late(s)[p] - g(late(s)[p])`, T:1054-1073); keep the first strict minimum over rp.
4. `label = f"{parent} ({kind})"`; best None -> `  {label:<32} no source reaches both the select and the request that samples it -- not audited` (gap, not counted) (T:2751-2755).
5. `margin, guard, t_e, t_l, sel_pin, req_src, sel_src = best` (T:2756). t_e is a minimum and, since t + g(t) is strictly increasing, t_l and guard are fixed by the margin: the row's numbers are order-free; sel_pin / req_src / sel_src are not (set order on ties).
6. margin < 0: `need = ceil(-margin / t_elem)`; `pads[link] = max(..)` for `link` = RE_SEL_LINK `(?:^|\.)(ulink_[A-Za-z0-9_]+)\.` on req_src (PADS output only, not in the flow); verdict `PAD by {need} bd_delay element(s) ({t_elem} ps ea) -- VIOLATION`; problems += 1; `worst_pad = max(need)` (T:2770-2782). Else `slack = int(margin // t_elem)`; verdict `{slack} bd_delay element(s) ({t_elem} ps ea) of slack` if slack else `no slack, but not a violation` (T:2783-2786).
7. Row (parsed; label = parent): `  {label:<32} req {t_e:>5}  sel {t_l:>5}  guard {guard:>4}  margin {margin:>6}   {verdict}`; then `latest select pin: {sel_pin}`, `paired as one bundled channel (no common source):`, `  request from {req_src}`, `  select  from {sel_src}`, each prefixed `  {'':<32} ` (T:2787-2795).
8. `--select-pads` file: not in the flow (T:2796-2799). If worst_pad: 7 fixed text lines starting `  worst case would need SELECT_PAD (bdc/emit.py) >= {worst_pad} to clear this SCREEN on this route` (no "margin" token) (T:2800-2829). Nothing goes to `sized` (T:2830-2834).
- Sources: early(s) for every start in each request pin's + select pins' cones, late(s) for every one of them. Cost (a); the start sets are (c).

## 20.11 Tail and exit code (T:2836-2862)

> TARGET (60.2 b): rc >= 2 gates; rc 1 is 1 on every corpus round, clean ones included (D and raw A rows), so it cannot gate as it stands.

`--emit`: not in the flow. Then an empty line and either `{problems} boundary/boundaries do not meet their constraint as routed.` + 2 lines, rc 1, or `Every boundary meets its constraint on this route. ...` (3 lines), rc 0. rc 2 only from 20.0. problems counts: A/H `want > n`; I, B, C, D, F, L, K `margin < 0`; C hold TOO SHORT and unpairable lines; F / L / K `not audited` rows (A, H, I, D `not audited` rows are NOT counted). An exception (e.g. walk's RuntimeError) propagates out of CA.worker (only SystemExit is caught, CA:341-346).

## 20.12 Sources per run (the walks main asks for), by rule

| rule | walks (graph, sense, confine) | sources |
|---|---|---|
| A | early + late, confined to region / parent | every start of every request site's cell boundary (+ upstream link controllers) |
| H | early_fall / early (start), early_any (every labelled state node), early (external starts), confined early_fall / early for t_exit | ≈ all of S once (cached), + controllers, + external data starts |
| I | early, early_fall, late of each controller; late of each feeder latch output | controllers + latch outputs |
| F | late, early_fall from each tap net; one Dijkstra tail -> tap | FASTFALL lines |
| L | early x2 + late, confined to the link | dc controllers |
| K | early | dc controllers |
| B | early + late | every start in each RAM clock pin's cone |
| C | early | every start in each uco head's cone |
| D | early + late | every start in each select consumer's request and select cones |

All tables are cached in Timing per (start, confine) for the whole run, so a start shared between rules is walked once per graph. Every walk is one O(V+E) pass (part 10.10); the only non-walk super-linear pieces are H's per-controller Dijkstra over S (20.3) and I's controller-pair scan (20.4).
