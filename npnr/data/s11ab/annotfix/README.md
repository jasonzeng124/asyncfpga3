# annotfix: abc9's DSP rows warn 51 times in the SDF annotation gate (np_s11b), a third judge gap

**Symptom.** In np_s11b all 15 abc9 rows of the DSP kernels (digitdiv, gather, memsum s1-4; horner s2-4) were PASS,
EQUIVALENT, controls ok, but `annot_smax=DONE/51 annot_meas=DONE/51`: NOT-CLEAN by rule 5 (ANNOTATE_DONE with 0 SDF
warnings). The count was 51 on every row, whatever the DSP count (2, 3 or 24).

**Repro.** abc9 memsum x2 s3 (row 129) on the desktop with np_s11b's body and tc/m14 (smoke2.sh, trees kept): the same
route as the farm's (kwin_smax_ps 3845665 on both), annotate DONE/51 at both corners.

**Cause.** The warnings come from the generator's SDF annotation gate, research/data/speed/gen/annot_gate.py (it
replaced iverilog's `$sdf_annotate` gate on 12-22; bench_gate.sh GATE_ANNOTATE=1 writes its output to annotate.log).
It checks every IOPATH of routed.sdf against the generator's model and refuses (`no-path`) the arcs into DSP outputs
the model has no port for: the same 2800 arcs (memsum s3) into CARRYOUT0-3, CARRYCASCOUT, MULTSIGNOUT, OVERFLOW,
UNDERFLOW, PATTERN(B)DETECT that gen.py drops since dsp_noload_arc. It prints at most 50 lines per class, then one
"... N more" line: 51 on every row. My 12-25 18:27 note to research said the dropped arcs were not the source; that
was wrong: gen.py drops them, but this gate re-reads routed.sdf.

**Fix (annot_noload_arc.patch, md5 7f18fa3f401e3e0fb9d09f177e1a80c9, on top of dsp_noload_arc + rmon_noesc).**
- cells/gls/gen.py: dsp_noload_arc's rule becomes two functions, `loaded_bits(cells, top)` and
  `dsp_noload_arc(c, a, z, loaded)`; main() calls them. Behaviour unchanged.
- research/data/speed/gen/annot_gate.py: an IOPATH the model has no slot for, on a DSP48E1, where
  `gen.dsp_noload_arc` holds, is accounted `unused` ("IOPATH into a DSP48E1 output the model has no port for, on no
  load (gen.py drops it: dsp_noload_arc)"), as the gate already accounts constant ties and port-B-off checks. The
  GENANNOT summary gains "unused DSP no-load N". One rule in one place for both tools.

**Test (test.sh, test.txt; memsum s3's g_flip route).**
- A: the gate before the fix: 51 warnings, rc 1 (the farm's count). After: 0 warnings, GENANNOT DONE, rc 0, 2800 arcs
  unused; every other count unchanged (63558 IOPATH: placed 46735, cycle-level 14023).
- B: gen.py before vs after on the route: all 7 output files and stdout identical.
- C (NEG): DSP48_X0Y27's CARRYOUT3 put on a new net a top output reads: the gate refuses its 173 arcs (51 lines again,
  2627 unused), and gen.py exits with "SDF arc CARRYINSEL1 -> CARRYOUT3 has no port in the model".
- D: the same net with no reader: the gate accounts all 2800 as unused; gen.py drops the arcs, then refuses the cell
  by its existing check ("output CARRYOUT3 is connected and not modelled"). abc9 leaves those pins absent from the
  cell (both DSPs here), so this case does not arise; if it did, gen.py would stop the GLS before the gate runs.

**Judge.** collect_s11.py's --fixes now has levels: a row carrying more of the listed fixes may replace an earlier
NOT-A-BOARD-ROUTE / FLOW-FAILED row or one whose annotation gate warned; codes are grouped per level. Checked: np_s11a
+ np_s11b with the two old fixes gives the same judgement as before; a level-3 row replaces np_s11b's DONE/51 row
(listed); a level-3 row cannot replace a CLEAN row, nor a same-level row (both refused).
