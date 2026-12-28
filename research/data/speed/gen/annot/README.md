# The SDF annotation gate on the generator: annot_gate.py (helper gen_annot, 2026-12-22)

CLAUDE.md: a GLS "must print ANNOTATE_DONE with no SDF warning or error". That gate was `gate.vvp`: cells/gls/tb_gate.v
(`$sdf_annotate("annot.sdf", dut); $display("ANNOTATE_DONE")`) compiled by iverilog with netlist.v + prims.v and run by
vvp -- mandatory in research/tools/dyn38/gls38.sh (one per Dynamatic route build), opt-in in
research/tools/eventgraph/bench_gate.sh (GATE_ANNOTATE=1; unused by any flow body and broken at HEAD: `$J` unset). With
the generator switch it was the last vvp call in both judges' build paths (held/switch/callsites.txt). This directory is
the replacement: research/data/speed/gen/annot_gate.py, and the evidence that it gives the same verdict as iverilog's gate
on every kind of route and names every defect class iverilog names -- plus the classes iverilog never sees.

## 1. What iverilog 12's annotator checks, and what the gate saw
Source read: iverilog 12.0 (the /usr/bin one the flow runs, "Icarus Verilog version 12.0 (stable)"): vpi/sys_sdf.c,
vpi/sdf_parse.y, vpi/sdf_lexor.lex, vvp/delay.cc. Every row below was also run: probe/probes.txt (23 probe SDFs on a
5-cell netlist with prims.v as gate.vvp compiles it: no GLS_FID, no GLS_TRANSPORT_IC).

THE INPUT. gate.vvp annotates **annot.sdf, gen.py's rewrite**, never the route's SDF. gen.py reads routed.sdf (fasm2net.py's
re-key of xray_delay.py's prjxray SDF) line by line with four regexes (RE_IO, RE_IC, RE_SH, RE_INST/RE_CT), turns every
INTERCONNECT into an ICBUF with an (IOPATH I O), writes only cells of routed.json and only IOPATHs, and writes the delays a
second time as parameters of netlist_baked.v -- the netlist the generator (and vvp's run) simulates. So iverilog's gate
can only see what gen.py chose to write, and it checks it against prims.v's NON-fid specify blocks, not the fid models the
run uses.

| class | iverilog 12 on annot.sdf | gls38 rule (ANNOTATE_DONE, 0 `SDF (WARNING\|ERROR)` lines) |
|---|---|---|
| CELL INSTANCE not in the netlist | `SDF WARNING: Unable to find X in scope` (its IOPATHs then skipped silently) | FAIL |
| hierarchical INSTANCE a/b, a missing | `Cannot find a in scope` + `Unable to find` | FAIL |
| CELLTYPE not the instance's module | `Module X ... is not a T; it is a U` (arcs still applied) | FAIL |
| IOPATH with no specify path (unknown port, A6->O5, FF D->Q, reversed, any arc on a cell without specify) | `Unable to match ModPath a -> z in ...` | FAIL |
| IOPATH with an edge the path lacks ((negedge CK) Q; (posedge I) O on ICBUF) | `Unable to match ModPath negedge CK -> Q` | FAIL |
| IOPATH with no edge on an edge path (CK Q on posedge CK) | matches every edge | PASS |
| negative delay | **silently clamped to 0** (vvp/delay.cc, 1364-2005 14.3.1) | PASS |
| TIMINGCHECK (SETUPHOLD, SETUP, HOLD, WIDTH, PERIOD, RECOVERY, REMOVAL, RECREM) | **accepted and ignored, no message** (gen.py's comment "SDF WARNING: TIMINGCHECK not supported" is iverilog 11's) | PASS |
| NOCHANGE / SKEW (not in its grammar) | `SDF ERROR: Too many errors: syntax error` (file discarded) | FAIL |
| INTERCONNECT (any ends, even missing cells) | **ignored, no message** (a warning only with vvp -sdf-warn) | PASS |
| COND / CONDELSE IOPATH | **ignored, no message: the arc is never applied** | PASS |
| INCREMENT | applied as ABSOLUTE, no message | PASS |
| PATHPULSE | ignored, no message | PASS |
| pulse-rejection value ((a) (b)) | `SDF WARNING: Pulse rejection limits ignored` | FAIL |
| empty triple (::) | `SDF ERROR: rtriple must have at least one defined value` | FAIL |
| syntax error, empty DELAYFILE | `SDF ERROR: Too many errors: syntax error` / `Invalid DELAYFILE format` | FAIL |
| 4 or 5 delay values | vvp **aborts** (assert in delay.cc), no ANNOTATE_DONE | FAIL |
| INSTANCE * | vvp **segfaults**, no ANNOTATE_DONE | FAIL |
| the same IOPATH twice | the last wins, no message | PASS |
| TIMESCALE other than 1ps | ignored: numbers read in prims.v's `timescale | PASS |
| **annot.sdf missing / unreadable** | `WARNING: ... Unable to open SDF file "annot.sdf". Skipping this annotation.` -- no "SDF WARNING" text | **PASS** (a hole in the rule) |

## 2. What the generator does with each arc today (gen.py's reading -> netlist_baked.v / netlist_split.v -> gen_sim.py)
The generator never reads an SDF: gen_sim.py / netparse.py read the parameters gen.py baked (ICBUF D, LUT TA<k>O<n>, MUX
T<D0|D1|S0>OUT, the 52 CARRY4 arcs, FF TCKQ/TSU/THD, latch TCKQ, BUFG TI0O, DSP T<group>_<group>, RAMB18 TCLK_DO(P),
TSU_/THD_<class>); a parameter not given takes prims.v's nominal. Measured on crcu8 s1 x2 (neg/): "gen.py" is what gen.py
does with the routed.sdf line, "gensim" what gen_sim.py code does with the netlist.
- IOPATH on a cell routed.json lacks: gen.py stores it, writes it nowhere (its "IOPATH claimed N -> emitted N-2" line is
  printed, not checked); the real cell runs at the NOMINAL 124 ps. gensim: accepts (dropped silently).
- CELLTYPE not routed.json's: gen.py uses the SDF's CELLTYPE only to pick GLS_SDF_BAND_CELL's band (a LUT typed CARRY4
  gets 0.365 instead of 0.2305) and writes the JSON's type to annot.sdf. gensim: accepts the other numbers (silently wrong).
- An arc the model needs but routed.sdf lacks (a LUT input its INIT depends on, an FF's CK -> Q): gen.py writes no
  parameter; the model runs it at prims.v's nominal (LUT 124, FF 100, BUFG 200 ps). gensim: accepts.
- IOPATH with no model arc (A9 -> O6, SR -> Q): gen.py bakes .TA9O6 / .TSRQ; gensim REFUSES (params not covered) at
  generate time -- after the route's GLS build, so a gls38 build would have ended in GENSIM-REFUSED, not at the gate.
- IOPATH / INTERCONNECT whose numbers are not unsigned integer triples (negative, single value, decimal, empty), with an
  edge, or a TIMINGCHECK other than the SETUPHOLD form: gen.py's regexes do not match; the arc is DROPPED silently (the
  cell keeps the nominal; a dropped INTERCONNECT becomes a raw net). gensim: accepts.
- COND / CONDELSE: gen.py's RE_IO.search finds the IOPATH inside and bakes it as UNCONDITIONAL (misread); iverilog would
  ignore it. gensim: accepts.
- INTERCONNECT missing for a connected input pin: gen.py wires the raw net (comment: "cannot happen on this design") --
  ZERO wire delay. gensim: accepts.
- INTERCONNECT to a pin/cell that does not exist: gen.py builds an ICBUF that drives nothing (and the real pin, if it lost
  its arc, a raw net). gensim: accepts. Two INTERCONNECTs into one pin: the last wins, the other ICBUF drives nothing.
- INTERCONNECT from a cell that does not exist: gen.py crashes (KeyError) -- the build fails.
- SETUPHOLD on a slice FF: TSU / THD = the largest setup / hold over the cell's checks (first column). On a RAMB18: per
  class (gen.py RAM_SH_CLASS), port B's only if port B is a write port; a check on a pin of no class, or on any other cell
  (latch, DSP, LUT): DROPPED silently. A slice FF with no SETUPHOLD: TSU = THD = 0, which the fid model (prims.v and
  rt.c alike) turns into its default aperture (+META_FFW, 50 ps, centred) -- not the route's window. gensim: accepts.
  A latch's SETUPHOLDs: dropped; SLICE_LATX has no setup / hold check in either build of prims.v (nor in rt.c).
- DSP48E1 / RAMB18 arcs: the group's largest (gen.py exits on an arc with no group); gensim takes the group parameter.
- Constants into RAMB18 pins the model has no port for (ADDRATIEHIGH0/1, ADDRBTIEHIGH0/1, REGCEAREGCE, REGCEB, RSTREG*,
  RSTRAMB, WEBWE4-7): an ICBUF that drives nothing, in vvp as in the generator (gen.py's ram_config refuses every
  configuration in which one of these pins acts: DO*_REG = 0, widths 18, port B off or write-only).

## 3. The gate: research/data/speed/gen/annot_gate.py WORK NETLIST [CLASS_TSV]
Reads WORK/routed.sdf, routed.json, names.map, annot.sdf and NETLIST -- the netlist the generator simulates
(netlist_baked.v in gls38.sh, netlist_split.v + gsplit's class.tsv in bench_gate.sh) -- with the generator's own parser
(netparse.py's instance regexes) and gen.py's own port tables (imported; main() is not run), and prims.v's specify paths
(parsed as gate.vvp compiles them). Every arc of routed.sdf is either PLACED (its cell or ICBUF is a NETLIST instance whose
parameter for that arc holds annot.sdf's number for it: "what the generator runs = what iverilog would have annotated"),
CYCLE LEVEL (split netlist: a cell gsplit put in the cycle model, or an ICBUF into one -- iverilog's split gate cut the
same arcs, gsplit_sdf.py), UNUSED (three named cases, each printed as an "unused (named, not refused)" line: a constant
into a pin the cell's model has no port for; a port-B SETUPHOLD of a RAMB18 whose port B is off; a latch's SETUPHOLD,
which no model checks), or REFUSED with a named class. The docstring lists the classes (A-E). Output
keeps vvp's format so the callers' checks are unchanged: one `SDF WARNING: <file>:<line>: <class>: ...` line per refused
arc (50 per class, then a count line), one `GENANNOT DONE|REFUSED: ...` summary, `ANNOTATE_DONE` last when it ran to the
end (a crash prints none). It also checks the completeness iverilog could not: every slice FF has its CK -> Q arc and a
SETUPHOLD, every latch and the BUFG their arc, every LUT output an arc from each driven pin its INIT depends on (with the
pins a constant drives fixed), every input pin of a simulated cell has an INTERCONNECT, every ICBUF output has a reader,
and every annot.sdf arc comes from a routed.sdf arc.

Cost: 0.5-20 s per route (section 4; one sample each on a loaded node), against iverilog's gate 6 s to 40 min on the same
routes (x8 + 27 DSP48E1: 2413 s; iverilog's annotator is slow on DSP48E1 IOPATHs).

## 4. Same verdict on every kind of route (evidence/routes.txt)
14 routes, both gates on the SAME WORK directory (iverilog's: the pre-patch lines verbatim -- for bench_gate.sh with $J
set, since HEAD's is broken; the generator's: the final annot_gate.py). Verdict SAME on all 14: both PASS (ANNOTATE_DONE,
0 SDF warning / error lines; the gate: 0 refused).

| route | kind | arcs (IOPATH / INTERCONNECT / SETUPHOLD) | gate's accounting beyond "placed" | gen s | iverilog s |
|---|---|---|---|---|---|
| A crcu8 s1 x2 | Dynamatic x2 | 2221 / 4397 / 1450 | - | 0.7 | 6 |
| B lfsrfind s3 x4 | Dynamatic x4 | 5423 / 10312 / 3660 | - | 1.1 | 18 |
| X varshift s3 x8 | Dynamatic x8 | 31098 / 51593 / 9516 | - | 5.6 | 843 |
| C fibcall s3 x2 | Dynamatic x2 | 7715 / 13936 / 4626 | - | 1.4 | 36 |
| W xbingcd s1 x2 | Dynamatic, wide host | 14633 / 30821 / 17946 | - | 3.2 | 259 |
| V4 test_memory_12 s1 x4 | Dynamatic, RAMB18 | 2749 / 5222 / 1068 | 102 constant ties unused | 0.5 | 7 |
| IR image_resize s1 x2 | Dynamatic, RAMB18 port B | 7493 / 13603 / 4718 | 26 ties unused | 1.4 | 33 |
| lfsr_s1 (lfsrfind s1 x2) | ours x2 | 20528 / 39241 / 9346 | cycle level 14827 / 29846 / 8426; latch SETUPHOLD 8 | 3.6 | 26 |
| lfsr_s2 (lfsrfind s2 x4) | ours x4 | 22935 / 43067 / 9346 | cycle level; latch 8 | 4.0 | 20 |
| horner_s2 (x8) | ours x8, 27 DSP48E1 | 396452 / 81923 / 9346 | cycle level; latch 8 | 20.3 | 2413 |
| brl_s4 (branchloop s4 p8) | ours p8 | 29461 / 52041 / 9346 | cycle level; latch 8 | 4.8 | 94 |
| mul_s1 (mul_example s1) | ours, 12 DSP48E1, RAMB18 port B | 174476 / 41292 / 9906 | cycle level; 52 ties; latch 8 | 8.7 | 1398 |
| gather_s4 | ours, DSP BCASC + RAMB18 | 43383 / 44644 / 10332 | cycle level; 204 ties; latch 8 | 4.6 | 115 |
| tm12_d1 (test_memory_12 rung d1) | ours, validation | 16686 / 34106 / 9458 | cycle level; 102 ties; latch 8 | 2.9 | 16 |

The three accounted classes are named in every annotate.log ("unused (named, not refused): ..."): constants into RAMB18
pins the model has no port for (the ICBUF drives nothing in vvp's run as in the generator's; gsplit drops it on ours), and
the SETUPHOLDs of the 2 latches every bench of ours has (no model checks a latch window: section 6). Port-B-off RAMB18
checks: 0 on these routes. The same 14 routed.sdf files are the census (evidence/census.txt): every line is one of the
forms the gate parses (0 unparsed), no INTERCONNECT line is closed (fasm2net's form).

End to end with the final gate (evidence/e2e.txt): the patched gls38.sh on crcu8 s1 x2 rc=0 (provenance "annotate:
ANNOTATE_DONE, 0 SDF warning/error lines" as before, plus the "annotgate:" line); the patched bench_gate.sh GATE_ANNOTATE=1
on lfsr_s2: "PASS 10/10 cycles 865 VERDICT: EQUIVALENT | annotate DONE sdf-warn/err 0", no iverilog, no vvp.

During the work the gate first refused real routes three times, each time a gate bug, not a route defect, fixed before the
final runs: constant ties into RAMB18 pins with no model port (image_resize), ICBUFs into cycle-level cells and dropped tie
ICBUFs on the split netlist (lfsr_s1, mul_s1), and latch SETUPHOLDs (every bench of ours: iverilog never saw a TIMINGCHECK,
the generator never checks a latch; accounted, not refused).

## 5. Negative controls (evidence/negctl.txt)
30 controls, one edit each, every one on a route both gates pass: 26 on crcu8 s1 x2 (Dynamatic; routed.sdf edits go
through gen.py with gls38.sh's environment, annot.sdf edits are made on gen.py's output; scripts/neg.sh, edit_sdf.py) and
4 on lfsr_s1 (ours, the split netlist; scripts/neg_ours.sh). Each control is one arc / cell / file, so its refusal must
come from the edit (the base route has 0 refusals in both gates). The generator gate (final version, negfinal.sh)
REFUSES all 30. iverilog's gate (gls38.sh's rule; on lfsr_s1 bench_gate.sh's pre-patch split recipe) FAILS 10 and
PASSES 20.

Named by both (10): the class iverilog names -> the gate's class.
| control | edit | iverilog | generator gate |
|---|---|---|---|
| a_missing_instance | annot.sdf CELL INSTANCE -> c_999999 | Unable to find | missing-instance |
| a_star | annot.sdf INSTANCE * | vvp segfault (rc 139), no ANNOTATE_DONE | missing-instance |
| a_celltype | annot.sdf CELLTYPE SLICE_LUTX -> CARRY4 | is not a CARRY4 | celltype |
| a_missing_port / missing_port / s_missing_port | IOPATH A9 -> O6 (annot.sdf; routed.sdf; lfsr_s1 annot.sdf) | Unable to match ModPath | no-path |
| no_path | routed.sdf FF IOPATH CK Q -> SR Q | Unable to match ModPath SR -> Q | no-path (+ no-arc: the FF lost CK -> Q) |
| a_pulse | annot.sdf pulse-rejection value | Pulse rejection limits ignored | malformed |
| a_syntax | annot.sdf syntax error | SDF ERROR syntax error | malformed |
| a_fourvals | annot.sdf 4 delay values | vvp assert (rc 134), no ANNOTATE_DONE | malformed |

Missed by iverilog's gate (20), with what the generator would have run instead (gen.py / gensim on the edited route):
| control | edit | iverilog | generator gate | why it matters (what the generator runs) |
|---|---|---|---|---|
| a_missing_file | annot.sdf removed | `WARNING: Unable to open SDF file` (not "SDF WARNING": the rule passes) | malformed + not-annotated | nothing was checked at all |
| a_negative | annot.sdf ICBUF delay -50 | clamped to 0, silent | malformed | a 0 ps wire in vvp |
| a_cond | annot.sdf COND A6 (IOPATH A5 O6) | ignored, silent | malformed | vvp never applied the arc |
| a_timingcheck | annot.sdf TIMINGCHECK added | ignored, silent | malformed | gen.py never writes one: annot.sdf is not gen.py's |
| missing_instance | routed.sdf CELL INSTANCE renamed | silent (gen.py drops the arcs: "claimed 6618 -> emitted 6616") | missing-instance + no-arc | the real LUT runs at the nominal 124 ps |
| celltype | routed.sdf CELLTYPE SLICE_LUTX -> CARRY4 | silent (gen.py writes the JSON's type) | celltype | the LUT's arcs get CARRY4's band (0.365, not 0.2305) |
| iopath_dropped | routed.sdf LUT IOPATH A5 O6 deleted | silent | no-arc (INIT depends on A5) | A5 -> O6 at the nominal 124 ps |
| negative / empty_triple / edge_iopath | routed.sdf IOPATH -50 / (::) / (posedge CK) Q | silent (gen.py's regex drops the line) | unparsed + no-arc | the arc at the nominal |
| cond | routed.sdf COND A6 (IOPATH A5 O6 999) | silent | unparsed + not-from-route | gen.py bakes 999 UNCONDITIONALLY (misread) |
| tc_other | routed.sdf SETUP check added | silent (gen.py drops it) | unparsed | a check the model never applies |
| sh_dropped | routed.sdf an FF's 6 SETUPHOLDs deleted | silent | no-check | the FF gets the default 50 ps aperture, not its window |
| ic_dropped / s_ic_rewire | an INTERCONNECT into a LUT pin deleted / the split netlist's pin wired to the raw net | silent | no-interconnect (+ dangling, unplaced) | ZERO wire delay into that pin |
| ic_dup | a second INTERCONNECT into the same pin | silent | interconnect-dup + dangling | gen.py keeps the last, other ICBUF drives nothing |
| ic_missing_target | an INTERCONNECT's destination renamed | silent | interconnect-ends + no-interconnect | the real pin reads the raw net (0 ps) |
| value / s_value | netlist_baked.v ICBUF D +1 ps / netlist_split.v LUT TA1O6 +1 ps | silent (it never reads the parameters) | value | the generator runs a number nobody annotated |
| s_missing_instance | lfsr_s1 annot.sdf CELL INSTANCE -> c_999999 | silent: gsplit_sdf's cut drops every cell not in the split netlist (11015 -> 11014 kept) | missing-instance + not-annotated | the split gate cannot see a missing instance at all |

After the generator switch annot.sdf is read by nothing but the annotation gate (the generator reads the parameters of
netlist_baked.v / netlist_split.v: evidence/negctl.txt's last block, every a_* control is accepted by gen_sim.py), so an
annot.sdf-only defect no longer changes a run; it still says gen.py's rewrite is not the route, and both gates name it.
The routed.sdf and netlist controls are the ones that change what the generator runs.

So the gate names every class iverilog names (same verdict, a class of its own for each), and 20 more. Where iverilog
fails by crashing (a_star, a_fourvals) the gate refuses with a line. No control shows a class iverilog names and the gate
does not; none was found where the gate is weaker, so no class keeps iverilog.

## 6. Not shown
- Breadth: one route per kind, as the farm / dynrepin / this helper built it (one placer seed each): 7 of ours (x2, x4,
  x8 + 27 DSP48E1, p8, 12 DSP48E1 + RAMB18 port B, DSP BCASC + RAMB18, a validation rung), 7 Dynamatic (x2, x4, x8, wide
  host, port B, test_memory_12, fibcall). The census of routed.sdf line forms covers these 14 files only; a construct
  none of them has (an edge-qualified or COND IOPATH, a decimal, another TIMINGCHECK) is refused `unparsed` -- the gate
  fails closed there, where iverilog's passed most of them (section 1).
- The gate checks the parameters of the netlist the generator compiles (netlist_baked.v / netlist_split.v), not
  delays.bin or the binary: gen_sim.py's reading of those parameters into its delay table is the generator's own step,
  shown by gensim_switch's byte compares against vvp, not here.
- Completeness (an arc the model needs but routed.sdf lacks -> prims.v's nominal) is checked for LUTs (INIT dependence
  with the constant pins fixed), slice FFs (CK -> Q and a SETUPHOLD), latches (CK -> Q) and the BUFG; NOT for CARRY4
  (which of the 52 arcs a carry configuration needs), DSP48E1 / RAMB18 groups (a group with no arc keeps ext.py's
  default) or F7 / F8 muxes. iverilog's gate checked no completeness at all.
- A latch's SETUPHOLD (2 latches in each of our benches) is accounted unused, not checked: SLICE_LATX has no setup /
  hold window in either build of prims.v nor in rt.c, so vvp's run never checked it either. A modelling gap of the latch,
  stated here, not changed (cells/gls is a memo key; the generator follows prims.v).
- The value check compares the generator's numbers with annot.sdf's, which gen.py wrote from routed.sdf with the band
  (GLS_SDF_BAND / GLS_SDF_BAND_CELL): a wrong band puts the same wrong number in both and passes. The band is named by
  the provenance "delays:" line, not by this gate.
- Split netlist: the gate trusts gsplit's class.tsv for which cells are cycle level (iverilog's split gate trusted
  gsplit_sdf's cut the same way, and silently dropped every annot.sdf cell not in the split netlist -- the
  s_missing_instance control). Whether the cycle model's timing matches the route is gsplit's check, not this one.
- No farm task ran the patched scripts. The Dynamatic farm bodies run gls38.sh at the pin commit, so they keep iverilog's
  gate until gen_annot_repin.patch (the pin) lands.
- Times: one sample per route on a node at load ~60 on 16 CPUs (iverilog's gate times are inflated by the same load).
