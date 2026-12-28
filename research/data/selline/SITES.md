# SITES: every place that assumes ONE request line per mux (helper selline, 12-23)

Checkout: origin/claude/research 8cca605118d (worktree /tmp/bot/tmp/wt_sel). Line numbers are at that commit.
Searched by me (tighten.py, corner_audit.py, emit.py, compute.py, skew.py 895-935) and by a read-only sub-search over
the rest of the brief's list plus a tree-wide grep for `.uor`, `umux`, `bd_mux`, `bdc_muxn`, `uj0`, `either`.

## The new naming (what every site below is judged against)

    <cell>.uj0 / .uj1          (bd_mux)      joins, UNCHANGED names and pins
    <cell>.uj<k>.u, .ua<k>.u   (bdc_muxn)    joins / acks, UNCHANGED
    <cell>.uxa / .uya          (bd_mux)      acks, UNCHANGED
    <cell>.uleg<k>.uor         NEW           leg k's request anchor (LUT1 on j_k)
    <cell>.uleg<k>.udly        NEW           leg k's line (bd_delay / bd_delay_gated), elements .udly.chain.g[i].u
    <cell>.uzor                NEW           the OR behind the lines -> z_req
    sizes key                  BD_SZ_<PFX>_<CELL>_ULEG<k>   (was BD_SZ_<PFX>_<CELL>; DELAY param -> DELAY0..DELAY<n-1>)

Keeping the joins at cell level (not inside the leg) is deliberate: select_consumers(), rloc_stamp's join grouping,
skew's RE_MUX_J and muxn_decode_sites' joins keep matching with no change.

A request site is now (parent = `<cell>.uleg<k>`, head, tail, links): `parent` stays the SIZING KNOB, but the cell whose
outputs are the data peers and whose boundary is the timing region is `<cell>` (tighten.site_cell). A leg's peers drop
every leg's anchor / line, whatever reaches any leg's anchor without crossing storage (bd_mux's joins) and whatever
only ANOTHER leg's join drives (that input's acknowledge C-element: tighten.other_leg_outs, added in v2); the leg's own
acknowledge and a bdc_muxn's index decode (behind its bd_c2 join) stay peers exactly as at the one-line cell.
And A' / A'm / A'j measure leg k only from launches whose request reaches leg k's join directly (input k's link, the
select's link: tighten.leg_launch_filter); another input's link reaches leg k only a lap later.

## A. Must change (silent loss of a check or of sizing otherwise) -- all changed in keep/patches

| file:line @8cca605 | today | with legs, unchanged code would |
|---|---|---|
| cells/verify/tighten.py:929-947 site_peers | peers = outputs under `parent.` | find NO peers (udat is not under the leg): rule A prints "nothing inside ... to wait for" and never sizes the line |
| cells/verify/tighten.py:2079-2092 (rule A loop) | cell_boundary / confine / timing.early(s, parent) on `parent` | confine the walk to the leg (no data path at all) |
| cells/verify/tighten.py:906-926 downstream_of | "inside the cell" = under `parent.` | stop at the leg: uzor not seen as downstream |
| cells/verify/tighten.py:1847-1950 muxn_decode_sites (1917) | requires `parent + ".uor"` | match no bdc_muxn: rule E's decode check (BD_SKEW_MUXN, on by default in auto_size.sh:178-186 / size_step.sh:26) silently checks nothing |
| research/tools/corner_audit.py:1051-1062 _outs_under, 1112-1136 (A' / A'm site) | cand / boundary / region / downstream on `parent` | empty peers -> `return None`: A' and **A'm (the row that sizes if_loop_3's line) disappear** |
| same, with the cell = the mux but the other input's acknowledge left a peer (selline v1) | A'm's `unc` (peers no common source reaches) includes in_m_ack = C(j_m, z_ack): j_m reaches it but not leg k's tail | `foreign()` sees the consumer's ack line and the reset FF reach that peer from outside the region: **A' refused at every mux leg with an A'm row** (v1 lost all A'm mux rows of collatz and if_loop_3 on routed designs; unit tests did not see it) -> tighten.other_leg_outs, filtered in site_peers, A' / A'm and A'j |
| research/tools/corner_audit.py:1577-1640 (rule_a_joined, A'j) | same | same: A'j disappears |
| research/tools/corner_audit.py:2108-2126 select_path_macros | protects `UMUX\d+` from shortening | stop protecting the mux lines (`..._UMUX3_ULEG0` does not fullmatch) |
| research/tools/corner_audit.py:1199-1203 (A'm launch loop), 1641-1645 (A'j srcs) | every upstream link of the cell launches | size the cheap leg from another input's datapath through a lap (the coupling the change removes) -> leg_launch_filter |
| research/tools/auto/cycle_macros.py:45-49 (AUTO_TRIM_SCOPE=cycle, on in the flow) | instance X -> BD_SZ_..._X | never list a mux's legs: mux lines silently never trimmed after the late overbuild -> X_ULEG<k> |
| cells/verify/skew.py:905-910 (STEER_SELF producers) | a `.uor` with one input = a producer | count every leg anchor as a producer (harmless today only because udat is never under a leg; excluded explicitly) |
| bdc/emit.py:721-800 (MUXN_HEADER, emit_muxn), 5441-5476 (_op_mux) | one `uor` + `udly`, `.DELAY(d)`, one `self.delay(inst)` | (the generator itself) |
| bdc/compute.py:65-71 request_delay | the one line of a cell | leg_delay(k) added beside it |
| cells/rtl/bd_mux.v | z_req = delta(j0 + j1) | (the cell itself) |
| cells/tb/tb_mux.v:43 | `.DELAY(4)` | fail to elaborate (parameter gone): extended, see TESTS |
| cells/verify/soak_top.v:137 | `.DELAY(`BD_SZ_UMUX)` | fail to elaborate (loud) -> DELAY0/DELAY1 from BD_SZ_UMUX_ULEG0/1 |
| cells/verify/lutcost.py:118-124 | mux8 = 13 LUTs, `.DELAY(4)` | wrong count / fail to elaborate -> 2+2+4+4+1+2+4 = 19 at DELAY0 = DELAY1 = 4 |
| cells/verify/test_muxn_sites.py:38-40 | synthetic netlist with `P.uor` | keep passing on the old naming while real designs match nothing -> leg naming |

## B. Diagnostics that would silently drop a mux (changed where cheap; else listed for the landing)

| file:line | assumption | effect |
|---|---|---|
| cells/gls/gen_cycle.py:162, 177-180 (doc 42-45, 115) | `(u\w+)\.udly\.chain\.s\[` and one `<inst>.either` | mux legs drop out of delay_info / probes. A gcd-only measurement instrument with no caller in the tree: listed, not patched |
| research/tools/fifteen/select_arrival.py:47-48, 69-75; mux_settle.py:54-56, 77-83, 91-97 | `.either`, `.j0/.j1`, `\.udly\.chain\.s\[` under the mux | mux windows lost ("net not in the dump"). Research diagnostics, not in the flow: listed, not patched |
| research/tools/itercost/line_account.py:203-212, 223-226, 261, 303-306, 530 | site cell = parent; `_UMUX\d+$` label | empty A trace for a leg. Diagnostic: listed |
| research/tools/eventgraph/sizewhatif.py:74, 81-100 | `insts.get(MACRO minus prefix)` top-level only | leg sizes silently not modelled. Memo-key dir (eventgraph): listed for the landing |
| cells/verify/chain_dist.py:56-58, cells/hw/chain_regions.py:65-67 | centroid over `parent.` | centroid of a leg, not the mux. Placement diagnostics: listed |
| cells/verify/rloc_dist.py:35, 107 | `\.(?:uj0|uj1|u)/A\d$` | unchanged names: still works |
| cells/verify/test_rloc_stamp.py:35-37, 75, 89; cells/verify/test_skew_walk.py:201 | synthetic `umux.uor.u`, `K.umux.uj1` | still green; uj names unchanged; `umux.uor` is a dead fixture name (listed) |
| research/tools/regionmon/gen_region_mon.py:77, gen_stage_mon.py:182 | `<r>.either` | only if a region is a mux (never today) |

## C. Already right with the leg naming (checked)

- tighten.py:1161-1196 request_sites: one site per `uleg<k>.uor`, chain `<cell>.uleg<k>.udly` (rpartition = the leg);
  `uzor` is not an anchor. tighten.py:1778-1845 select_consumers: uj0 / uj1 stay at cell level.
- tighten.py:786-862 audit_fastfall (rule F): per chain base with side taps -> one row per leg; t_reuse walks
  tail_k -> uzor -> ... -> leg k's own input (shortest_to), i.e. the next token through input k (see CELL.md 3).
- corner_audit.py:2065-2091 knob_of_base: `<cell>.uleg<k>.udly` -> `<cell>.uleg<k>` -> macro `..._<CELL>_ULEG<k>`;
  research/tools/auto/trim_lines.py:35-52 and research/tools/inplace/size_io.py:35 use the same mapping.
- cells/hw/gen_bench.py:133, 1426-1450: reads `parameter DELAY_<X>` off the kernel, spells BD_SZ_BRIDGE_I_UDUT_<X>:
  DELAY_UMUX3_ULEG0 -> BD_SZ_BRIDGE_I_UDUT_UMUX3_ULEG0 = tighten's macro('bridge_i.udut.umux3.uleg0'). Same for
  bdc/emit.py emit_top (BD_SZ_UUT_...).
- auto_size.sh:261, 364; size_step.sh: macro-generic (`BD_SZ_BRIDGE_I_UDUT_[A-Za-z0-9_]+`).
- research/tools/inplace/start_sizes.py:22 (`_UMUX\d` unanchored: legs still count as MUX/MERGE start kind);
  research/tools/fifteen/budget.py:22, 50; research/tools/itercost/categorize.py:58, 72 (`uzor` counted as handshake).
- cells/hw/rloc_stamp.py:213 (each leg line its own bddly_ group), 282-285 (joins `.uj0/.uj1`: unchanged names).
- skew.py:1045 RE_MUX_J `\.uj[01]/O6$`, 1052-1053, 1078-1083 (join pin order unchanged), 1335.
- ca_fast.py: memoizes request_sites / site_peers / select_consumers / muxn_decode_sites by argument: inherits.
- cells/gls/ps/gen_runt_mon.py:147, 171; gen_absguard.py / gen_cmpguard.py (not muxes); research/tools/eventgraph
  search.py:58, whatif.py:23, 71, 122, 150, cycdecomp, rfloor (prefix / module-type based).
- signoff_size.py, signoff_audit.py, signoff_netsplit.py, signoff_joindip.py, size_io.py, race_pad.py, race_find.py,
  station_row.py, ce_return.py, ceret_gate.py, corner_sdf.py: no mux-line names at all.

## D. Old specs fail loudly

- A sizes file written for the one-line cell defines BD_SZ_..._UMUX<n>; the new top reads ..._UMUX<n>_ULEG<k>. To make
  that loud (not silently the placeholder), the emitted tops (bdc/emit.py emit_top, cells/hw/gen_bench.py) refuse an
  old key: `ifdef BD_SZ_<PFX>_UMUX<n>` -> an undefined macro use, which stops yosys and iverilog with the name.
- An instantiation with `.DELAY(` on bd_mux / bdc_muxn fails to elaborate (parameter gone).
- corner_audit / trim_lines: a stale `..._UMUX3` key already gets "no chain maps to it" (trim_lines.py:154).

## E. Gate for the landing: no row family may vanish at a mux (keep/rowcover.py)

`rowcover.py HEAD_ROWS ARM_ROWS`: every rule family (A, A'/A'm, A'j, F) with a row at a mux cell umux<n> in the
one-line control's signoff_rows.tsv must have a row at EVERY leg umux<n>.uleg<k> in the arm's. NEG: on v1's round-1
rows it prints LOST for collatz umux0/umux1 A' and if_loop_3 umux0-5 A' (rc 1); on v2 rows it must print 0 lost.

## ROUND 2 (v34.1b, origin/claude/research 1411481167b): new one-line-per-mux assumptions since 754cda21975?
Searched: every line v34.1b (c2d4f478bc3) and later add under cells/, bdc/, research/tools/ (git diff 754cda21975 HEAD, 44
files, +2790 lines) for umux / bd_mux / muxn / udly / uleg / select_consumers / BD_SZ / the line regexes: no added line
names a mux or a mux line. Two new places read request sites by parent and so see a leg as `<cell>.uleg<k>`:
| file:line (1411481167b + v3) | what | with legs | verdict |
|---|---|---|---|
| research/tools/corner_audit.py `_unit_sites` (1244) | sites whose parent == the ack-cut unit | a mux unit would get no site | C: ack_cut runs only for a `<unit>.uhold$LUT5` (RE_UHOLD5), emitted by dividers (bdc/compute.py div_datapath) and memory ports (bdc/mem.py), never by a mux; at a mux unit the cut would be REFUSED ("A at ...: no request site"), the conservative side (a longer data walk) |
| research/tools/corner_audit.py `_ackcut_checks.is_peer` (1385) | tighten.site_peers' test for one pin, by `parent + "."` | at a leg parent it would see only the leg's own pins | C: same reason (unit never a mux); refusal is again the conservative side |
| research/tools/corner_audit.py rule_a_from_link (1674) | v34.1b's ack_cut inside the A' / A'm launch loop | the only conflict of the rebase | v3 puts v2's per-leg launch filter BEFORE the ack cut (a launch the leg does not own is skipped before any cut is computed); ack_cut's own arguments unchanged |
(round-2 section written 2026-12-23T22:55:27Z)
