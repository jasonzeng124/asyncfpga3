# The event graph's full-stack dump from the generator (fullstack_dump.sh without iverilog / vvp; helper gen_vcd, 2026-12-22)
research/tools/eventgraph/fullstack_dump.sh ran iverilog + vvp on the split netlist with `$dumpvars(1, tb_ps.dut)`, and
the whole_dump.sh it writes (eventgraph.py's redump of the unsplit netlist_baked.v) ran them again: with the gensim_switch
patch, the flow's last vvp runs of the design.  Both now run the compiled simulator (research/tools/eventgraph/
gensim_dump.sh), whose binary writes the same dump.vcd and run.log / run_whole.log.  There is no switch back.
research/tools/corner/fullstack_bands.sh (p_corner.sh's copy, run twice per build by flow v30's SUITE_CORNERS="slowmax
meas") and its whole_dump.sh run the same lines.

## What changed
- gen_sim.py: `GENSIM_VCD=1` adds the VCD tables to net_gen.c (vcd_layout / vcd_code) and makes every assignment of the
  split's cycle model note its variable (VSET / VLUT).  Under GENSIM_VCD=1 only, a ps7_bench netlist WITHOUT the gsplit
  model (netlist_baked.v, whole_dump.sh's) is accepted: the no-model path GENSIM_HOST=dyn38 already used, on ps7_bench.
  `GENSIM_VCD_XMR=<net>` names keep.v's hierarchical reference (below).  Unset, net_gen.c and delays.bin are
  byte-identical to before (checked on lfsrfind s1: the draws' binaries do not change), and a netlist without the model
  is still refused outside dyn38.
- rt.c: `-vcd FILE` (only in a GENSIM_VCD build; otherwise refused, exit 2): the writer below.
- research/tools/eventgraph/gensim_dump.sh: generate (GENSIM_VCD=1, GENSIM_VCD_XMR from keep.v), gcc once per structure
  and code key into HW/gls_cache/gensim_dump (flock, compile_slot.sh), run with vvp's plusargs.  Anything not covered:
  one line `GENSIM-REFUSED generate|gcc|run: <reason>` as run.log, no dump.vcd, fullstack_dump.sh exits 3 (it exited 0
  before whatever vvp did; every caller but storage_pass.sh ignores the status).
- fullstack_dump.sh / fullstack_bands.sh: the iverilog and vvp lines replaced by that call, in the script and in the
  whole_dump.sh it writes (`gensim_dump.sh WORK CACHE netlist_baked.v - run_whole.log <the same plusargs>`; `-` = no
  keep.v, as vvp's whole run had none).  A refusal there leaves dump_split.flag, so eventgraph.py stops with its
  "whole-netlist redump failed" exit as before.  The scripts now exit with gensim_dump.sh's status (0 before).
- auto_size.sh stk_key (the AUTO_CKPT full-stack memo) adds the generator's 7 source files: the stack is now theirs.
- vcd_cmp.py (this directory): the comparison below.

## What vvp writes, and what the generator reproduces (iverilog 12, sys_vcd.c)
- Header: `$date` (asctime of the wall clock), `$version Icarus Verilog`, `$timescale 1ps`, scopes tb_ps / dut, then the
  `$var` lines of the dut scope in vvp's scan order: nets (vpiNet), parameters, registers.
  - Nets: only those something connects (iverilog drops dangling ones).  Those whose driving functor vvp has already read
    when it reads the `.net` line come first, in name order: `assign n = mo_n` targets, constant-driven nets (PSEUDO_GND /
    PSEUDO_VCC, PS7 FCLKCLK1-3), and DSP48E1 P / PCOUT / ACOUT / BCOUT (the dut scope's BUFT after the cell's specify
    path: prims.v's only specify block compiled with GLS_FID and GLS_TRANSPORT_IC).  Every other net's driver is a
    functor of the cell's own scope, read later; vvp resolves those last-in first-out: reverse name order.
  - Parameters (the split's Lc_ LUT tables) and registers (m_, n_, mo_, c4_, gs_half / gs_tprev [63:0]) in name order.
  - Identifiers: a counter in base 94 from '!', least significant digit first; a variable on a nexus that already has one
    reuses it and takes none.  Here: keep.v's hierarchical reference `tb_ps.dut.<bridge_i.mem_busy's net>` makes iverilog
    compile `assign n = mo_n` as n being mo_n's net, so `$var reg mo_n` repeats n's identifier and is written once, as n.
- `$comment Show the parameter values. $end` + `$dumpall` (parameters, latest-declared first), `#0`, `$dumpvars` (every
  other variable's value at the end of time 0, latest-declared first), `$end`.
- Then per time step with a change: `#t`, and each variable whose value-change callback fired in the step, once, with its
  end-of-step value, latest first change first.  A variable that changes and changes back in one step is written (the
  repeat lines); the model's LUT statements `m = Lc[{pins}]; if (m === 1'bx) m = gs_lut6(...)` go x and back when a pin
  is x / z.  Vectors `b<bits> id` with leading zeros stripped.  At $finish, `#T` if nothing was written at T.
- run.log: vvp's stdout, including its `VCD info: dumpfile dump.vcd opened for output.` and $readmemh WARNING lines
  (GENSIM_BENCH_SRC / GENSIM_TB_SRC give the generator the source paths vvp prints).
## Who reads fullstack_dump.sh's output, and what (survey 2026-12-22, checkout 2106402e04)
fullstack_dump.sh writes, in WORK: xray.sdf, chains.band, build_ps.sh's files (netlist.v, netlist_baked.v, nets.map,
names.map, fid/ with equiv.txt, provenance.txt, ps_vec.hex, routed.json, routed.sdf, annot.sdf), gsplit's
netlist_split.v.{class.tsv,split.txt}, dump.v, keep.v, **run.log** and **dump.vcd** (the two files the simulator writes),
whole_dump.sh and dump_split.flag.  Only run.log and dump.vcd change with the simulator.

| reader | how it is called | what it reads of dump.vcd / run.log |
|---|---|---|
| research/tools/fifteen/lane2_run.sh (lane2.sh after every build; auto_size.sh l2run once per kept route, AUTO_CKPT memo) | fullstack_dump.sh, then eventgraph.py auto (stride-2 `--k 6` retry when check.txt has no period) | run.log: `grep BENCHRES \| sed s/sig=..//` -> graphs/N/benchres.txt; dump.vcd through eventgraph.py; fid/equiv.txt VERDICT |
| research/tools/eventgraph/eventgraph.py (graph, P, check.txt; whole_dump.sh when NeedWhole) | lane2_run, eval_task tse_graph, storage_pass, run_default (alltable), if_loop_3 egraph.sh | itercost/trace.py load_vcd: every `$var` whose name starts with `n` (kernel wires n<k> AND the split's model regs n_*), per name the list of (time, '0'/'1'/'x'/'z') of every scalar value line, the #0 $dumpvars checkpoint and same-value repeats included; dict order = first appearance = the #0 checkpoint's order (node numbering, the aperiodic set); bridge_i.mem_busy windows |
| research/tools/eventgraph/cycdecomp.py, search.py, tsehold.py | on eventgraph/ | the graph files only (no VCD) |
| research/tools/itercost/analyze.py | WORK RJ KV MARKER | trace.py load_vcd as above (cause walk: bisect on each net's change times, val_at) |
| research/data/validation/trace/valslow/calltrace.py, rawhops.py (and portlap/gls copies) | WORK RJ [--hops] / CALL | trace.py load_vcd (R = $SHARED/helpers/valslow/wt, hard-coded) |
| research/tools/fifteen/hold_trace.py, hold_bits.py (eval_task.sh, DUMP_FIELD=min dump) | DUMPDIR KV | own parser: `$var` names in a wanted set; per name (t, '01xz') lists of scalar lines |
| research/tools/fifteen/mux_settle.py, select_arrival.py | DUMPDIR KV | same parser shape as hold_trace |
| research/tools/fifteen/vcd_last.py | DUMPDIR REGEX... | per matching net: transition count, last change, end value; t_any = time of the last scalar value line of any variable |
| research/tools/gsplit/dump_cmp.py, dumpval.sh, dump_split_ab.sh | split vs whole A/B | per-variable lists incl. vector lines |
| research/tools/corner/fullstack_bands.sh -> p_corner.sh | a copy of fullstack_dump.sh with settable bands | same readers |
| corner_audit.py, the sizer, the rule | -- | nothing of the dump (they read xray.sdf / routed files) |

Every reader keys on variable NAMES from the header and reads per-variable change lists; none reads the order of the
lines of different variables inside one time step, and none reads vector values except dump_cmp.py.

## How the two were compared
Per route, two runs of the same script on the same HWDIR and vector file: the vvp arm = HEAD's fullstack_dump.sh (an
untracked copy with /usr/bin/time around its iverilog and vvp lines: scripts/fullstack_dump_vvp_timed.diff; for the
bands, HEAD's fullstack_bands.sh as it is), the gen arm = the patched one (scripts/arm2.sh, queue2-4.sh).  Then:
- run.log: `cmp` (byte for byte, no normalization).
- dump.vcd: vcd_cmp.py.  Normalization: the `$date` block only.  Header (every `$var`: type, width, identifier, name,
  order), `$dumpall` and `#0 $dumpvars` blocks: byte for byte.  Body: the same `#t` lines, and per step and per
  identifier the same value lines in the same order, i.e. every variable's (time, value) list including repeats.  The
  order of lines of DIFFERENT variables inside one step is reported, not required (below).
- every reader of the table above, run on both work dirs (scripts/cons.sh): eventgraph.py as
  lane2_run.sh runs it (auto marker, then the stride-2 `--k 6` retry; eventgraph.log, nodes.tsv, arcs.tsv, check.txt),
  cycdecomp.py, itercost/analyze.py on eventgraph's marker, lane2_run's benchres.txt, hold_trace.py, hold_bits.py,
  mux_settle.py, select_arrival.py, vcd_last.py, valslow's calltrace.py --hops and rawhops.py (call 1).  Outputs with the
  work dir's path replaced by WORK compared with `cmp`, with PYTHONHASHSEED pinned (below).  On the routes of the
  first table no eventgraph run asked for the whole-netlist redump (no whole.log in any arm); divmods s1 does (below).

**The in-step order.**  On every route 110 to 1064 steps (0.03-0.07 %; test_memory_12, a short run, 0.25 %) list their lines in another order:
two ICBUF outputs maturing in the same picosecond, or the bench's AXI-side nets written by one host action.  Each variable's
lines are the same; only the engines' order of same-time events differs (vvp: its scheduler's queue, written latest
first-change first; the generator: its event wheel and bench.c's statement order).  No reader uses it: each keys on
variable names and appends per variable (load_vcd's dict order is the #0 checkpoint's, which is identical).  Matching it
would mean reordering the judge's event queue for a dump-only property; not done.

**eventgraph.py's `in graph only:` line is not deterministic (any simulator).**  When trace.py's cycle and the graph's
differ, check.txt / eventgraph.log list up to 12 differing nodes taken from a Python set of net-name strings
(eventgraph.py l.430 `[... for n, e in sg - st][:12]`), so the 12 depend on the process's string-hash seed.  On branchloop
s4 p8 the first comparison showed eg_check.txt and eventgraph.out DIFFERENT; the vvp arm's own dump, run twice with
PYTHONHASHSEED=1 and =2, gives two different lines, and with the seed pinned (1, and 2) the vvp and gen arms' outputs
are byte-identical (nodes.tsv / arcs.tsv equal under every seed).  cons.sh pins PYTHONHASHSEED=0; the p8 comparison was
rerun with it (all readers identical).  Not fixed here (eventgraph.py is a memo key of running flows): `sorted(sg - st)`
would make the line reproducible.


## Results (2026-12-22 09:30-11:41 UTC; this directory's evidence/)
Seven routes the farm judged (evidence/routes.txt: sdf / fasm md5 equal to the reference row; two rebuilt with nextpnr
8eb763d9512916cd, TC=npnr_a18, cells/verify/toolchain.sh passed), the final code, vvp arm vs gen arm (evidence/split/*/cmp.txt):

| route | kind | run.log | dump.vcd (vcd_cmp.py) | steps with another in-step order | readers identical | eventgraph P (ps) |
|---|---|---|---|---|---|---|
| lfsrfind s1 | x2 | IDENTICAL (10 BENCHRES) | SAME-PER-VARIABLE | 274 of 935962 | 27/27 | 22854 |
| mul_example s1 | x2, 12 DSP48E1, 4 RAMB18 with port B, keep.v alias | IDENTICAL (3; $readmemh WARNING line incl.) | SAME-PER-VARIABLE | 428 of 1554626 | 27/27 | 20437 (stride 2) |
| test_memory_12 s1 d1 | validation (valslow rung) | IDENTICAL (3) | SAME-PER-VARIABLE | 110 of 43389 | 24/24 (calltrace 6 calls / 175 hops) | NO MARKER (both) |
| gather s4 | x2, DSP48E1 (BCASC) + RAMB18 | IDENTICAL (9) | SAME-PER-VARIABLE | 1011 of 1496708 | 27/27 | 27991 (stride 2) |
| lfsrfind s2 | x4 (rebuilt) | IDENTICAL (10) | SAME-PER-VARIABLE | 322 of 719483 | 30/30 | 35000 |
| horner s2 | x8, 27 DSP48E1 | IDENTICAL (11) | SAME-PER-VARIABLE | 465 of 881325 | 30/30 | 54990 |
| branchloop s4 | p8 (rebuilt) | IDENTICAL (14) | SAME-PER-VARIABLE | 334 of 692844 | 27/27 (hash seed pinned) | 25802 (stride 2) |

"Readers identical" counts every output file of the readers (stdout, stderr, eventgraph's nodes / arcs / check, analyze's
summary, benchres.txt, the marker, the stride used; cons.sh's own "done" file not counted); the two files holding
the dump's own md5 (before / after eventgraph, equal within each arm: no redump) differ by the in-step order and are
not counted.  SAME-PER-VARIABLE = header, $dumpall and
$dumpvars byte-identical, every variable's (time, value) list identical, repeats included.

The knobs the flow passes (same routes' HWDIRs, evidence/split/*):

| variant | caller | route | run.log | dump.vcd | readers |
|---|---|---|---|---|---|
| DUMP_FIELD=min | eval_task.sh hold / tmin | lfsrfind s1 | IDENTICAL | SAME-PER-VARIABLE, 286 of 912957 | 27/27 (P 15906) |
| fullstack_bands.sh, slowmax band (DUMP_BAND=1, cells 1, chains 1) | p_corner.sh slowmax | lfsrfind s1 | IDENTICAL | SAME-PER-VARIABLE, 267 of 967812 | 27/27 (P 44067) |
| fullstack_bands.sh, meas band (0.2305; CARRY4 0.365, SELMUX2_1 0.32) | p_corner.sh meas | mul_example s1 | IDENTICAL | SAME-PER-VARIABLE, 474 of 1553969 | 27/27 (P 20271) |
| GATE_PLUSARGS=+META_INIT=0 | (plusargs passthrough) | lfsrfind s1 | IDENTICAL | SAME-PER-VARIABLE, 310 of 934431 | 27/27 |
| GENSIM_DUMP_OPT=-O1 vs -O0 | -- | horner s2 | IDENTICAL | dump byte-identical after $date | -- |

**whole_dump.sh (the unsplit netlist_baked.v, no keep.v; evidence/whole/).**  The vvp side is HEAD's whole_dump.sh command
(iverilog of tb_ps.v netlist_baked.v prims.v ps7_bench.v dump.v, vvp with the same plusargs) on a copy of the split run's
files, the gen side gensim_dump.sh on netlist_baked.v; then eventgraph.py (lane2_run's call) on both whole dumps:

| route | run_whole.log | dump.vcd | eventgraph on the whole dumps (log, nodes, arcs, check) | sim CPU (user+sys s): iverilog + vvp / gen + gcc + run |
|---|---|---|---|---|
| lfsrfind s1 | IDENTICAL (10) | 47159 vars, header identical, SAME-PER-VARIABLE, 549 of 1424090 | IDENTICAL (P 22854) | 26.4 + 187.9 / 1.2 + 1.6 + 3.7 |
| mul_example s1 | IDENTICAL (3) | 50801 vars, header identical, SAME-PER-VARIABLE, 1064 of 2022480 | IDENTICAL (P 20437) | 33.7 + 326.3 / 1.3 + 1.7 + 5.9 |
| horner s2 (x8) | IDENTICAL (11) | 100833 vars, header identical, SAME-PER-VARIABLE, 689 of 1406164 | IDENTICAL (P 54990) | 101.9 + 243.6 / 2.8 + 3.1 + 3.7 |

**The redump in the flow's own path (divmods s1, evidence/divmods/).**  A route whose graph period is a whole number of bench clocks makes
eventgraph.py run whole_dump.sh itself (research/data/gsplit/README.md section 8; of dumpval_61's 122 rows only divmods /
divmodu s1, 4 rows).  divmods has no route in the current campaign and no reference row; its newest spec (research/data/suite/board/
v20/divmods_s1.spec) rebuilt at this checkout does NOT reproduce the judged route (sdf 7553bb25, not 009b91ac; board_rebuild
says so and still exits 0; evidence/divmods/rebuild.txt).  On that unjudged route, used only to drive the path, both arms
ran fullstack_dump.sh and then the readers exactly as above (scripts/cons.sh: eventgraph.py's own call, no help):
- split run: run.log IDENTICAL (24 BENCHRES), dump.vcd SAME-PER-VARIABLE (550 of 838504 steps);
- eventgraph.py in each arm: "whole-netlist redump: eventgraph.py: the period 3228000 ps is a multiple of the bench
  clock's 12000 ps", whole_dump.sh ran (vvp arm: HEAD's iverilog + vvp; gen arm: gensim_dump.sh), the flag removed,
  eventgraph re-ran on the whole dump: P = 1614000 ps per iteration (stride 2), marker n3_req;
- run_whole.log IDENTICAL (24 BENCHRES); the whole dump.vcd (88882 vars, 156 MB) header identical, SAME-PER-VARIABLE (952
  of 1950419 steps); every reader's output (28 files, eventgraph's and analyze's on the whole dump included) IDENTICAL;
- eventgraph.py's wall time including the redump: 551 s (vvp) against 35 s (generator); the gen arm's redump: gen_sim.py
  2.3 + gcc 2.9 + run 6.7 s.

**Negative controls (evidence/nc_*.txt), each able to fail and failing:**
- +1 ps on one ICBUF delay of lfsrfind s1 (ic_011138 -> w11138, a slack-0 arc into the marker's stage; delays.bin
  patched, same binary): run.log IDENTICAL (the bench cannot see it), vcd_cmp VCD-DIFFERENT (w11138 at #5102 instead of
  #5101, and later), eventgraph nodes.tsv / arcs.tsv DIFFERENT (P and check.txt unchanged).
- one value line dropped from the gen dump (n2344's 100th change, #7863443): VCD-DIFFERENT; eventgraph out / check,
  analyze, hold_trace, hold_bits, vcd_last DIFFERENT.
- natural: the first VCD code on mul_example s1 (before the DSP48E1 and alias rules): run.log IDENTICAL, header
  DIFFERENT, values under other identifiers from #1 on (VCD-DIFFERENT).  The bench lines alone would have passed it.
- refusal: a netlist with no PS7: "GENSIM-REFUSED generate: expected one BUFGCTRL and one PS7_PS7", exit 3, no dump.vcd.

**CPU (evidence/cpu/).**  fullstack_dump.sh, user+sys s of the whole script (/usr/bin/time -v), HEAD's script against
the patched one on the same HWDIR, both with build_ps.sh's fid result already in HW/gls_cache (as in the flow, where the
draws ran first), the gen arm with its binary cache removed (it compiles, as a route's first dump does in the flow):

| route | vvp arm: script (iverilog + vvp) | gen arm: script (gen_sim.py + gcc -O0 + run) | script ratio | sim-phase ratio | maxRSS vvp / gen GB |
|---|---|---|---|---|---|
| lfsr_s1 | 69.5 (8.2 + 45.9) | 26.8 (0.6 + 9.8 + 2.0) | 2.6x | 4.3x | 0.98 / 0.98 |
| mul_s1 | 101.1 (8.6 + 74.1) | 32.0 (0.6 + 10.0 + 3.2) | 3.2x | 5.9x | 1.16 / 1.16 |
| tm12_d1 | 29.1 (4.8 + 10.7) | 24.4 (0.4 + 9.6 + 0.4) | 1.2x | 1.5x | 0.96 / 0.96 |
| gather_s4 | 181.3 (10.6 + 154.2) | 32.1 (0.7 + 10.7 + 5.5) | 5.6x | 9.8x | 1.13 / 1.03 |
| lfsr_s2 | 81.1 (10.8 + 55.5) | 27.7 (0.7 + 9.7 + 1.9) | 2.9x | 5.4x | 1.22 / 0.99 |
| horner_s2 | 164.1 (49.0 + 84.7) | 45.1 (2.1 + 10.9 + 2.2) | 3.6x | 8.8x | 4.47 / 1.59 |
| brl_s4 | 102.9 (19.7 + 65.9) | 30.7 (1.0 + 10.7 + 2.0) | 3.4x | 6.3x | 1.97 / 1.04 |
| all 7 | 729.1 (sim 602.7) | 218.8 (sim 94.8) | 3.3x | 6.4x | |

- The script's other steps (xray_delay.py, build_ps.sh, gsplit.py) cost the same in both arms (lfsrfind s1: 15.3 / 14.3 s).
- The generator's simulator phase is mostly gcc -O0 of net_gen.c (9.6-10.9 s); the run itself is 0.4-5.5 s.  A second
  dump of the same route (p_corner's other band, a DUMP_FIELD=min dump, a GATE_PLUSARGS change) reuses the binary (only
  delays.bin differs) and costs gen_sim.py + run (lfsrfind s1 at slowmax: 0.6 + 2.3 s).  -O1 (GENSIM_DUMP_OPT) builds the
  same dump at 76 s of gcc to save 1.6 s of run on horner s2 (evidence/O0_vs_O1_horner.txt): -O0 is the default.  The
  draws' binary (gensim_switch's gensim.sh, -O1) is a different one: GENSIM_VCD changes net_gen.c.
- tm12_d1 (a 43389-step run) gains least: the compile is most of it.
- The whole-netlist redump (whole_dump.sh, table above): iverilog + vvp 214-360 s against gen_sim.py + gcc + run 6.5-9.6 s.
- maxRSS: equal on the small routes (build_ps.sh's python dominates); horner s2 4.47 GB (vvp) against 1.59 GB.


## Landing: order, memo keys
- Applies on top of gen_s6, gen_dyn_wide, gen_dyn_portb, gendyn_campaign (local commit 0db540a73b).  With
  helper gen_switch's gensim_switch.patch (md5 6e9f072a, 10:16Z) the two share no file: applied to a scratch index at
  0db540a73b in either order, both apply and give the same tree (9f8011211a).  No order needed.
- Memo keys it moves (land it in the same quiet window as gensim_switch, no AUTO_CKPT flow in flight, no farm request
  filed and not yet submitted): auto_size.sh stk_key (research/tools/eventgraph's tree id changes, and the key now
  hashes the generator's 7 sources) -- every sizer's full-stack memo (l2run) misses once and recomputes the stack with
  the generator (the same reader outputs, tables above); suite_one.sh dck_key (hashes research/tools/eventgraph's tree)
  and the m36 / m36s / m50 draw keys built on it -- every draw memo misses once and recomputes the same draw (draws do not
  run fullstack_dump.sh; with gensim_switch the draw key also hashes gen_sim.py and rt.c, which this patch changes only
  under GENSIM_VCD=1 / -vcd).  Unchanged: cells/gls, corner_audit.py and the rule memo, eventgraph.py itself.
- Exit status: fullstack_dump.sh / fullstack_bands.sh exited 0 whatever vvp did; now 3 on a refusal.  Callers:
  lane2_run.sh, eval_task.sh, p_corner.sh (`|| true`) and lane.sh ignore it; storage_pass.sh (set -e) stops on it.

## What still runs vvp after gensim_switch + this patch
helper gen_switch's research/data/speed/gen/flow/callsites.txt lists every call site; this patch covers its VCD row
(fullstack_dump.sh and its whole_dump.sh) and its fullstack_bands.sh row (and that copy's whole_dump.sh).  Still vvp:
- the SDF annotation gates (no run of the design): dyn38/gls38.sh (mandatory), bench_gate.sh GATE_ANNOTATE=1 (opt-in);
- Dynamatic's zero-delay RTL checks (dyn38/build38.sh, front.sh / dyn_vsim.py): behavioural Verilog, outside the generator;
- the Dynamatic farm bodies pinned at 8acc13adfc (vdyn.sh, vdynr.sh, dynedge38_u8 / u8b / u4b): gen_switch's re-pin;
- monitors refused by the generator (PS_MON_GEN / PS_BUNDLE: preload_gate, regionmon / stagemon, LATMON);
- tools outside the flow: build_ps.sh without PS_NO_RUN, cells/gls characterisation, the gsplit one-off studies
  (dump_split_ab.sh runs its own iverilog / vvp split arm; dumpval.sh only compares two trees' fullstack_dump.sh, so it
  runs whichever simulator each tree has), valslow / portlap / if_loop_3 trace copies of the
  dump (research/data/validation/trace/*: their own iverilog lines), zero-delay RTL benches.

## scripts/ (as run, with the helper's paths)
- arm2.sh: one arm (TREE SCRIPT HW D OUT VEC [ENV=..]) under /usr/bin/time -v; queue2.sh / queue3.sh / queue4.sh: the run
  lists list_q*.txt (arms vvp / gen / vvp2 / genO1 / bandvvp / bandgen / gencold, "cmp", "run"); fullstack_dump_vvp_timed.diff:
  the vvp arm's copy of HEAD's fullstack_dump.sh.
- cmp_route.sh: run.log cmp, vcd_cmp.py, then cons.sh (every reader, both arms) and the file-by-file table (cmp.txt).
- nc.sh, drop_line.py: the two negative controls; reord2.py: lists the reordered steps' variables.
- whole_run_pair.sh, whole_eg_pair.sh: the whole-netlist pairs; dm_post.sh: divmods' redumps compared after cmp_route.sh.
- rb_dm.sh, rb_p8.sh, mkbit_p8.sh, launch_q6.sh: the rebuilds; summary.py, cpu.py: the tables; mkpatch.sh, mk_keep.sh:
  the deliverables.
