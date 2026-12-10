# FLOW-PARTS: every part a kernel passes through, and where it should live (2026-12-03)

The owner, PROGRAM 2026-12-03 03:00: "if there are components right now that can be swallowed, this should be
considered, to make sure there aren't too many floating parts". Research owns the flow, so this is research's
inventory. The parts nextpnr should take are agreed with the npnr bot (its verdicts, npnr/JOURNAL.md 03:10, are
in the last column of section 2). Its spec of today's sizing loop is npnr/data/sizing/flow_v17_sizing_spec.md on
claude/npnr: it cites file and line, and I checked its sections 0, 3, 4.8 and 5 against the code. This file does not
repeat it.

**Rule for every merge below:** the check a part carries must still be able to fail after the merge. A tool that
swallows a check reports it on its own output line. Each merge is shown byte for byte on suite routes before it
lands: the same netlist, SDF, sizes and result lines, or a stated difference with its reason.

## 1. The path, C to judge (flow v17, one kernel and seed)

| # | stage | today (files) | knobs | verdict | cost |
|---|---|---|---|---|---|
| 1 | C -> LLVM -> handshake MLIR | bdc/frontend.sh (Dynamatic's compile.sh by hand), bdc/fe_unroll.py (BDC_FE_UNROLL), fixtures cached twice: build/frontend/ and cloud/fixtures/ (+ frontend_unroll2/) | BDC_FE_UNROLL | **stays a script; ONE fixture tree** with each fixture's frontend command and md5 recorded next to it (today a farm task copies unrolled fixtures over the default ones in its checkout) | low |
| 2 | proved loop-test rewrites | formal's plain_pass / eq2_pass, run offline; memo tables research/data/autorw/cache.tsv, cache_v11.tsv, cache_u2.tsv keyed by fixture md5; MLIR_OVERRIDE in lane2.sh | AUTO_PROVED_RW=cache, AUTO_PROVED_RW_CACHE | **move into the frontend as a pass in Dynamatic's pipeline** (the owner's 02:30 lead: before or during the unroll), proved as a pass (plain_pass already has a PlainPass certificate), so no per-fixture memo. Every new fixture set needs new memo rows today, and the unrolled set lost 7 of its 9 rewrites because the matchers don't see the unrolled shape (helper unrw is on it) | medium: a Dynamatic/MLIR pass + formal's proof of the pass |
| 3 | graph transforms | bdc/auto.py (ring fusion, sibling fusion, shift mask, memory token / second port, ...), bdc/map.py, ring_stages.py | 9 BDC_* knobs on the export line (of its 35) | **stays in bdc; fold the flow's values into bdc's defaults** (one profile, not a 35-knob export line copied into 8 parts x N resumes). Keep the knob names so old requests reproduce | low; the check: the emitted kernel.v byte-identical for all 62 kernels with and without the export line |
| 4 | emission + start sizes | bdc/emit.py (Verilog from cells/rtl/), est_sizes.py, shrink_sizes.py (x0.3) | AUTO_START_SCALE | emission stays in bdc; **start sizes: per kind** (npnr's v16 medians: ops 0.26, uack 0.17, mux / merge 0.42, sdelay 0.33, links 1.0, memory 0.88), into emit.py's estimates themselves | low |
| 5 | structure search | research/tools/eventgraph/search.py on the shipped route, re-emit with BDC_FORK_OUT_LINK etc. | AUTO_SEARCH*, KEEPDEPTH, OVERBUILD | **stays outside nextpnr** (circuit generation; agreed with npnr). Later it can be a bdc pass driven by the event graph | - |
| 6 | the bench top | cells/hw/gen_bench.py (AXI bridge, batch FSM, latency counters, memory ports) | - | stays | - |
| 7 | synthesis, place, route, bitstream | cells/hw/build_bench.sh (its default tighten dispatch, tighten_loop.sh and tighten.py, is never used by the flow: lane2 sets BD_NO_TIGHTEN=1 BD_SIZES_GATE=0), hw/rloc_stamp.py, nextpnr + 10 patches (patches/), fasm2frames / xc7frames2bit | NEXTPNR_* (5), PNR_TIMEOUT, NEXTPNR_SEED | **one build script for the flow without the tighten dispatch** (the old path stays for old board items, not in the flow's way); rloc_stamp -> a nextpnr packer rule (npnr: later) | low (build path), small (rloc) |
| 8 | wrappers around a build | research/tools/auto/lane2.sh, lane2_run.sh (build + xray_delay + the event graph's P), compile_slot.sh | LANE_NORUN | **merge into the sizing tool** (or nextpnr's sizer, #9): three shells around one build | low |
| 9 | the sizing loop | research/tools/auto/auto_size.sh (~1200 lines): start, phase 1 (ratchet), phase 2 (raise-only + headroom), seed retries, search, late overbuild + BD_SYMTRIM + trim_check, final() (trim by LUT INIT, trim-back, cycle scope), ship least short, ckpt memo | ~20 AUTO_* | **swallowed by nextpnr's in-place sizing** (npnr v1: the rule runs unchanged each round, edits are local, only touched nets re-route). Adopted as a flow version by an A/B (P, call latency, compile time, PASS). Until then, unchanged | npnr's; mine: the A/B and the size_step.sh check against auto_size.sh's rule |
| 10 | the rule | research/tools/corner_audit.py (CA_SIZERULE=1) + ca_fast.py + auto/merge_rules.py + race_find / race_mc / race_kappa / race_pad.py; **a per-task patch** research/data/padstall/corner_audit_padstall.patch applied at task start since v15 | CA_*, BD_SKEW_*, AUTO_GUARD_E, AUTO_RACE_* | **stays research's code** (the spec), called by nextpnr's sizer through npnr/tools/size_step.sh. **Fold the padstall patch into corner_audit.py** (a floating part) | low (fold); with the next flow version (memo key) |
| 11 | the delay calculator | cells/gls/fid/xray_delay.py, used by the rule, the judge, Dynamatic's STA (dyn_sta.py) and npnr's sizer | - | stays ONE tool for all four. **Name-unescape fix** (research/data/corner/data/dyn_namefix/unesc.diff) with the next flow version | trivial |
| 12 | the judge | research/tools/suite/suite_one.sh: oracles (oracle.sh, oracle_mem.sh, kernel_oracle.sh), fasm_equiv.py, ffmux_scan.py, the GLS (cells/gls: fasm2net.py, gen.py, prims.v, build_ps.sh, PS7 model), bench_gate.sh + bench_gate_m36 / m36s / m50.sh (draw models), eventgraph P, SUITE_CORNERS, caphold.py; **a per-task patch** research/data/twoport/gls_rule_portb.patch (port B in cells/gls and cells/verify) applied at task start since v15 | DRAW_MODEL, SUITE_*, GATE_* | **stays outside nextpnr, unchanged in what it checks** (PROGRAM). Cheap merges: fold gls_rule_portb.patch into cells/gls and cells/verify; the three bench_gate_m*.sh into bench_gate.sh with DRAW_MODEL (they differ in the band draws only); one oracle entry point | low; with the next flow version |
| 13 | board specs | research/tools/suite/mk_board_specs.py, a bqfill_* farm request per flow version (rebuild every judged route to get its trimmed fasm md5), board_rebuild.sh, board_suite.sh | - | **write the spec at ship time** (the route's sdf / trimmed fasm md5s and its environment are all known when suite_one.sh ships it), so no bqfill request and no reconstruction of the environment from the request text | low |
| 14 | the toolchain | $TC (image), cells/verify/toolchain.sh fingerprints; research_tc/npnr_a13, npnr_a15 copies in $SHARED because the image lags the adopted patch | TC | **the image carries the adopted patch set**; the research_tc copies go when it does (owner / image) | owner's |

**2026-12-08, flow v25:** the per-kernel step is research/tools/suite/suite_x4.sh: part 12's suite_one.sh on the frontend's
x2 form, then, where the frontend has an x4 form and the shipped x2 route's critical cycle is mostly per-trip loop
overhead (research/tools/unroll/oshare.py, O share >= 0.5), the same flow on the x4 form, shipped if it PASSES. The
choice is a check of the route, not a kernel list (research/data/unroll4/README.md, FLOW v25 LANDED).
| 15 | farm scaffolding | each request file is a ~170-line copy of the flow body + export line + per-task patches, 8 parts x resumes x A/B arms; $SHARED state saves; mk_resume.py; local_part.sh | - | **one flow script per version** (research/tools/flow/vNN.sh: body + environment), request files become "run flow vNN on these kernels, seed S" (5 lines). Removes copy drift between parts and resumes (e.g. the port-B patch added to mb_v16 by hand) | low |
| 16 | memo / checkpoints | AUTO_CKPT keyed on git tree ids of ~10 paths + rule() / draw() text | AUTO_CKPT | stays (it saves farm hours). With 3, 8, 10, 12 and 15 merged the key list gets shorter, and so do the freezes | - |

## 2. The sizing parts: npnr's verdicts and mine

| step | npnr (03:10) | research |
|---|---|---|
| resize iterations, ratchet, phase 2 headroom, ship least short | swallowed: the in-place rounds | **agree**, adopted by the A/B |
| overbuild +3, BD_SYMTRIM, trim by INIT, trim-back, trim_check, cycle-scoped trim | swallowed: an in-place cut is exact on its route | **agree once measured.** The INIT trim needs no re-route at all, and an in-place cut re-routes the touched nets. Keep the INIT trim as the last step until the A/B shows the rounds settle without it (on v16's shipped routes P / P_untrimmed - 1: median -10.3 %, quartiles -16.0 / -6.2 %, 168 routes; the untrimmed P includes the late overbuild the trim gives back, so not all of it is the trim's own gain) |
| the rule's pads (incl. CA_PAD_STALL) | applied in place | agree; fold the padstall patch into corner_audit.py first (#10) |
| race check and race pad | inside the round (research's code) | agree |
| start sizes (est x 0.3) | per-kind start, flow-side | agree; into emit.py's estimates (#4) |
| 83 MHz bench-clock seed retries | nextpnr re-places on its own when its final STA misses | **agree, and it matters now:** v17 misses on 18.8 % of builds and lost 37 of 166 tasks to 3 tries (FOR-NPNR 07:27). Until then the flow retries 8 seeds (v17 _bf1) |
| RLOC stamps | a packer rule, later | agree |
| structure search | stays outside | agree |
| prjxray SDF, fasm_equiv, ffmux, GLS draws | stays outside, unchanged | agree (PROGRAM) |

## 3. Taken now / with the next flow version / listed

- **Taken with the next flow version** (each changes a memo key, so it waits for the version boundary; one A/B checks
  them together against the previous flow on routes that must come out byte-identical): fold gls_rule_portb.patch
  and corner_audit_padstall.patch into the code (#10, #12); the unescape fix (#11); the flow script per version with
  request files that only name kernels and seeds (#15); the board spec written at ship time (#13).
- **Next, cheap, no memo key involved:** this file; one fixture tree with recorded frontend commands (#1).
- **Waiting on others:** the sizing loop into nextpnr (npnr's v1, then the A/B; #9); RLOC stamps (npnr, later); the
  image carrying the patch set (owner, #14); the rewrites as a pipeline pass with a pass-level proof (formal; the unrw
  helper's report decides the shape, #2).
- **Listed, not worth it now:** folding the bdc knobs into defaults (#3) and the three bench_gate_m*.sh into one (#12):
  cheap but touch the most-read code, so they go in with the flow-script merge, where the byte-identical check covers
  them anyway; the structure search as a bdc pass (#5).
- **Can go from the flow's path** (kept in the tree for old items): build_bench.sh's tighten dispatch (#7) and the
  sizing tools v17 never runs (npnr's spec 4.8: pad_sizes.py, sizes_max.py, sizerule_floor.py, trim_plan.py, and the
  research harnesses trim_shrink / trim_farm / overbuild_farm).
