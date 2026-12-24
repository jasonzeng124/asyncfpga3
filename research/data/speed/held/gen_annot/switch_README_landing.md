## The SDF annotation gates on the generator: gen_annot.patch (helper gen_annot, 2026-12-22). Prepared, NOT applied
(Insert after "The Dynamatic farm bodies re-pinned" section; it amends landing item 7 and "Not shown" below.)

What it changes (research/data/speed/gen/annot/README.md has the evidence):
- NEW research/data/speed/gen/annot_gate.py WORK NETLIST [CLASS_TSV]: every arc of the route's SDF (routed.sdf, what gen.py
  read) is PLACED in the netlist the generator compiles at annot.sdf's number, accounted CYCLE LEVEL (split netlist), named
  UNUSED (3 named cases), or REFUSED with a class; annot.sdf is checked as iverilog's annotator read it (instance, cell
  type, prims.v specify path, number forms). Output in vvp's format (SDF WARNING lines, ANNOTATE_DONE), so every reader of
  annotate.log is unchanged. 0.5-20 s per route (iverilog's gate on the same routes: 6 s to 40 min, load ~60).
- research/tools/dyn38/gls38.sh step 4: gate.vvp (iverilog tb_gate.v + netlist.v + prims.v + host + dyn38_mem.v, then vvp)
  -> annot_gate.py on netlist_baked.v. Same rule (ANNOTATE_DONE, 0 `SDF (WARNING|ERROR)` lines), same provenance line
  "annotate:  ANNOTATE_DONE, 0 SDF warning/error lines" (byte-identical: dg_task.sh's provl and repin's cmp_farm.sh compare
  it), plus a NEW line "annotgate: research/data/speed/gen/annot_gate.py: GENANNOT DONE: ..." that neither regex reads.
  A choice: if the comparers should see the gate's identity, add `annotgate` to their regexes (then every reference made
  before this patch differs on that line).
- research/tools/eventgraph/bench_gate.sh GATE_ANNOTATE=1: gsplit of netlist.v + gsplit_sdf + iverilog + vvp (broken at
  HEAD: $J unset, so it printed "annotate MISSING") -> annot_gate.py on netlist_split.v + class.tsv. Verdict field format
  unchanged ("| annotate DONE sdf-warn/err N", N = SDF warning lines). Callers: research/tools/{unroll_collatz,
  single_loop,twophase}/gls.sh (they read annotate.log themselves; they now get a real verdict instead of ANNOTATE_DONE=0).
- No knob brings vvp back in either script.

Land order and conditions:
1. AFTER the held patches, in held/README.md's order: since 13:1x gen_s6 / gen_dyn_wide / gen_dyn_portb /
   gendyn_campaign are landed (a81e2b3a33, a5168e0168; research/data/speed/gen = 5ac8d6b4, the tree the worktree had), so:
   HEAD + switch/gensim_switch.patch + switch/repin/repin.patch + gen_vcd.patch, then gen_annot.patch, then (item 3)
   gen_annot_repin.patch. It edits files gensim_switch / repin edit (gls38.sh, bench_gate.sh, pin38.sh). Checked on scratch
   indexes (annot/scripts/make_patch.sh): at e845f4f0d7 + all seven -> the tested tree; at b685d00778 + the three -> the
   same dyn38 / dyn38c / eventgraph / cells/gls / annot trees as tested, pin38_ok holds. At e6eaf83335 and 8cf1c24572
   (gen_x7's e6eaf83335 edits research/data/speed/gen/README.md) gen_vcd.patch itself no longer applies (README.md hunk at
   line 497: rebase gen_vcd, not this); gen_annot.patch and gen_annot_repin.patch still apply there, touch nothing gen_vcd
   touches, and every tree they touch equals the tested one except what gen_vcd would add.
2. MEMO KEYS: it changes research/tools/eventgraph (bench_gate.sh) -> auto_size.sh stk_key and suite_one.sh dck_key (+ m36 /
   m36s / m50) move, the same keys gensim_switch and gen_vcd move: land it in the SAME quiet window (item 4), ideally the
   same commit as gen_vcd or right after it, so the keys move once. It changes research/tools/dyn38 (gls38.sh) -> the
   Dynamatic pin (below). cells/gls, corner_audit.py, cells/verify: unchanged.
3. The Dynamatic farm bodies run gls38.sh at the PIN commit, not HEAD: with gen_annot.patch alone they keep iverilog's
   gate (the switch commit's gls38.sh) -- correct but slower, and the "no vvp in the bodies" goal is not met.
   gen_annot_repin.patch sets research/tools/dyn38c/pin38.sh to the tree with this patch: PIN38_DYN38 60592854c5
   (was 2744ccba93), PIN38_GEN 35dfb3e139c80512 (was c30c6bdca5ebe829; annot_gate.py added to PIN38_FILES, and the key
   now also covers gen_vcd's gen_sim.py / rt.c changes, which precede it), PIN38_GLS unchanged; new tag gdb6ba9fb. These
   values hold only with gen_vcd's generator files as held (md5 71035ba7): if gen_vcd is rebased with other generator
   changes, or does not land first, `pin38_show` at the landing commit gives the values to use (as item 5(b)). A re-pin changes PIN38_TAG, so resume state of the old tag is
   not reused (an in-flight Dynamatic edge search refiled afterwards restarts). Best: if repin.patch has not landed yet,
   land repin.patch + gen_annot_repin.patch together as ONE re-pin (one tag change), with item 5's conditions (a)-(d);
   pin38_show must then name the gen_annot commit. Otherwise land gen_annot_repin.patch alone under the same conditions.
   Pilot of the patched gls38.sh: 7 Dynamatic routes (x2, x4, x8, wide, port B, test_memory_12, fibcall) rc=0 with the
   generator gate DONE and iverilog's gate DONE on the same WORK (annot/evidence/routes.txt); the rest of run38 (sweep,
   edge) does not touch the gate, and the provenance lines the comparers read are byte-identical. Not run: a farm body
   (vdyn.sh / vdynr.sh / dynedge38_*) at the new pin.
4. research/data/speed/held/switch/callsites.txt: the rows for gls38.sh's gate.vvp and bench_gate.sh's GATE_ANNOTATE
   change from NOT COV (vvp) to SWITCH (annot_gate.py). Still vvp after it: fullstack_dump.sh / corner/fullstack_bands.sh
   (unless gen_vcd lands), Dynamatic's RTL checks (build38.sh, front.sh), and the copies of the old gate recipe in data
   dirs (research/data/trace37/meas_dump.sh, research/data/validation/trace/*/meas_dump.sh, trace_gls.sh) -- evidence
   scripts, not flow bodies.
5. Item 7 ("the SDF annotation gates stay on iverilog + vvp") is superseded by this patch once it lands.

Not shown (details in research/data/speed/gen/annot/README.md section 6): one route per kind, one seed each; no farm task ran
the patched scripts; CARRY4 / DSP48E1 / RAMB18 arc completeness is not checked (LUT / FF / latch / BUFG are); a latch's
SETUPHOLD is accounted, not checked (SLICE_LATX has no window, in vvp's run as in the generator).
