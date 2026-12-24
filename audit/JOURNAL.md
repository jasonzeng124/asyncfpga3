# Audit journal

## 2026-10-27 -- branch created
Program in audit/PROGRAM.md.

## Session Tue Oct 27 03:27:09 UTC 2026
Session session_01HC49FyHr5QA8JKjiqPQGZv. Lock was free (epoch placeholder).
Audited heads: formal=71ee3e8 research=19a93c1.

### progress 03:32
Lean 4.35.0 from GitHub zip (audit/tools/install_lean.sh, no elan). Clean worktrees of
origin/claude/formal 71ee3e86 and origin/claude/research 19a93c1. `lake build` of formal running
(Cells built quickly; Mathlib from source in progress). Research toolchain restoring via
cloud/setup-toolchain.sh into ~/audit-tc (cache hit). Textual sorry/axiom grep clean (2 hits in
comments). Wrote audit/tools/axiom_audit.sh (own collectAxioms over every Formal.* constant).
Subagents running: A/B/C statement+witness+mutation audits, transcription fidelity, GLS
sample-at-fire reproduction, rules J/I/F reproduction. #1 bitstream sha256 matches.

### progress 03:33
Toolchain restored (nextpnr sha256 9c732bc6303458df = committed toolchain.txt). BQ#1 route rebuild started in
clean worktree wt-rb1 (19a93c1). BQ#3 "~9%" found OVERSTATED from their own tables (8-seed vs 4-seed mean);
see audit/findings/research-stats.md.

### progress 03:41
Subagent results in: GLS findings (4 CONFIRMED, research prims.v "identical timestamps" comment OVERSTATED),
rules J/I/F (shard B's "68-161 ps wrong way" REFUTED: fast/slow corners misread as rise/fall; I verified in
prjxray makesdf.py; research bd_prims_sim.v has the same misreading -> REFUTED), shard C (3 OVERSTATED, rest
CONFIRMED, 10/10 mutants break), transcription (0 mismatches). BQ#1 rebuilt from clean: sdf md5 and bit payload
identical; routed.json md5 not reproducible (embedded paths). Still running: shard A and B statement audits;
formal lake build (Mathlib).

### progress 03:46
Formal clean build OK (981 jobs). Own axiom audit: 6707 constants, 0 bad; planted-sorry control caught 4/4. BQ#1 routed GLS with own judge + negative control delegated.

### progress 03:47
Shard A audit in: 2 OVERSTATED (rule A κ≤1/11 vs code truncation, verified tighten.py:1106; involution transfer lemma not formalised), minor wording; rest CONFIRMED with witnesses. Pass-2 build of formal head d420b53 started (wt-formal2).

### progress 03:54
Shard B audit in (1 OVERSTATED + scope notes; 13 CONFIRMED; new necessity result for C-element fork wait). Formal head d420b53: clean build OK, own axiom audit 9121/0 bad. Launching statement audits of the new modules.

### progress 03:59
Python claims in: C-10c numbers reproduce exactly but headline overstated (one silicon ring; global median scale drives the ratios). Research fasm2net checker works (negative controls) but reports NOT EQUIVALENT on the reproduced BQ#1 route: 3 A6 pins tied GND in JSON, unrouted, VCC on chip (harmless for those LUTs).

### progress 03:58
BQ#1 routed GLS reproduced with own judge: 16/16 correct (6149 laps); negative control (uori4 zeroed) fails as it should. routed.json md5 deterministic across my 2 runs (5703...) but != claimed 1c6a1fb9: unresolved.

### progress 04:07
Pass-2 A/B (d420b53): ArbHeldTimed/ArbHeldTimed2 'prjxray arcs' use the 56/124 rise/fall misreading (verified ArbHeldTimed.lean:583-615) -> threshold/margins are artefacts; MOUSETRAP 'iff' is only sufficiency. XSim, SAF (matches GLS value-change scheduling), Lib INITs, TernaryPhases, MuxTree, ArbBinary CONFIRMED. Running: C2 (import/fasm/ringcheck/rules), BQ#2/#3 + rule F gap.

### progress 04:16
Pass-2 C (d420b53): import/bitstream/RingCheck/Rules CONFIRMED with own resynthesis, own routes and bit read-back; two small overstatements (402 vs 403 ps; Kleene 'specs' are same-INIT transcriptions). Remaining: BQ#2/#3 agent.

### progress 04:27
Pass 3 started: formal head c5c6d8b building (ArbCorners 482f624, PipeTimedN ac753c1 new); research agent on eda0c0c bit controls, 9a02f6f collatz64, speedup tables. Research bd_prims_sim.v still has the 56/124 rise/fall comment at origin head.

### progress 04:57
Usage limit hit ~04:30-04:50 UTC: BQ#2/#3 and research pass-3 agents stopped mid-run and the formal3 build was killed at its time limit (new head imports ~2130 Mathlib jobs). All three restarted/resumed at 04:57.

### progress 04:58
BQ#2/#3 reproduced on default seed: sdf md5s match, GLS 16/16 both (own judge), #3 +8.7% loop vectors on this seed; rule F's omitted hop term leaves BQ#3 safe (+888 ps). #2 routed.json md5 does not reproduce while #3's does -> REFUTED row (recorded md5s for #1/#2 not from this commit's build).

### progress 05:01
Research pass 3 (9a02f6f): xorshift 1.71x/1.72x REFUTED as comparisons (6- vs 14-vector fits; verified journal lines 749/757); dsp_areg control OVERSTATED (detects an illegal injected state, not the real AREG=2 bug); collatz64 provenance overstated (named tool commit lacks rule F) though seed 3 with current tools is clean; bd_prims_sim.v still unfixed. Waiting on formal3 build.

### progress 05:55
New heads: formal 297d12c (1e7947a tcheck on 4 gcd_hw routes claims rule-pass/tcheck-fail rows incl. J 67/70 -> board risk; reproduction launched), research 7ad18c4. P3 (ArbCorners/PipeTimedN) agent running.

### progress 05:59
P3 (c5c6d8b): ArbCorners/PipeTimedN proved as stated; OVERSTATED: ArbCorners assumes q on ugrant pin A3 but formal's own read-back routes use A5 in 3/4 seeds (verified A5 arcs in prjxray CLBLM_R.sdf) -> rule J 8 ps optimistic not 26 conservative; guarded-rule-J FAST_MIN coverage needs a single wire ratio (cex -118.5 ps); PipeTimedN unit witness degenerate (auditor built a non-degenerate one).

### progress 07:18
Research responded (2b52380, 7a8199b, 769c67c). Verified: new rule F t_flush=724 is exactly the safe boundary in my chain sim (723 skips links); uack classification fix reads right; BOARD-QUEUE corrections accurate except the 'embedded paths' explanation of the routed.json md5. New formal heads (e45eee3 capstone pieces, 2610f5f) queued; tcheck reproduction still running.

### progress 08:08
Formal eecc6f7: clean build 3096 jobs, 0 sorry (48 min). All-modules axiom audit cannot import two XAudit modules together (both define main); wrote audit/tools/axiom_audit_permod.sh (per-module) and running it. P4 statement audit (gcd_hw capstone, ArbOverlapRace, RtFb generated files) launched.

### progress 08:14
tcheck reproduction in: formal C-10g model omits slice OUTMUX delay (verified in prjxray-db); J rows partly refuted (one BQ#1 failure is an artefact, one seed-4 row worse). Board routes at one consistent corner, no band: BQ#1, BQ#2 clean; BQ#3 rule A ushrsi1 -36 ps fast corner (thin, model-dependent). Fast-early/slow-late: rule J 7/18 negative on all three (worst -472).

### progress 08:24
P4 (eecc6f7): gcd_hw_conditional has no gcd content (holds for any network; OVERSTATED as capstone); ring_ge3 graph confirmed by own re-export and netlist cycle search; RtFb 'safe in every corner' likely overstated (missing LUT->xMUX hop, as tcheck audit found); rig 305 ps witness pin-dependent. Per-module axiom audit still running.

### progress 08:39
Per-module axiom audit (fixed) catches the planted sorry (incl. transitive) and native_decide in ~/audit-plant: 4/4. Running on eecc6f7.

### progress 09:57
eecc6f7 per-module axiom audit: 31931 constants, 0 bad, 0 modules failed. Second usage-limit stop ~09:30-09:50 UTC (tcheck agent had already delivered its report). Next: re-audit newest heads.

### progress 09:59
Pass 5: formal f4696cc clean build started (Formal oleans removed, Mathlib reused); key claims 71f12a8 gcd_hw_circuit_safe'', 3e00ce4 RigContract (refutes a research explanation of board ok+err pairs), 2211e06 ResetGcdWave. Research agent on 6119060 xorshift re-baseline, 9452a14 collatz64, 5567170 GLS_MODEL=fid.

### progress 10:05
Research pass 5: xorshift re-baseline like-for-like CONFIRMED (own seed-1 fit 105.22); collatz64 coverage wording overstated (rule I audits 12/34 stages); GLS_MODEL=fid transport OK but no OUTMUX, file list in f3_model.md wrong.

### progress 10:40
Formal f4696cc clean build FAILS: RigContract.lean (3e00ce4) errors at 607-611/740/743 -- uses section variable e outside its section; cannot have compiled at its commit. Its claimed refutation of the research rig explanation is unchecked. Per-module axiom audit still running.

### progress 11:19
P5: gcd_hw_circuit_safe'' is about the real network and jointly satisfiable, but only by the all-silent run (no out0 latch in any witness): safety only. ResetGcdWave confirmed, 'real netlist' wording overstated. Contracts, ring liveness, RuntAck confirmed. Axiom audit of f4696cc still running (RigContract: no olean).

### progress 11:59
f4696cc per-module axiom audit hit the 2 h background limit (308 modules, ~30 s each, sequential). Rewrote as audit/tools/axiom_audit_par.sh (resumable, 3 jobs, one .res per module); rerunning.

### progress 12:00
New heads: formal (RigContract fix 807448a + claim withdrawal 21b1b7c; gcd_hw_circuit_safe3 with H_WALK proved; Events7 'CLEAN at both corners'; ipow/collatz token level), research (bd_prims_sim fixed 5d535d7; BQ#3 full-stack GLS at FAST_MIN/SLOW_MAX/band). Research pass-6 agent launched; formal pass-6 build after the f4696cc axiom audit finishes.

### progress 12:42
f4696cc axiom audit: 307/308 modules clean (45319 constants, 0 bad), RigContract no olean. Disk allowance ran out (0 MB) while copying Mathlib for pass 6; removed old formal worktrees (wt-formal..4, ~13 GB); pass-6 head 14482a6 now builds against a symlink to wt-formal5's Mathlib packages (same rev).

## Session Wed Oct 28 23:22:11 UTC 2026
Session session_01HC49Fxrcmbwk6CUFRH2vGC. Lock was stale (2026-10-27T12:42Z, ~35 h). Fresh container: no Lean, no
toolchain, old worktrees gone. Heads: formal=6863284 research=4051359 (formal +71 commits since 14482a6; research
+5 since 350f9be, mostly fid seed driver).

### progress 23:22
Lean 4.35.0 reinstalled (same sha256 bf8d54e4). Clean worktrees ~/wt-f7 (6863284), ~/wt-r7 (4051359). lake build
of formal from clean (Mathlib from source) and research toolchain restore started. Pass-6 pending items carried:
RigContract fix 807448a, bd_prims_sim 5d535d7.

### progress 23:24
Own textual grep of 6863284 Formal/ for sorry/admit/native_decide/implemented_by/extern/unsafe/csimp/axiom/opaque:
only comments and the Netlist constructor `.opaque`; no declarations. Four subagents launched: P7-capstone
(299a16f joint witness, fccbd1b liveness, 8965ea0 ipow, gcd_rig_first, Bnet generator), P7-kappa (861de85 kappa,
6763571 CornerCode, Involution*, TernaryChannels, RigContract), P7-onresearch (tie-off false path, GLS_SCALE_INST,
inverted FAST tuples, fid monitors, Events8), r7 (BQ#3 full stack + negative control, bd_prims_sim fix, xray_delay
OUTMUX, seeds_fid INCOMPLETE).

### progress 23:39
P7-onresearch in: tie-off false path in tighten.cell_boundary CONFIRMED on own ipow s3 route (-59 -> +4128 with
tie-offs dropped; conservative on the 4 routes but not by construction); GLS_SCALE_INST not applied to wire arcs in
wire-scatter mode CONFIRMED (silent); 28 inverted FAST tuples (all BRKH_INT) CONFIRMED by my own recount; CARRY4 /
SLICE_LATX sample-at-fire and FF X-hiding CONFIRMED; fid monitors gap CONFIRMED. Events8 and tcheck counts UNVERIFIED.

### progress 01:33
P7-kappa in (statement reading + own Python; Lean not yet run, build at ~3140/3270): ConstraintsKappa, CornerCode,
Involution*, TernaryChannels CONFIRMED by reading; OnNetlistArbKappa "exact per-pair thresholds" OVERSTATED (gap not
decided; own gap witness written); OnGcdArbKappa arithmetic reproduced, arc data vs route UNVERIFIED (routes not on
disk). audit/tools/run_p7k.sh waits for the build, then runs P7kAudit.lean + 7 mutants.

### progress 01:51
r7 in: BQ#3 full stack 16/16 at FAST_MIN/SLOW_MAX/band reproduced from a clean rebuild (sdf md5s match; I re-checked),
oracle matches gcd.c 16/16, unpatched-bits negative control fails exactly 5-8,11-13; bd_prims_sim fix, xray_delay
OUTMUX/FFMUX, seeds_fid INCOMPLETE logic CONFIRMED. No research refutation this pass.

### progress 01:56
Clean lake build of 6863284: EXIT 1. (a) Formal.Core.Delay.GLSPass (2a17ddf) does not compile: `d` unbound in
skew_fval (autoImplicit=false) -> REFUTED as checked. Root cause: formal/check.sh per-file mode runs `lake env lean`,
which ignores the lakefile's autoImplicit=false. (b) Formal.Net.MullerSI exit 137 = OOM (mine: too many concurrent
lean jobs); rebuilding alone. RigContract now builds -> CONFIRMED. P7k Lean: audit file compiles, 43 axiom lists
clean, 7/7 mutants fail (I diffed 3: real one-line semantic mutations). Killed the queued axiom audit (would have
raced the rebuild).

### progress 01:59
Rebuild of 6863284: every module except Formal.Core.Delay.GLSPass now builds (MullerSI OK alone; only GLSPass fails).
Per-module axiom audit (audit/tools/axiom_audit_par.sh, 2 jobs) started over all Formal modules.

### progress 02:01
P7-capstone in: gcd_hw_joint_witness CONFIRMED (out0 latches 6 = gcd 12 18; fed into the safety capstone itself;
mutants rejected) -- P5's open non-vacuity point closed. gcd_hw_live_final conditional (H_NO_DEADLOCK' open), no joint
witness. ipow_circuit_safe3 CONFIRMED with own overflow witness. Bnet generator reproduced from RTL (netlist sha256
matches). Pass 7 subagent work complete; axiom audit of 6863284 still running.

### progress 02:01
Research advanced to 73b08ca (CARRY4/LATX fid transport fix 78de9c2, DSP modes, acceptance --stack full, 8-seed BQ#3
full stack in progress). Pass-8 research subagent launched on clean worktree ~/wt-r8 (73b08ca). Formal unchanged.

### progress 02:29
Axiom audit of 6863284 done: 422 modules, 66779 constants, 0 bad, 1 no result (GLSPass, does not compile). Pass 7 on
formal complete.

### progress 02:33
r8 in (research 73b08ca): CARRY4/LATX fid transport fix CONFIRMED (X items still open by design); DSP model function
CONFIRMED but makes the DSP hard item unfalsifiable (x counted as MATCH) -> OVERSTATED; acceptance judge_full counts a
crashed unpatched run as full 'reproduces the board' (I read acceptance.py:519-538) -> OVERSTATED; BQ#3 seed 3 SLOW_MAX
reproduced with identical md5s and laps.

### progress 02:43
P8 (formal B 10-27 commits) in: Necessity rows, KleeneBox, LinkExact, ResetGcdVec2 CONFIRMED with scope notes; CTree
JSON 'exact' label mildly OVERSTATED; ArbPin2 per-arbiter numbers' provenance unverifiable (extraction not committed).
All audit files compiled against the 6863284 build, axioms clean, mutants fail. Both branches idle; next: wait for new
heads (heartbeat).

### progress 03:10
Both branches idle (formal 6863284, research 6edd071). Launched ev8 agent: reproduce Events8 gcd_hw slow/fast CLEAN and
gb seed-d ENTRY failures (UNVERIFIED row) with own route + own computation.

### progress 03:30
ev8 in: all 4 gcd_hw R5 seeds rebuilt (SDF md5s = recorded). Events8 slow/fast CLEAN CONFIRMED (ENTRY); gb seed-d
3 failures OVERSTATED: ua1 (-94) passes (+45) once prjxray a5lut->AMUX is charged (formal bands omit it on all 10,223
O5 arcs); -42 ps Events5->8 shift = per-pin LUT delay; A-events8.md:74 misstates Events5 (all 3 were listed, verified).

### progress 03:50
Branches idle. Launched r9: own full-stack BQ#3 seeds 4 and 5 at SLOW_MAX/FAST_MIN, ready to compare with research's
8-seed table when posted.

### progress 04:31
Research new: 54f2ce6 fasm2net decodes unused GND-source LUTs (seed-7 false livelock; seed 5 had 8 floating pips),
cf1fbf4 acceptance lut-pinmap MATCH. I read the MATCH json: genuine 7-vector non-completion, same dead set as my r7
reproduction -> CONFIRMED. Forwarded the decoder fix to the r9 agent (seeds 4/5 are affected: rerun with both decoders,
check the const-0 assumption against the routed JSON). Worktree ~/wt-r10 = cf1fbf4.

### progress 05:11
Research 6e679a5 (DSP hard items MATCH via x) read: disclosed caveat; my OVERSTATED label stands. d958b9d soft ring
items 'inside the band' -- noted, not audited yet. Seeds 7/9 FAST_MIN/SLOW_MAX rows posted; r9 still running 4/5.

### progress 05:48
Research 666ea57: gen.py dropped 1134/1218 SETUPHOLDs (negative side), so the default GLS flop setup/hold check was
silent on 284 flops in all earlier PASS results. Launched r11 agent (verify counts with own parser, rerun BQ#3, forced-
violation negative control, FFX/BUFGCTRL fid changes 923305d). Worktree ~/wt-r11 = 2f6dc9b.

### progress 06:12
r11 in: SETUPHOLD drop CONFIRMED (my own grep: 1218 lines, 1134 negative, rest SR); forced-violation control fires only
with fixed gen.py; BQ#3 still passes with margin. Historical default-GLS passes OVERSTATED on flop timing; BQ#1/#2
unverified under the fix. 923305d fid flop/BUFG changes CONFIRMED.

### progress 06:32
Research 82660cb: BQ#3 8 seeds x 2 corners 16/16. I recomputed every mean/range from the TSV: exact. Caveat: run on
fid 78de9c2 + 54f2ce6, before the SETUPHOLD fix, 923305d and 2nd decoder fix. Also new: d4896fe registered DSP48E1
model + dsp_areg property test (not yet audited). r9 (seeds 4/5) and r12 (BQ#1/#2 under fixed SETUPHOLD) running.

### progress 06:36
r9 in: BQ#3 seeds 4 and 5 at FAST_MIN/SLOW_MAX reproduced from clean, identical to research's TSV (md5s, laps). Seed 5
old-decoder PASS was luck of vector coverage (8 floating pips, unexercised ushrsi2 inputs); new decoder correct for
those sinks. 4/8 seeds now independently reproduced.

### progress 06:52
r13 in (d4896fe): registered DSP model matches yosys cells_sim on 1270 configs; but the dsp_areg FAIL rests on an
unverified decoder assumption (AREG=2 reading), and gen.py:173 defaults missing DSP register params to 0 (primitive
default 1) -- I read it. BQ#1/#2 re-run (r12) still running.

### progress 07:09
r12 in: BQ#1 and BQ#2 rebuilt (SDF md5s match) and re-run under the fixed SETUPHOLD check: 16/16, 0 violations, laps
identical, hold margins >= 425 ps; forced violation fails the run. All three board candidates' default-GLS passes stand.

### progress 07:55
New heads: formal 3e63dc1 (+24 commits: check.sh per-file now passes -DautoImplicit=false -- read, will test; GLSPass
withdrawn; kappa exact/tight withdrawn; Bj5 JSON; RigSrc joint witness; Necessity5, LutFbBridge, IpowCells, KleeneWin;
Fid3 GLS table), research 072f5f9 (acceptance status). Clean build of 3e63dc1 started in ~/wt-f9 (Mathlib packages
copied from wt-f7, same manifest). Agents: P9 (formal claims), r14 (Fid3 reproduction). Freed 5 GB of old work dirs.

### progress 08:06
r14 in: formal Fid3 GLS table reproduced (17 rows CONFIRMED, incl. resolver centre bias TLOOP-WIN/2 vs ~TLOOP/2, which I
read at fid_core.vh:82); Fid3's rise!=fall remark REFUTED in direction. Build of 3e63dc1 and P9 still running.

### progress 08:29
3e63dc1: clean build EXIT 1 only on withdrawn GLSPass (still under Formal/). Their fixed check.sh now FAILS GLSPass
(I ran it) -> fix CONFIRMED. P9 in: RigSrc joint witness CONFIRMED (closes UNVERIFIED row); Necessity5 iffs, KleeneWin,
IpowCells (contracts assumed), LutFbBridge (narrower than 'every') CONFIRMED; Bj5 JSON fixes CONFIRMED, 2 labels mild.
Axiom audit of 3e63dc1 running.

### progress 09:03
3e63dc1 axiom audit: 436 modules, 68113 constants, 0 bad, 1 no result (withdrawn GLSPass). r15 (ring128 summary,
BQ#2 full stack at 21cae6b) running.

### progress 09:13
Formal advanced to 84bc9e4 (+60 commits: GLSPass fixed, exact kappa thresholds, OUTMUX in Events8 bands, gcdnet
generator, Core/Prims, Involution trace/loop, ResetCapstone, ZeroDelayNet, ContractBridge, GLSResolve on research fid).
Clean build of 84bc9e4 in ~/wt-f10 (Mathlib packages moved from wt-f7, same manifest; wt-f7 removed). Agents P10a
(responses), P10b (A prims/involution/XSound2), P10c (B/C reset, zero-delay, ring), r16 (GLSResolve/GLSFid on research)
launched; r15 running.

### progress 09:20
r16 in: formal's GLSResolve findings on research fid reproduced with own C-element bench; fid_core.vh:35-37 'applied
late, not lost' REFUTED (read the lines myself; follow pulses <= TLOOP lost 40/40). GLSFid transcription CONFIRMED.

### progress 09:27
r15 in: ring128_summary soft MISMATCH reproduced exactly from 8 rebuilt routes (md5s match), grading correct; unstated
~1/3 false-fail rate of the all-7-inside criterion. BQ#2 full stack SLOW_MAX 16/16 reproduced. P10a/b/c running.

### progress 09:46
P10b in: Core/Prims arcs CONFIRMED (506/506 vs prjxray); Seq flop windows SLICEL-only -- SLICEM hold 262 > model 241 (I
checked slicem.sdf:618) -> OVERSTATED; 'X then definite' assumed; DSP and XSound2 minor overstatements; Involution
trace/loop CONFIRMED.

### progress 09:58
Formal 84bc9e4 clean lake build EXIT 0 -- first fully clean build (GLSPass fixed). P10a: all five answers to audit rows
CONFIRMED (exact link_arb thresholds incl. my 200/1103 point; gcd arb bracket; E8Mux agrees with my ev8 signs; gcdnet
generator byte-identical). Axiom audit of 84bc9e4 running; P10c running.

### progress 09:59
P10c in: ResetCapstone/ResetWitness2 (D=2,W=1), ZeroDelayNet, ContractBridge, IpowCellsT, ArbNoWithdraw, C-9d rings,
Necessity6 all CONFIRMED with scope notes; nothing refuted. Pass 10 subagents done; axiom audit of 84bc9e4 running.

### progress 09:59
Formal advanced again (424e8ee): self-reported refutations -- 9df5915 H_NO_DEADLOCK' false (kernel run), fccd12c HARB7
false on real arbiter runs so Events8/9 CLEAN covers no real run. Annotated the two affected REPORT rows as pending
re-check. Research efc6538: BQ#3 2x scatter fails seed 9 (self-reported). Pass 11 after the axiom audit.

### progress 10:45
84bc9e4 axiom audit: 503/503 modules, 78333 constants, 0 bad -- fully clean. Pass 11: clean build of formal 54b9e6e in
~/wt-f11 started.

### progress 10:54
r18 in: formal's arb_double_ack reproduced on my own bd_arbiter fid bench (both race directions; up to 37% of resolver
commits double-ack at server 600 ps; clean only >= ~1.0-1.2 ns); research's arbiter tests don't exercise it. Read
bd_arb.v:215-232 (metastable tier documented as NOT EXCLUDED). P11a and r17 running; build of 54b9e6e running.

### progress 12:10
P11a in: gcd_hw_live_final NOT vacuous (joint witness), but H_NO_DEADLOCK' hid start-release; final2 conditional on open
H_NO_DEADLOCK''. Events8/9 CLEAN OVERSTATED (rests on HARB7, unsound abstraction); gcd_hw_circuit_safe_phys moves
H_BUNDLE rather than discharging it; gcd_rig_all, KCap confirmed. Build of 54b9e6e had 2 OOM kills (concurrent lean);
rebuilding.

## Session Thu Oct 29 14:32:35 UTC 2026
Session session_01HC49Fw3HukeyddasJhP17A. Lock was stale (2026-10-29T12:10Z, ~2.4 h). Fresh container again: no Lean,
no worktrees. Heads: formal=1fd99ef0 (+48 since 54b9e6e; last non-WIP 6f76d839), research=034636b2 (+5 since efc6538).
Carried: build/axiom audit of 54b9e6e never finished (OOM); r17 never reported.

### progress 14:37
Lean 4.35.0 reinstalled (sha256 bf8d54e4, same). Worktrees ~/wt-f12 (formal 1fd99ef0), ~/wt-r12 (research 034636b2).
Clean lake build of 1fd99ef0 and research toolchain restore (JOBS=2) running. New own keyword scanner
audit/tools/kwgrep.py (comment/string-aware): 722 files under Formal/, 1 hit = Netlist constructor named `opaque`
(identifier, not the keyword); catches a planted `sorry`. Subagents P12a (shard C phys2-5, O4b, ChainSettle, 8z4),
P12b (shard B FiniteNet, SelfAuditB9, ArbCounterRuns, ArbAMergeRun, MuxN, Bj11), P12c (shard A InvolutionExp,
Events9Sel/Prefix/Arb, CornerCell/BandCheck, XInert) launched.

### progress 15:32
Toolchain restore EXIT 0 (cache branch; nextpnr sha 9c732bc6303458df). Lean build still in Mathlib (~2780 jobs).
r19 (BQ#3 seed-9 2x scatter) launched; P12a/b/c reading statements, writing findings as they go.

### progress 16:12
r19 in: BQ#3 seed-9 2x-scatter failure CONFIRMED from my own rebuild (sdf 74511ca2 matches; exactly vectors
2,3,9,11,13,15; threshold between 1.3125x and 1.375x; log-normal still fails; placement/factors confirmed, comparator
X30 not X30-31). OVERSTATED: BOARD-QUEUE #3 "8/8 seeds pass at 1x, 7/8 at 2x" -- the cited TSV has scatter rows for
only 4 seeds (I counted the rows myself); no logs. LOGN identity CONFIRMED but quoted md5 ebfb714c not reproduced.

### progress 16:21
Clean lake build of formal 1fd99ef0: EXIT 0 (3570 jobs). Axiom audit of 1fd99ef0 started (2 jobs). P12b in (I re-ran
its Audit.lean, rc 0, and read FiniteNet.lean:611 myself): Bfin2 chain derivation OVERSTATED (per-link existential
chain, witness is a relabelling); SelfAuditB9 CONFIRMED but withdrawal incomplete (same hole in Bnet chains and
infinite-run forms; status table/docstrings not updated); ArbCounterRuns, ArbAMergeRun, Bj11 CONFIRMED.

### progress 16:21
P12a in. Main finding (I read CapstoneRefine.lean:191 and compiled F1_TxWin.lean myself, rc 0, standard axioms):
TxWin.count quantifies over ALL k, so a channel with a TxWin is offered infinitely often; on any terminating gcd run
the dag/cert certificates are impossible (only exempt = assumed Held) and phys5_cls/_gen hypotheses are false
(out0 infinitely often from one start). phys4/5 "root certificates with tcheck rows" and "data fields from tcheck
rows" OVERSTATED. H_FN 176/221 OVERSTATED (96 really checked); 10o "9 lines" miscount (11); O4b fix only frozen-run
witnesses. phys2/phys4 Lean, ChainSettle iff, 8z4 CONFIRMED.

### progress 16:22
P12c in: InvolutionExp, Prefix, BandCheck/CornerCell CONFIRMED (own sympy + independent loop sim; own inverted-arc
count 20/37928). Events9Sel/Arb OVERSTATED: corrected arbiter core leaves q free, design_verdict9arb gets HARB7 from
HARB7' by projection; FEASIBILITY:438-443 still says CLEAN without the refutation (I read it). XInert "Verilog
default" mild. Pass 12 subagents all done. Axiom audit of 1fd99ef0 running (30 modules so far).

### progress 16:23
Research advanced to 103fbbe9 (answers to r16/r18: new resolver 055edd7, arbiter round-trip requirement, chain_dist,
BQ#3 reroute). Pass 13: r20 (new resolver vs my r16 bench + adversarial), r21 (double-ack under new resolver with my
r18 bench, requirement derivation corner, BQ#3 default-seed round-trip margins) launched. Worktree ~/wt-r13.

### progress 16:41
r20 in (I read nonmono.log myself): research's resolver rewrite fixes r16's follow_lost (my own bench: 0/40 -> 40/40).
Their "30/10" is 33/7 at 103fbbe9; x changes during resolution can still be lost; NEW non-monotone behaviour (second
drive cancels a pending commit: 3/40 and 5/40 latch with one pulse but not with two; old 0); wrong FB mask silent.
Axiom audit of 1fd99ef0 continuing; r21 running.

### progress 16:47
r21 in (I read arb_roundtrip.py's single-column design myself): their arbiter numbers reproduce on their bench and on
my rebuilt BQ#3 seed d (sdf 61e14755; 0/18, worst 691, own script exact). OVERSTATED: the 1200->1095 shift is bench
wiring, not the resolver (my r18 bench unchanged under the new core); "static lower bounds" uses one SDF column for
both sides of a race (mixed corners: -769 ps, 2/18); hold-window ">= 399 ps" is 19 ps on BQ#3 seed d.

### progress 17:05
Axiom audit of 1fd99ef0: 487/722 modules, 0 bad, 0 no-result so far. Formal head unchanged (1fd99ef0); research
b726f74b (progress only: new resolver reproduces BQ#2 seed 6 laps).

### progress 19:47
r22 in: BQ#2 seeds 6/7 full stack SLOW_MAX under the new resolver CONFIRMED from own builds and own gcd judge
(33/27/39, 31/25/36; old resolver byte-identical) -- but the resolver never fires on these runs, so the identity
tests nothing about it; negative control works and shows lap counts alone miss wrong results.
Axiom audit of 1fd99ef0 was interrupted (process gone; container apparently restarted ~17:33): 487/722 modules,
75477 constants, 0 bad, 0 no-result (audit/logs/axiom_par_1fd99ef0_partial.txt). The remaining 235 modules are
UNVERIFIED for this commit (all earlier commits were fully clean).
NOTE: list_triggers shows every scheduled task on the account (this audit routine, formal A/B/C, research, and my
own check-in) was disabled at 17:33 UTC. I take that as the owner pausing the program: I am not re-arming check-ins
or starting new long jobs. Lock released below. Session ends here with the branch pushed.

## Session Fri Oct 30 19:18:20 UTC 2026
Session session_01HC49FxkHmCaCFxFQ52sz3w. Lock was released by the previous session (2026-10-29T19:47Z). The routine
fired again, so I read last session's "program paused" note as superseded. Fresh container again. Heads:
formal=5a1ee8d2 (only owner PROGRAM.md/settings changes since 1fd99ef0; Lean sources identical), research=4b922e9b
(+49 since b726f74b).

### progress 19:23
Lean 4.35.0 reinstalled (sha256 bf8d54e4, same). Clean lake build of formal 5a1ee8d2 (= 1fd99ef0 Lean) in ~/wt-f13
running, to finish the axiom audit that was cut off last session (235/722 modules unchecked). Research worktree
~/wt-r14 = 4b922e9b. Toolchain: research's cache key no longer matches any cache branch. setup-toolchain.sh now
has an `XRAY_DB_REV=` line that the key's `^[A-Z_]+_REV=` grep picks up, even though the comment says it is "not
part of the toolchain fingerprint" (harmless, it only forces a rebuild). I unpacked toolchain-cache/d7ce266c (the
one I used last session) and am re-running setup with NO_CACHE=1, so cells/verify/toolchain.sh decides whether
it is valid.
Recomputed from the raw TSVs myself: BQ#3 new-resolver table: SLOW_MAX 8/8, vec 6 mean 32.75 (31-34); FAST_MIN
8/8, mean 89.625 (83-94). Every laps triple equals the old-resolver table (last row per seed+column). CONFIRMED.
BQ#2 seeds 6-9: 8/8 PASS, vec 6 31-33 / 86-93 (TSV). For BQ#2 seeds d,3,4,5 there is no committed TSV or log,
only journal prose ("28-32, 77-86"), so their half of "8 seeds x 2 corners" is UNVERIFIED from data.

### progress 19:35
Toolchain: fingerprint OK (nextpnr 9c732bc6303458df) on the d7ce266c cache with NO_CACHE setup. r23 (BQ#2 seed-6
2x-scatter failure, research 70c7237e/f5182bcc): my own route of BQ#2 with NEXTPNR_SEED=6 reproduces sdf c4ec8664
and xray sdf 1f7f03ea (prjxray-db 0a0added). Region factors recomputed with my own code (audit/r23/regionf6.py):
draw 1, 2x: (1,5) 0.4919 (1/f = 2.033), (0,5) 1.5573, (0,6) 1.5409 -> "0.49 / 1.56 / 1.54, x2.03" CONFIRMED.
Note that the datapath's stated span Y56-76 also covers region (0,7), factor 1.028, which the claim leaves out.
gen.py 9c39512e read: in arc mode interconnect already went through perturb() (and so through SCALE_INST), so the
fix changes only wire mode, and only under SCALE_INST or SCATTER_ONLY+REGION. "No result depends on it" is
plausible. The exact GLS_SCALE_INST prefix for the intervention is not recorded anywhere (journal prose only).
S13 MC file: I re-tallied it from the rows: 1x guarded<0 34/38, raw 15/38; 2x 37/37, 33/37, matching its SUMMARY
(arithmetic only; the rule-A runs themselves were not reproduced).
Running: full stack 2x draw 1 on vectors 7,8,12 + control 6. Lean build of 5a1ee8d2 in Mathlib.

### progress 19:50
r23: BQ#2 seed 6, full stack (bits-decoded netlist, xray SDF band, fid), region 0.32 + wire 0.252, draw 1, resolver
055edd7 (research 4b922e9b worktree): vectors 7, 8, 12 each give laps=1 errs=1, then nothing to 150 us. Control
vec 6 passes (48 laps, errs 0). The failure is CONFIRMED exactly (audit/r23/s2x.log; netlist_baked 9657121d).
Placement from my own extraction (audit/r23/place6.py): uori3 chain = 20 LUTs at X12-13 Y53-55, all in region
(1,5); datapath = 55 cells at X0-5 Y56-76, in regions (0,5) 27, (0,6) 22, (0,7) 6. CONFIRMED (6 cells sit in
the 1.03 region). Running: the intervention (uori3.udly x2.033), a placebo (uori4.udly x2.033), then 1x.

### progress 20:23
(Earlier headings in this session corrected to the real commit times: 19:23/19:35/19:50.)
r23 1x (0.16/0.126, draw 1) on my seed-6 route: vectors 7/8/12/6 PASS 184/156/42/51 laps, errs 0. That matches
their "seed 6 1x PASS 51/42/61" for v6/v12. Intervention attempt 1 used a hierarchical prefix and matched 0 arcs
(fid names are site/BEL). gen.py exits loudly on that, which is a good guard. I rebuilt the list from NEXTPNR_BEL
(20 BELs -> 159 arcs scaled). Intervention, then the placebo (uori4 chain), are running. Lean 5a1ee8d2 build
still in Mathlib.

### progress 20:45
r23 intervention CONFIRMED exactly: uori3 chain x2.033 (159 arcs) -> vectors 12/7/8 PASS 39/175/146, errs 0,
identical to the research numbers. My placebo (uori4's chain, same factor) still fails vec 7, so the effect is
specific to uori3. REPORT.md rows added (pass 13). Lean build of 5a1ee8d2 still in Mathlib (~2700 jobs).

### progress 20:56
Placebo complete: uori4 chain x2.033 -> vectors 7, 8, 12 all still fail (laps=1, errs=1). r23 C fully CONFIRMED.
chain_regions unconstrained row (12.9 / 49.1 / 16 of 50) reproduced with my own Manhattan-centroid code. uori3 is
not among the most distant chains (20.2), so distance is a weak proxy for the region-straddle exposure (finding
r23 G). Started: BQ#2 seed 8 route + full 16-vector 2x draw 1 (claimed PASS 46/36/53).

### progress 21:22
Clean lake build of formal 5a1ee8d2 (Lean sources = 1fd99ef0): EXIT 0, 3570 jobs, 0 errors
(audit/logs/formal_build_5a1ee8d2.log). Keyword scan (kwgrep.py) of the 722 Formal files: 1 hit, the same Netlist
constructor named `opaque` as before. Planted-sorry self-test: my collectAxioms check reports "BAD planted uses
sorryAx". Full per-module axiom audit (722 modules, 2 jobs) started; results go to ~/axres_5a1ee8d2.
BQ#2 seed 8 route: sdf b7733e23 and xray b93e281a REPRODUCED. 2x draw 1, 16 vectors running (0-3 pass so far).

### progress 21:33
Axiom audit 5a1ee8d2: 169/722 modules, bad 0, no-result 0 (snapshot audit/logs/axres_5a1ee8d2.txt). BQ#2 seed 8 2x
draw 1: vectors 0-6 pass, vec 6 = 46 laps as claimed. Queued next: BQ#2 seed 4 route + SLOW_MAX full stack (one
of the d,3,4,5 rows with no committed data).

### progress 22:04
Axiom audit of formal 5a1ee8d2 (Lean identical to 1fd99ef0) COMPLETE: 722/722 modules, 95239 constants, bad 0,
no-result 0. This closes last session's gap. REPORT row added. BQ#2 seed 8 2x: vectors 0-12 pass (v6 46, v12 36,
both as claimed); 13-15 running.

### progress 22:15
BQ#2 seed 8 2x draw 1, full stack, 16/16 PASS errs 0, v6/v12/v13 46/36/53: CONFIRMED exactly. chain_regions
"unconstrained worst +914" reproduced by running their tighten.py on my reproduced seed-6 SDF (50 cells, umux5
+914). This is reproduction of a quoted number, not independent evidence that rule A is right. Running: BQ#2 seed 4
route + SLOW_MAX full stack, then seed 7 2x.

### progress 22:18
Research moved on (a6ae390e): BQ#2 1x draw 1 PASS seeds 6-9 (seed 6 already reproduced, 51 laps). The chain-region
placement lead is parked with negative results (2x still fails on the constrained route, draws 1 and 2). These are
self-reported negatives, low priority. BQ#2 seed 4 route: sdf b1b4b951, xray f5fa0f9a. No md5 for this route is
recorded anywhere on research (git grep), so its reproducibility cannot be checked. SLOW_MAX full stack running
(claimed only as "28-32" for d/3/4).

### progress 22:29
Coverage check: 25 theorems named in FEASIBILITY.md are not individually covered in my report (list: grep of
backticked names vs REPORT/findings, filtered to Lean theorem/lemma names). Subagent P13 launched to audit their
statements and non-vacuity (gcd_hw_joint_witness3/consistent, gcd_hw_walk, endpoints_sound_real, ruleE_sound_diff,
diff_not_imp_scat, ring_kappa_iff, LutAudit arb_*, lap_cut_fails, bdc_closed_ring_empty, fast_hold_mismatch,
stF_runt, arb_eternal). It runs one Lean process at a time. BQ#2 seed 4 SLOW_MAX: vectors 0-2 pass so far.

### progress 22:50
P13 in. I re-ran its 6 Lean files myself: rc 0, no errors, no sorry. I read diff_not_imp_scat (CornerDiff.lean:230)
myself: the witness is degenerate (s=1, Pa=Pb), so OVERSTATED, though the claim is true (the auditor proved a
non-degenerate version). bdc_closed_ring_empty is mildly OVERSTATED ("every ring" relies on emit.py's output
shape, which is unchecked). The other 12 are CONFIRMED with scope notes. REPORT updated.

### progress 23:02
BQ#2 seed 4 SLOW_MAX full stack (own route, sdf b1b4b951): 16/16 PASS errs 0, v6/v12/v13 29/23/34. That fits the
journal's "28-32" range for d/3/4. No md5 or per-seed laps were recorded to compare against. REPORT row updated.
Next: BQ#2 seed 7 route + 2x draw 1 (claimed PASS 54/42/63), already queued.

### progress 23:05
BQ#2 seed 7 route: sdf ae90c9ef and xray 042034d2 REPRODUCED (match the TSV). 2x draw 1 full stack running.
Summary notification sent to the owner: no refutations this session; BQ#2 2x failure and its cause independently
confirmed; formal axiom audit clean; P13: 2 mild overstatements.

### progress 00:29
BQ#2 seed 7 2x draw 1 full stack: 16/16 PASS errs 0, 54/42/63, CONFIRMED exactly (route md5s reproduced). So
BQ#2 at 2x draw 1 stands at seeds 7 and 8 PASS and seed 6 FAIL, all three reproduced by me. Seed 9 2x was never
completed by research (OOM).

### progress 00:29
Research 53ad0e38/a3111697: on BQ#2 seed 6 at 2x, the unconstrained route fails draws 1 and 2 (draw 2 errs 15)
and passes draw 3. The chain-region route goes 1/3 and is 6-16% slower. Their reading is "no robustness gain".
Started: re-route seed 6 (md5 check), then 2x draw 2 on all 16 vectors at TEND 30 us (they say the failures
appear in the first laps), to check "errs 15".

### progress 00:48
Draw-2 check: my re-route again gives sdf c4ec8664 and xray 1f7f03ea. 2x draw 2 at TEND 30 us gives errs 15 =
claimed, CONFIRMED. But all 16 vectors stop within 1-4 laps, and vec 0 stalls with errs 0. That exposed a judge
defect (r23 I): seeds_fid.py:101-107 grades PASS when every vector has >= 1 lap and ends at the timeout with
summed errs 0, so a stall with no wrong compare passes. The runs I reproduced are unaffected: minimum laps per
vector are s1x 42, fix_uori3 39, s8_2x 36, s4_max 23, s7_2x 42. PASS rows I did not re-run rest on this judge
alone. Added as an OVERSTATED row at the top of REPORT.

### progress 00:50
Owner notified about the judge defect. BQ#2 seed 9 route: sdf 4a9b218e and xray 0117760c REPRODUCED (= TSV).
SLOW_MAX full stack running; I check all 16 vectors for stalls, not just errs.

### progress 01:42
BQ#2 seed 9 SLOW_MAX full stack: 16/16 errs 0, 31/25/36 = TSV, every vector's last lap > 147 us (no stall).
CONFIRMED. BQ#2 rows I reproduced myself are now: seeds d (r15), 4, 6, 7, 9 at SLOW_MAX (6/7 in r22); seeds 7, 8 2x PASS;
seed 6 2x draws 1 and 2 FAIL; seed 6 1x PASS.

### progress 01:42
Research d57bd982: BQ#2 seed 9 2x draw 1 "PASS 16/16 (49/39/58)"; BOARD-QUEUE now says 2x 3/4. Running it on my
seed-9 route with a per-vector stall check.

### progress 03:03
BQ#2 seed 9 2x draw 1: 16/16 errs 0, 49/39/58, no stalls. CONFIRMED. All four BQ#2 2x draw-1 rows (6 FAIL; 7, 8, 9
PASS) are now reproduced from my own routes, so BOARD-QUEUE #2's "2x 3/4" is CONFIRMED.

### progress 03:04
r23 K: research's 2x region-map spread table reproduced exactly with my code (over all 50 grid regions). Over
BQ#2 seed 6's 44 occupied regions, draw 3 has no region < 0.4 (its 0.12 region is empty). Failing draws 1-2
have one, passing 3-4 don't. "Draw 3 splits by route" contradicts their own table (PASS on both): minor
OVERSTATED. At 1x the occupied spread is already 1.7-2.2x.

### progress 03:23
The container restarted around 03:20 (disk kept; Lean, toolchain and worktrees intact). BQ#2 seed 7 2x draw 2
(claimed "FAIL errs 3"): seed-7 route md5s reproduced again. Vectors 0-9 finished before the restart: vec 7 and
8 fail (laps 1, errs 1); the rest pass at TEND 30 us. Vectors 10-15 relaunched.

### progress 03:37
BQ#2 seed 7 2x draw 2: errs 3 on vectors 7, 8, 12 (the same signature as seed 6 / uori3), others progress. CONFIRMED.

### progress 03:38
No new research claims (BQ#1 8-seed full stack in progress on their side); formal is unchanged since 5a1ee8d2.
Started BQ#2 seed 3 route + SLOW_MAX full stack to close part of the UNVERIFIED d,3,4,5 row.

### progress 04:28
BQ#2 seed 3 SLOW_MAX (own route sdf e0d4202b, xray 97de94b9; no md5 recorded on research): 16/16 errs 0, no stalls,
v6/v12/v13 28/23/32, inside the journal's "28-32". REPORT row updated.

### progress 05:17
BQ#2 seed 5 SLOW_MAX (own route sdf 030c36bd, xray fc056c5b; no recorded md5): 16/16 errs 0, no stalls, 32/25/37.
7 of 8 BQ#2 SLOW_MAX full-stack rows are now reproduced by me (d r15; 3, 4, 5, 9 here; 6, 7 r22; 8 via 2x and TSV
-- 8 SLOW_MAX itself not re-run). Remaining UNVERIFIED for BQ#2: FAST_MIN on d,3,4,5 (2 h each) and seed 8 SLOW_MAX.

### progress 06:11
BQ#2 seed 8 SLOW_MAX: sdf b7733e23 / xray b93e281a (= TSV), 16/16 errs 0, 31/25/37 = TSV, no stalls. All 8 BQ#2
SLOW_MAX full-stack rows are now reproduced from my own routes. Still UNVERIFIED: FAST_MIN on d,3,4,5.

### progress 06:33
Research a73267f8: BQ#1 full stack first 5 runs PASS (d SLOW_MAX 16/12/18 on sdf 6f8b99e6, d FAST_MIN 45/35/51,
3 SLOW_MAX/FAST_MIN, 4 SLOW_MAX). BQ#1's full stack has never been reproduced by me, so after the BQ#2 seed 5
FAST_MIN run I route BQ#1 at the default seed (check sdf 6f8b99e6) and run SLOW_MAX on all 16 vectors with the
stall check. The seed-5 re-route reproduced 030c36bd/fc056c5b (the build is deterministic).

### progress 08:04
BQ#2 seed 5 FAST_MIN (route md5s again 030c36bd/fc056c5b): 16/16 errs 0, no stalls, 88/71/102. That equals the
journal's "5 FAST_MIN 88/71/102" exactly. CONFIRMED. BQ#1 default-seed route + SLOW_MAX starting.

### progress 08:52
BQ#1 (top of BOARD-QUEUE) full stack, default seed: my route reproduces sdf 6f8b99e6; xray 357f17cb. SLOW_MAX 16/16
errs 0, no stalls, 16/12/18: CONFIRMED exactly. This is the first time I have reproduced the BQ#1 full stack.

### progress 08:53
Formal advanced to 0780fd30 (40+ commits on 2026-10-31: B Bwit/Bwit2 joint witnesses of the driver-bound
network theorem; C TxWin indexed by occurring transactions (answers my P12a row 18), H_COMPUTE_FN for 14 compute
units, vk2; A Events9FullArb/E9* claims, SeqXray SLICEM windows (answers P10b), CornerDiff strong witness (answers
P13), "design_verdict9_full_arb covers no gcd_hw row"). Clean worktree ~/wt-f14; Mathlib packages moved from wt-f13
(same lake-manifest); lake build of 0780fd30 running.

### progress 08:54
Keyword scan of 0780fd30 (795 Formal files): 1 hit, the same Netlist `opaque` constructor. The lakefile globs build
every module under Formal/ (Wip/ excluded), so my lake build covers every claimed module. Subagents P14bc (shards
B+C: TxWin repair, H_COMPUTE_FN 14 units with own netlist spot-check, Bwit/Bwit2 joint witnesses) and P14a (shard A:
Events9FullArb / arbnet_edge verdicts and coverage, grant_fall_after_req_fall, CornerDiff strong witness, SeqXray
SLICEM vs prjxray-db) launched; they compile only after my build finishes, one Lean process each.

### progress 09:54
Clean lake build of formal 0780fd30: EXIT 0, 3636 jobs, 0 errors (audit/logs/formal_build_0780fd30.log). Per-module
axiom audit of all 795 modules started (2 jobs; live log in scratch, results to ~/axres_0780fd30, snapshots via
axsnap.sh).

### progress 10:06
P14a in. I re-ran its 4 Lean files myself (rc 0, no sorry) and checked slicem.sdf (md5 5cdfd60b, hold 0.262).
CONFIRMED: design_verdict9_full_arb / arbnet_edge (conditional, assumptions listed), "covers no gcd_hw row",
10 ipow/xorshift rows CLEAN (counts), grant_fall_after_req_fall, the CornerDiff strong witness (mine, credited),
SeqXray SLICEM. UNVERIFIED: the "md5s reproduce" claims for the 10-31 rebuilds (no record committed). OVERSTATED
(minor): ArbEdge window wording in FEASIBILITY/HOWTO and the stale "beyond ANY bound" text. Axiom audit of
0780fd30 running (snapshot audit/logs/axres_0780fd30.txt). P14bc still running.

### progress 10:28
P14bc in. I re-ran its 3 Lean files (rc 0) and read out0_dag_witness myself. OVERSTATED: the "real gcd_hw run"
DAG certificate uses a hand-made 5-node obligation netlist whose bus value is 6 by construction (a relabelling);
the TxWin repair itself is CONFIRMED. Bwit joint witness CONFIRMED and not degenerate, but FEASIBILITY's "every tied
cell's pins driven by the netlist-named cell" drops the 63/175 and contract-cell qualifiers (OVERSTATED).
H_COMPUTE_FN for 14 units CONFIRMED with my own netlist transcription check. The subagent's "fixture hash
mismatch" is withdrawn: trim.py makes synth.json a trimmed netlist by design.

### progress 10:47
Axiom audit of formal 0780fd30 COMPLETE: 795/795 modules, 103483 constants, bad 0, no-result 0. REPORT updated (pass 14).

### progress 10:48
Formal advanced to f40e003a (about 50 more commits). The headline change: shard A design_verdict9arbnet_ord/_ordS
says "10 gcd_hw rows meet every checked premise with B1 as the behaviour hypothesis ArbOrd", plus "glsq" monitors
run on research's gcd_hw GLS. Shard C: H_COMPUTE_FN for all 20 gcd_hw units (ushli0 for k<32) + GcdJoin +
xorshift's 5. Shard B: Bwit2 (mux-extended, 124/175) and 136/175 via 1-input joins. ~/wt-f14 checked out at
f40e003a, Mathlib unchanged; lake build running (incremental: lake re-checks every module whose inputs changed, by
hash). Keyword scan of the 831 files: see below.

### progress 10:49
kwgrep on f40e003a (831 files): 1 identifier hit, as before. Pass-15 subagents launched: P15a (shard A: arbnet_ord/
ordS gcd_hw coverage conditional on ArbOrd/QQuiet, and whether the prose says so; glsq monitors on research GLS
vs the Lean definitions; the scatter-0.10 ArbOrd failure) and P15bc (C: H_COMPUTE_FN 20/20 + GcdJoin link into the
capstone, xorshift units, Wip negative controls; B: Bwit2 and the 136/175 census).

### progress 11:15
First lake build of f40e003a: EXIT 1. The only failure is Formal.Cells.BWitNChk, "Lean exited with code 137"
(SIGKILL, OOM: two subagent Lean processes plus the build). The other 3667 jobs built. Stopped my queued BQ#1
FAST_MIN GLS to free memory, and re-running lake build (logs/formal_build_f40e003a_r2.log). Not a proof failure
unless it recurs with memory free.

### progress 11:16
P15a in. Main finding (definitions read by me): ArbOrd, the hypothesis that now replaces the failing B1 rows for
gcd_hw, is an order on Classical.choose warps for all t > T0. During idle stretches any in-band warp satisfies the
gates, so at B1-failing readers ArbOrd cannot be proved for a real run. The "10 gcd_hw rows covered" result is
therefore OVERSTATED. The subagent's demonstration is a one-gate model with the merge6 numbers; my re-run of its Lean
file waits for the rebuild. Also OVERSTATED: the glsq GLS monitors check less than the Lean definitions say, and
the FEASIBILITY status paragraph lacks caveats. Statements and numbers otherwise CONFIRMED.

### progress 11:22
f40e003a rebuild (memory free): EXIT 0, 3672 jobs. BWitNChk builds, so the first failure was OOM only. I re-ran
A_ArbOrd.lean myself: rc 0, no sorry; not_all_witnesses / merge6_instance / b1_without_ord_false use [propext,
Quot.sound]. Axiom audit of f40e003a (831 modules, 2 jobs) started.

### progress 11:29
P15bc in. I re-ran BC_GcdJoin/NegNew/Bwit2/BwitNetAx (rc 0, no sorry) and read gcd_kernel.v:933-939 myself. CONFIRMED:
H_COMPUTE_FN for 20/20 gcd_hw units (own transcription check against fixture and my independent build) and xorshift's
5; Bwit2 witness (non-degenerate); census classes; negative controls (data-level). OVERSTATED: "1-input join is a wire
both ways" is false for ushrsi0/1's request (C-element + gated delay), so 134/175 not 136/175; GcdJoin does not link
H_COMPUTE_FN into the capstone (shard A's text says so correctly; commit message reads otherwise).

### progress 12:15
Axiom audit of formal f40e003a COMPLETE: 831/831 modules, bad 0, no-result 0. REPORT row added (pass 15).
BQ#1 d FAST_MIN GLS running.

### progress 12:15
Research 9ea05a7e: BQ#1 full stack 8 seeds x 2 corners PASS (TSV committed). My recompute from the TSV: SLOW_MAX
8/8, mean 15.875 (15-16), FAST_MIN 8/8, mean 45.875 (44-48), matching "15.9 / 45.9". Their d row sdf 6f8b99e6 / xray
357f17cb equals my rebuild. d SLOW_MAX already reproduced exactly; d FAST_MIN running; seed 9 SLOW_MAX (sdf 81d27cf3)
queued. Formal moved to 58251494 (B: Bwit3 164/175, fork trees 170/175; C: Out0Wit docstrings now say relabelling,
accepting my P14 row; A: b1_and). That is pass 16, after the BQ#1 runs.

### progress 12:16
Pass 16: ~/wt-f14 checked out at formal 58251494. Building the three NChk kernel-check modules one at a time, then
the rest. Their own howto (51660257) records that building two of them in parallel OOMs on 15 GB, the same as my
first f40e003a build. The BQ#1 d FAST_MIN GLS is running alongside.

### progress 13:26
BQ#1 d FAST_MIN: 16/16 errs 0, 45/35/51 (= TSV), no stalls. CONFIRMED. BQ#1 seed d now reproduced at both corners.
Formal 58251494 build: BWit2NChk was OOM-killed (code 137) twice, even when built alone, with my GLS (~4 GB)
running. BWit3NChk failed because it rebuilds BWit2NChk. I stopped the queued BQ#1 seed-9 run to free memory; the
full build continues, and BWit2NChk will be retried alone with nothing else running.

### progress 13:34
Formal 58251494 full build: EXIT 1. The only failing module is BWit2NChk (code 137, OOM during the parallel full
build). Everything else, including BWitNChk, built. Retrying BWit2NChk alone with nothing else running, under
/usr/bin/time -v, to get its peak RSS. If it cannot finish in 15 GB, BWit2NChk and its dependents (BWit3NChk,
Bwit2/Bwit3 Net) are UNVERIFIED as builds here.

### progress 13:56
BWit2NChk built alone: EXIT 0, peak RSS 10.3 GB (logs/bwit2nchk.log), so the earlier failures were OOM only.
BWit3NChk alone: EXIT 0. Full lake build of 58251494: EXIT 0, 3896 jobs (logs/formal_build_58251494_r2.log).
Axiom audit of 58251494 started. Note for the owner: two of the formal kernel-check modules need about 10 GB each,
so a 15 GB sandbox cannot build them in parallel. Their howto says so.

### progress 13:57
Pass-16 subagent P16 launched (B: Bwit3 164/175 and H_EXC_CLEAN, and whether the witness exercises a contested
arbitration; fork trees 170/175; A: b1_and on a proposed two-copy AND request pin; C: 11g bitstream import
provenance). BQ#1 seed 9 route + SLOW_MAX restarted.

### progress 14:15
P16 in. I checked its two overstatements myself: no BWit4Net exists although notes/B-hypotheses.md:544-555 names
its witness theorem; FiniteNetComb.lean:11 says "(no runt, no hazard)" but B_excclean.lean (rc 0, re-run by me)
shows a runt passes H_EXC_CLEAN. Arbiter mutual exclusion is still assumed via H_OTHER. CONFIRMED: 164/170 censuses,
Bwit3 (own INIT decoding), b1_and (576 margins; a proof-side virtual node, not a circuit change), 11g import.

### progress 14:25
BQ#1 seed 9 route: sdf 81d27cf3 and xray 7a495c31 REPRODUCED (= TSV), so BQ#1's non-default-seed routes reproduce too.
SLOW_MAX sim 7/16. Axiom audit 58251494: 403/865, bad 0.

### progress 14:51
BQ#1 seed 9 SLOW_MAX: 16/16 errs 0, 16/13/19 = TSV, no stalls. CONFIRMED. BQ#1 rows reproduced: d max, d min, 9 max.

### progress 15:02
Axiom audit of formal 58251494 COMPLETE: 1055/1055 modules, 118806 constants, bad 0, no-result 0. (An earlier note
here assumed 865 modules; the tree has 1055.) Formal has moved again: A withdrew "10 gcd_hw rows" (5e35b742) and
introduced SatPinW explicit warps (19195024), structurally answering P15a; corrected glsq says ArbOrd fails in 3/5
scatter draws; B added Bwit4 (170/175, answering P16's missing-BWit4Net row) and the N level 173/175 (no witness);
NChk peak cut to 4.9 GB. Pass 17 next, at the new head.

### progress 15:03
Pass 17: ~/wt-f14 at formal 464c5ea7 (1058 files); NChk-first build running. Subagent P17 launched: A's SatPinW fix
of P15a and whether any gcd_hw row now has ArbOrd discharged; corrected glsq monitors vs the Lean definitions; B's
Bwit4 (170/175), the N level (173/175), and whether NChk chunking changes what is checked; dangling citations after
the Prelim deletion. Research: BQ#1 1x scatter 3/3 PASS (4a48b6b4), not yet looked at.

### progress 16:10
BQ#1 d 1x scatter draw 1: 16/16 errs 0, 23/18/26 (= claim), no stalls. CONFIRMED. Formal build status: EXITMOD BWit2NChk 0 EXITMOD BWit3NChk 0 EXITMOD BWit4NChk 0 EXITMOD BWitNChk 0 

### progress 16:19
The container restarted again (~16:15). The formal 464c5ea7 build had all 4 NChk modules done (peak RSS 0.8-7.7 GB)
and stopped at 3379/3899; restarted (logs: formal_build_464c5ea7_r2). The P17 subagent was resumed from its
transcript; its partial P17.md (summary: SatPinW fix CONFIRMED structurally but ArbOrd still assumed on every gcd_hw
row; corrected glsq monitors match the Lean windows; Bwit4 and the 173/175 census CONFIRMED; no theorem lost in the
Prelim deletion) is committed. BQ#1 d 1x was already recorded.

### progress 17:16
Formal 464c5ea7 build: NChk modules (first log) + resumed full build EXIT 0, 3899 jobs. kwgrep 1 identifier hit. Axiom
audit of 1058 modules started. P17 subagent still running.

### progress 17:17
Research 30a80999: BOARD-QUEUE #1 "1x scatter 8/8 PASS (23-29)". No TSV rows; the journal gives laps for d, 6, 3 only.
OVERSTATED (documentation), same pattern as r19. The d row was reproduced by me. The session summary repeats the BQ#3
"1x 8/8" (r19) and the arbiter "worst 691 ps" (r21) claims. Formal 0965e2ad: A cites audit P17 ("ArbOrd fails 1 of
5 draws, not 3"), so formal already reads P17's partial findings.

### progress 17:18
P17 final. I re-ran A_SatPinW/B_axioms17/B_arbdump4 (rc 0) and checked R0's INIT support myself (0xACACACAC uses I0-I2
only). REFUTED: "ArbOrd fails in 3/5 scatter draws". Two of the three failing pairs are the design reset net; the
truth is 1 of 5. Formal already accepted this from P17's partial findings (44d30983). CONFIRMED: SatPinW structural
fix (ArbOrd still assumed on every gcd_hw row), corrected QQuiet/quiet-start/ArbOrd monitors (counts), Bwit4 170/175,
N level 173/175, NChk chunking, Prelim deletion lost no theorem.

### progress 18:00
The owner pushed an audit PROGRAM change (f33d8da3, 13:30 EDT): top priority is the formal shards' bitstream theorem
(formal/target/, Spec.lean, five allowed hypotheses). My push was rejected until I rebased onto it. At formal head
2f2e632d, formal/target/ and Formal/Target/Spec.lean do NOT exist yet (formal PROGRAM's "THE goal", 4ef44a05/95d0784d,
is from today). Prepared for it: audit/target_ref.md records my own BQ#1 default-seed build md5s (sdf 6f8b99e6, xray
357f17cb, fasm 1a3909f6), and my rebuilt bitstream payload is byte-identical to research/board/gcd_hw_03e82630.bit.

### progress 18:21
Axiom audit of formal 464c5ea7 COMPLETE: 1058/1058 modules, 119260 constants, bad 0. Pass 18 at formal 2f2e632d: formal/target
and Formal/Target present? 0 files.

### progress 18:22
Pass 18: ~/wt-f14 at formal 2f2e632d; NChk-first build running. Subagent P18 launched (A: ArbEnv / design_verdict9arbnet_env
field list and conditionality, the ctl band 10^15 change, GLS ArbEnv/QQuiet-phi monitors vs Lean, the R0 INIT-support
filter; plus any work toward the bitstream theorem).

### progress 18:23
Formal 2f2e632d build: all NChk EXITMOD 0, full build EXIT 0, 0 failures. Axiom audit started.

### progress 18:38
P18 in. I re-ran A_bandcheck.py (identical) and A_ArbEnv.lean (rc 0), and grepped the glsq tools for reqlow (none).
OVERSTATED: the GLS behind the "ArbEnv holds" evidence uses nextpnr point delays mostly outside the bands the
monitors check against (seed d slow: 59/81 arcs), so it is not a behaviour the theorem covers; reqlow is unchecked;
"one explicit list" leaves QQuiet/hbase/ArbOrd outside. CONFIRMED: ArbEnv theorem (conditional, stated), pointwise C,
INIT-support filter. Nothing yet toward the owner's bitstream theorem. Axiom audit of 2f2e632d running.

### progress 18:49
Research 0056e2b0/7dc80477: log-normal scan, BQ#3 seed 9 passes 1x and 1.5x, fails 2x (errs 6, same six vectors).
The 2x log-normal failure was already reproduced in r19 (s2x_logn). Started: my route of BQ#3 seed 9 (expect sdf
74511ca2) + log-normal 1.5x (region 0.24 / wire 0.189, draw 1) on all 16 vectors with the stall check.

### progress 19:26
Axiom audit of formal 2f2e632d COMPLETE: AUDIT-PAR constants=119323 bad=0 no_result=0 modules=1058. BQ#3 seed 9 route reproduced
(sdf 74511ca2, xray 7214582a); log-normal 1.5x sim running.

### progress 20:13
BQ#3 seed 9 log-normal 1.5x: 16/16 errs 0, no stalls. With r19's log-normal 2x FAIL, research's "threshold 1.5-2x" is
CONFIRMED.

### progress 21:35
BQ#2 seed 6 log-normal 1.5x (draw 1): 16/16 errs 0, 46/38/55 = claim, no stalls. CONFIRMED.

### progress 21:35
Research 95c22cf6 log-normal table: both known-failing routes pass 1.5x and fail 2x (BQ#2 seed 6 log-normal 2x "FAIL
errs 3"). The 1.5x points for both routes are reproduced exactly. Running BQ#2 seed 6 log-normal 2x (TEND 30 us).
The text again leans on S9's "double-counted" reading (r23 H caution stands), and calls log-normal "silicon-like
bounded speed-ups". Log-normal f = exp(sigma N) is never 0 (linear 1+sigma N clamps at 0), but its speed-up 1/f is not
bounded either; it is just much less likely at the tails.

### progress 22:03
BQ#2 seed 6 log-normal 2x: errs 3 on vectors 7, 8, 12 (the uori3 signature), others progress to TEND. The research
log-normal table (95c22cf6) is now fully reproduced: BQ#2 s6 1.5x PASS / 2x FAIL; BQ#3 s9 1.5x PASS / 2x FAIL.

### progress 23:36
r23 M: BQ#3 seed 9 log-normal 1.75x reproduced exactly (16/16, errs 0, 50/40/120), but the PASS is double-counted
glitches. On exactly the six 2x-failing vectors every completion emits two LAP/OK pulses 30 ps apart (lap ratio vs
1.5x: 1.97-2.00; others 0.98-1.00), and the real period is unchanged. REFUTED as a pass and as "threshold 1.75-2x".
No other PASS run I reproduced shows double laps (scan of all logs).

### progress 23:37
Research 7ceec350 tabulates failing scales: BQ#3 s9 1.75-2x (relies on the 1.75x "PASS" refuted in r23 M, so really
1.5-1.75x) and BQ#2 s6 1.5-1.75x. Their ">= 1.5x margin on the worst known route/draw" holds on my reproductions
(both 1.5x runs clean). They start a 1.5x draw-2 sweep next.

### progress 23:37
New tool audit/tools/lapcheck.py: per-vector STALL / DOUBLE (completion pairs < 1 ns) / ERR check on sweep logs, the
two failure modes the seeds_fid judge misses. Validation: flags exactly vectors 2,3,9,11,13,15 of the 1.75x run
(lapcheck_bq3_9_logn175.txt), CLEAN on bq3_9_logn15, bq2_6_logn15, s7_2x, bq1_d_1x, and flags all 16 vectors of the
failing s6_2x_d2. I will run it on every future GLS reproduction.

### progress 23:38
lapcheck over all 24 of this session's sweep dirs (audit/r23/lapcheck_all.txt): every run graded PASS is CLEAN (incl.
all BQ#1/BQ#2 SLOW_MAX/FAST_MIN, 2x seeds 7/8/9, the uori3 fix). Flags only on the known FAILs and on the
1.75x log-normal run. (s7_2x_d2's third flag is vec 10, cut off by the container restart and re-run in s7_2x_d2b.)
So the judge weakness has not hidden any failure in the rows I re-ran, except r23 M.

### progress 00:07
BQ#2 seed 6 log-normal 1.75x (route md5s again): errs 2 on vectors 8, 12 = "FAIL 2". lapcheck shows vector 7 also
breaks (double pulse, then stall, errs 0), so the uori3 set 7/8/12 fails, as at 2x. Failing-scale bracket on both
worst routes: 1.5-1.75x (my data).

### progress 01:24
Research 3270b5f1: log-normal 1.5x draw 2 on BQ#3 d,3,4,5 PASS (d 53/44/63, where linear 2x draw 2 failed with errs
15). Reproducing BQ#3 d draw 2 at full TEND with lapcheck (stall/double check).

### progress 02:38
BQ#3 d log-normal 1.5x draw 2: 16/16, 53/44/63 = claim, lapcheck CLEAN. CONFIRMED.

### progress 03:35
Research 96446990: BOARD-QUEUE #3 adds "log-normal 1.5x draw 2: PASS on all 8 seeds" and "seed 9's failing scale on
draw 1: between 1.75x and 2x". The latter contradicts r23 M (1.75x fails with double pulses), and it is now in
the board-facing document: OVERSTATED row added at the top. Spot-checking BQ#3 seed 9 1.5x draw 2 with lapcheck.

### progress 04:45
BQ#3 seed 9 log-normal 1.5x draw 2 (md5s again): 16/16, lapcheck CLEAN, v6 48. With seed d, 2 of the 8 draw-2 rows are
reproduced CLEAN.

### progress 05:16
The container restarted again (~05:10); disk intact, nothing lost except the branch watcher (re-armed). No new commits
on research (after 96446990) or formal (after 2f2e632d); formal/target still absent.

### progress 05:56
Research f691b29b: BQ#2 log-normal 1.5x draw 2 PASS on seeds 6-9 (12/12 routes with BQ#3). Spot-checking seed 6 draw 2
with lapcheck. BOARD-QUEUE #2 again says "bounded speed-ups".

### progress 07:06
BQ#2 seed 6 log-normal 1.5x draw 2: 16/16 lapcheck CLEAN, v6 49 = claim. CONFIRMED. On my data the worst known routes
of #2 and #3 are clean at 1.5x on draws 1 and 2 and fail at 1.75x on draw 1.

### progress 07:25
TOP PRIORITY (owner): the target appeared at formal a11503e9. Audit T1 (audit/findings/T1.md): every target md5 and
claim CONFIRMED independently. The .fasm/.sdf equal my own BQ#1 rebuild; the .bit differs from my rebuild only in
8 header date bytes; my own bitread + bit2fasm of the target reproduces their read-back FASM byte for byte; the
canonical feature counts match exactly. Spec.lean part I draft (Wip, unchecked): matches THE goal on inputs,
pipelining, safety+liveness, delays and H_ARB, but H_ENV adds harness timing margins su/Δo, which THE goal excludes.
That needs an owner decision. No theorem about the target exists yet.

### progress 07:49
TOP PRIORITY result (audit/findings/T2.md). In the fid GLS of the target's own FASM (1a3909f6, SLOW_MAX), the kernel
acknowledges its inputs at 0.99 us and delivers out0 at 9.99 us, so gcd_rig.v's "start acknowledged only when
finished" is false. With my own environment replacing the rig's env node (forced boundary nets, four-phase, data
held), offering vector 6 then (1,1) back to back gives out0 = [1, 0x20]: REORDERED. The sequential control is in
order. THE goal's theorem, as drafted (pipelined H_ENV), is FALSE for the target bitstream. C's counterexample is
confirmed; A's "would not hold two pairs" note is refuted.

### progress 07:53
T2 addendum: the pipelined replay also reorders at FAST_MIN (out0 = [1, 0x20]). The counterexample holds at both corners.

### progress 07:57
T2 addendum 2: pipelined (3,5),(3,5) and (8,8),(3,5) DEADLOCK on the target's fid GLS (both accepted, no out0 in 37 us).
Sequential (3,5),(3,5) answers 1, 1 within 1 us each. C's deadlock claim is CONFIRMED: THE theorem fails on liveness too.

### progress 08:03
Formal moved to 88c74e3c (25 commits): Spec.lean frozen (69c49057) with SeqEnv/NetCorrectSeq; B claims the frozen
Spec's ArbOK contradicts GateOK on held-arbiter handovers (NetCorrect vacuous there, f06ceb8e); A's decoder (pip level)
+ round trip (Python mirror) + decoded target as Lean data; C and A have Lean/sim witnesses of the reorder and
deadlock, consistent with my T2. Build of 88c74e3c running (NChk first). Subagents: T3 (frozen Spec diff, the
owner's checklist read from the Lean binders, the vacuity claim with my own Lean check) and T4 (run the decoder
round trip myself; own comparison against the read-back FASM; spot-check decoded LUTs).

### progress 08:33
T4 in (decoder round trip). I re-ran the subagent's re-encoder against my own read-back: 355126 read-back / 344790
re-encoded / 0 invented / 10336 left. CONFIRMED. All 7167 kernel-cone LUT sites match the bits and nextpnr. Leftovers
include FF and clock config with real function, but nothing reaches the kernel cone. The generated Lean net data and
its WF proof are not committed at 88c74e3c (UNVERIFIED), and the Lean-side round trip is not written yet.

### progress 08:39
T3 in (frozen Spec). I re-ran its 4 Lean files (rc 0, no sorry) and checked that ToyVacuous imports the frozen Spec with
no redefinitions. The frozen statement can be VACUOUS. ArbOK says q may change only within T of a request edge; for
T <= R+L a never-acknowledging toy netlist satisfies NetCorrect and NetCorrectSeq because no behaviour meets the
hypotheses, and such a netlist exists for every T. Also: section 7 calls NetCorrectSeq (extra SeqEnv binder, sequential
env) THE theorem, which deviates from the owner's pipelined statement; Env adds harness timing (R, su, Δo).
Formal 88c74e3c build EXIT 0.

### progress 08:44
Formal a3354d1c/08805763: B self-corrects a near-tie claim on the decoded target; A journal only. Nothing to grade.
Axiom audit of 88c74e3c running (60 modules done).

### progress 08:50
Formal 6603bdd1 (B: ArbClean, separated arbitrations decided by the frozen gate relation): queued for the next pass.
Watcher now batches routine formal commits hourly and wakes at once on Spec/target changes, research claims, or the
end of the axiom audit.

### progress 08:56
Formal 3d3ebb61 changed the FROZEN Spec: ArbOK repaired (ArbNodes = q + all non-feedback inputs of the state LUT),
journaled in the commit and the docstring ("before any proof used it"). The decoded target net data, Witness.lean,
WitBoundary.lean and WitSlice.lean are now committed. The 88c74e3c axiom audit was stopped (superseded) at 266
modules, 0 bad (2 no-result = the two runs I killed; logs/axres_88c74e3c_partial.txt). Build of 6f094d32 started.
Subagent T5 launched: whether the repaired ArbOK removes T3's vacuity, any residual small-T vacuity, the target
arbiter list against my own extraction, what Witness.lean proves, and whether the net data compiles.

### progress 09:18
Formal ce523cfc STATUS.md: theorems about the target so far = net_wf and C's 11g. The pipelined refutation V9V4.refuted
is "in progress, not claimed"; NetCorrectSeq is decomposed into S1-S6 (all open); "H_ENV + SeqEnv" is listed as
allowed. That is the deviation in T3's row, still awaiting the owner. 6f094d32 build: NChk done, full build running; T5
running.

### progress 09:31
T5 in. I re-ran ToyRepaired.lean (rc 0) and checked the commit timestamps. The repaired ArbOK removes T3's vacuity:
the never-acknowledging toy now FAILS NetCorrect for T >= D. A residual vacuity remains for T below the state LUT's delay
(on the target 78/g..664g ps), and the Spec does not bound T. "Before any proof used it" is REFUTED (B's 07:54 and 08:09
proofs used the old form). The target arbiter list matches my own extraction; the net data equals my decoder run and
compiles (build EXIT 0, 4052 jobs). The pipelined refutation is not committed yet.

### progress 09:59
New: research 57c0cea4 BQ#1 log-normal 1.5x draw 2 8/8 PASS ("all 20 candidate routes"); reproducing BQ#1 d with
lapcheck. Formal B f59c49bc..5ba857b7: candidate counterexample to the SEQUENTIAL NetCorrectSeq at g=1, kappa ~0.155-0.215
(arbiter 0's ack C-element ua1 latches a circulating 7 ps runt under transport semantics; no out0). Subagent T6
launched to reproduce it independently and replay it in the fid GLS (owner's checklist). A: refutation boundary half
compiles in Wip (not claimed).

### progress 10:03
The disk filled up (/: 0 bytes free). The BQ#1 d log-normal GLS build failed with ENOSPC, and lapcheck wrongly said
CLEAN on a run with no vector logs (fixed: it now flags "NO VECTOR LOGS"; earlier CLEAN verdicts all had per-vector
output). Freed space by deleting large regenerable intermediates (netlists, vvp images, routed json) of finished
r23 work dirs; kept the sweep logs and the bq1_d_max/min dirs. Now 5.6 GB free. GLS re-run.

### progress 10:35
T6 in (B's sequential-theorem candidate counterexample). The 7 ps runt mechanism is CONFIRMED independently: B's two
simulators, the subagent's own transport simulator on my decoded net (flip-for-flip), all delays inside Adm, and the
frozen H_PRIM admits transport. It is NOT yet a counterexample to NetCorrectSeq: only liveness can fail, and no finite
run reaches the nominal out0 time. fid GLS replay (7 local arcs changed): the same runt in transport mode; with the
default resolver, out0_req pulse trains (a four-phase violation) and then a stall (> 12 us without a lap at 2 of 3
seeds). The kappa 0.21 control matches the baseline exactly (checked by me: laps 2.087/3.499/4.912 us).

### progress 11:06
BQ#1 d log-normal 1.5x draw 2 (re-run after the disk-full failure): 16/16 lapcheck CLEAN (16 vector lines), v6 26.
CONFIRMED. 4 of the 20 "all pass" routes are now reproduced clean.

### progress 11:58
Formal 565af3b9: the pipelined refutation is now committed (FormalWit/V9V4, 228 modules; refuted / refuted_range at pSlow,
T >= 656). I read the statement: it uses the committed decoded target and reorders vector 9 then (1,1), consistent with
my T2. Building it one module at a time (/root/build21.sh: Formal first, then FormalWit) for my own build and axiom
check. SpecRunt.lean adds H_RUNT(w) as a sixth hypothesis, offered as an owner option. Findings: T7.md.

### progress 12:29
Formal 565af3b9 build: NChk modules then full build EXIT 0. FormalWit witness modules: 77 built so far, all rc=0
(~30 s and ~2.4 GB each). Research 100b2f13: log-normal 1.5x draw 3 partial (BQ#1 4/4); waiting for the summary.

### 13:35 T8: A's new H_DECODE evidence (formal c9484103)
- Decoder unchanged since 88c74e3c, Spec unchanged since 565af3b9 -> my T4 decode is the object. Own scripts t8/undriven_own.py
  (0 undriven of 170,324 kernel-cone nodes, 0 multiply-driven) and t8/carry_own.py (59 CARRY4 cells, 590/590 pins match
  nextpnr). A6 "mismatches": nextpnr cell netlist says GND, nextpnr ROUTING ties VCC (X16Y51) / leaves unrouted (X10Y92);
  bits follow the routing; halves equal -> harmless. Nits: "472" is the carry output-gate count, pins are 590; the check is
  independent of A's walker but not of prjxray's database (= H_DECODE). findings/T8.md, REPORT row.
- Witness build at 565af3b9 still running (C020, module 87/228, all rc=0 so far).
- 13:36 WitCut.lean (c9484103) compiled standalone on my 565af3b9 tree: standard axioms, conclusion = Spec GateOK pSlow 1. Row added.
- 13:38 B's Ua1Static: axioms standard (my build), arcs = my decode (loop equal, path unique chain), sums 865/852, 852/860 reproduced. T8 row 4.
- 13:40 started own fid GLS of the target route (wt-r14 BQ#1 default, xray 357f17cb) at log-normal 0.24/0.189 draw 3 (SEED=3), to check research 100b2f13 'BQ#1 draw 3: d 26/20/30 ... 16/16 errs 0'. Witness build continues (C020).
- 14:18 progress: witness build at C031 (98 modules, all rc=0). Draw-3 GLS: vectors 0-7 errs 0, vec 6 laps 26 (= research's 'd 26'). Formal a7312634 committed V9V4c (per-node-cut witness) -- queued.
- 14:19 V9V4c (a7312634) files extracted by git archive into my 565af3b9 tree (only additions since; WitCut md5 1e30ce2f equal); /root/build22.sh builds it module by module after the draw-3 GLS ends (memory). grep: no sorry/native_decide/axiom/extern in V9V4c or WitCut.
- 14:48 draw-3 GLS done: 16/16 errs 0, v6/v12/v13 = 26/20/30 exactly as research 100b2f13; lapcheck CLEAN. Row added. V9V4c build starting (build22).
- 14:58 progress: V9V4 at C063 (130 modules rc=0), V9V4c at T26 (28 rc=0). Formal: A started the Lean decoder round trip (RoundTrip, gen_rt.py; 4aa24410..02c8ceb5) -- audit when claimed.
- 15:36 progress: V9V4 at Q039 (186 rc=0), V9V4c at C028 (96 rc=0). A's RoundTrip still in progress (b6d7d4f1).
- 15:52 **T7 DONE: V9V4 refutation CONFIRMED.** 228/228 witness modules rc=0 (3.86 h); refuted / refuted_range types as claimed, axioms standard only; Lean net = my decode (lean_cmp 0 diffs at 565af3b9), Lean boundary = my boundary by name (t8/bnd_lean_cmp.py). V9V4c (a7312634) build continues.
- 17:16 V9V4c (a7312634) CONFIRMED: 229/229 rc=0, same refuted/refuted_range types, standard axioms. '~3x cheaper' -> 1.6x on my sequential builds (OVERSTATED, minor). T8 rows 5-6.
- 17:17 OWNER DECISIONS landed (formal 94b7fd79, research 690f1561, author Jason Zeng): full-width gcd_ps target; H_RUNT(w) allowed (w=20 headline); g/κ Adm fix approved; NetCorrectSeq with sequential env is the target. Mapped against audit items in a new REPORT section; still open: ArbOK residual vacuity T<D, harness margins R/su/Δo. audit/PROGRAM.md unchanged. Research also claims draw 3 BQ#2 4/4 PASS (1fd41af8) -- not re-run yet.
- 17:21 started own fid GLS of BQ#2 seed 6 (saved build /root/bq2s6: fasm 227bce4a, sdf c4ec8664, routed 8a833e53 = my draw-2 run; 68843 active pips, same as draw 2) at draw 3, to check research 1fd41af8 '6 59/49/69'.
- 18:01 Spec.Adm change 7050f26f read: literal owner formula; same set as old at (1,0) for all c in [0,1]; Gate.start covers all windows (c in [0,1], fmax<=smax); new caveat: NetCorrect admits any (g,κ), so claimed theorems must be at g>=1, 0<=κ<1. Build at formal head queued after the BQ#2 GLS.
- 18:46 BQ#2 s6 draw 3 done: 16/16 errs 0, 59/49/69 exactly as research 1fd41af8, lapcheck CLEAN. Row added. build23 (formal 65323d29) starting.
- 18:54 build23 (formal 65323d29, clean worktree): 4 NChk EXITMOD 0, full lake build EXIT 0 (4058 jobs; Spec, the 6 dependents, SpecSettle, RoundTrip, Net.* rebuilt, not cached). SpecSettle adm_le_dmax/dmin_le_adm replacements read: sound with Sane p (0<=κ<=1, 0<g), c in [0,1], ordered arcs. Axiom audit of the 99 rebuilt modules (tools/axiom_audit_par.sh now takes MODLIST) and V9V4c/RT witness build running.
- 19:07 65323d29: axiom audit of the 99 rebuilt modules 2052 constants bad 0; kwgrep Formal+FormalWit: 1 hit (constructor named opaque). REPORT Adm row updated. V9V4c witness at T35.
- 19:15 **T9: SpecRunt H_RUNT(w) DEVIATES from owner decision 2** -- imposed on zero-delay pips/hops too, where it bans (not filters) sub-w pulses; all 5 kernel handshake outputs are read by zero-delay hops, so NetCorrectSeqRunt w is blind to sub-w output glitches (ReqMoves violations). Own Lean lemma (lean/T9/ZeroPinRunt.lean) + own decode check (t9/zero_readers.py). A's simb H_RUNT points UNVERIFIED (gfilter skips zero-delay pins); 'clip does not bind' true for ua1 arcs only (26/14 arcs at κ .20).
- 19:55 **T10: new target gcd_ps_e6bb4aec CONFIRMED**: md5s consistent (formal/research/BQ#4); own rebuild from clean bfa659b4 reproduces fasm/sdf/xray and the bit payload; own read-back identical 740cc6bf; A's decoder on my read-back + my rt_own: 0 invented, 9017 left (= A); boundary identical, 32/32 distinct data nodes; undriven 0; CARRY4 380/380.
- 19:56 gcd_ps.v CDC read: 2-flop syncs on i_ack/o_req, O_DATA read after sync; no missing synchronizer (agrees with research). req_core async-clear recovery race only under a non-sequential host.
- 20:30 formal d8a97803 BOUNDARY-ps.md (H_ENV for the AXI slave) read: consistent with my CDC reading and with the decoded boundary node kinds (flops for rst/req/data, LUTs for out0_ack/pend_ack). Row added. V9V4c rebuild at C065 (132 rc=0).
- 21:08 V9V4c rebuilt at 65323d29 under the new Adm: 228/228 rc=0; refuted/refuted_range unchanged types, axioms standard. The refutation stands under the owner-approved Spec. RT (round-trip data) modules building next.
- 21:37 RT (Lean round trip, gcd_hw_03e82630): RoundTrip.lean read (feats = pip names + LUT6 INIT bits only; A's 'not shown' list accurate). Own check t11/rt_tf_cmp.py: Lean tf (355,126 leaves, sorted, indices 0..n-1) == my own canonical read-back as multisets. Stopped lake's 4-way parallel RT.All (4 x ~4 GB on 15 GB; rc=143 in wit log is mine) and restarted RT one module at a time (/root/build24.sh).
- 22:46 NetPS (96487b31): Lean data = my gcd_ps decode (0 diffs / 186,873 gates), boundary equal, 9/9 arbs = the 9 ustate LUTs with correct inputs. net_wf build pending. RT (gcd_hw) build at C032.
- 23:53 research d5cc80c2/31a32641 now reproduce reorder+deadlock on BQ#1's fid stack and call gcd_rig.v's header wrong: agrees with my T2. Row added. RT build at C058.
- 01:02 **T11: Lean round trip (gcd_hw) CONFIRMED**: 244/244 rc=0, roundtrip/o5_gates standard axioms on Decoded.gates (rfl); tf = own read-back; siteT = own prjxray lookup (2624/2624). Next: build formal head (NetPS net_wf, gcd_ps round trip ffd204f4).
- 01:04 disk was at 963 MB free: removed superseded worktree wt-f13 (5a1ee8d2), large regenerable GLS intermediates in /root/r23work (logs kept), t4work2 rerun dir, and the RT oleans (results recorded): 7.4 GB free. Started /root/build25.sh: formal 06c2a739, NetPS G*/All (net_wf) and the gcd_ps round trip RTPS module by module.
- 01:38 disk 2.8 GB during the RTPS build: removed V9V4/V9V4c oleans and C files (results recorded in T7/T8), old axres_* dirs, and r23work run dirs (logs kept); 4.1 GB free; disk watcher armed. build25 at RTPS.Rows (79 modules rc=0: NetPS 75 G + All, RTPS F/B/Top/Rows).
- 02:13 gcd_ps spot.py over all 7,171 kernel-cone LUT sites ALL OK; muxf 1163/1163 agree. RTPS build at C011.
- 02:49 T12 started: gcd_ps full-stack GLS on MY BQ#4 rebuild (/root/bq4ref) with research's harness (wt-r14 at research ee8d8869), MY 24 vectors (t12/own_vectors.py, seed 20261102, none from gen_vectors) and MY oracle (t12/check_psres.py, math.gcd): nominal, then log-normal 2x draw 2 (research 59773544 claims 8/8 seeds 24/24).
- 03:04 T12 nominal (no scatter): bit-decoded netlist EQUIVALENT, ANNOTATE_DONE, 24/24 OK by my own math.gcd oracle, out0 bundle margin 7.1 ns. 2x log-normal draw 2 running.
- 03:16 T12: gcd_ps seed d 2x log-normal draw 2: 24/24 by my oracle, margin 5738 ps = research. Rows added.
- 03:47 gcd_ps boundary bit order checked by my own bnd_names_own.py vs RTL register names in my rebuild's routing: 98/98 (a/b/out0 data bits, rst, req). Closes T10 row 5's UNVERIFIED. RTPS build at C042.
- 05:32 **gcd_ps Lean layer CONFIRMED**: build25 305/305 rc=0 at 06c2a739; DecodedPS.net_wf, RTPS roundtrip, o5_gates standard axioms; tf = own read-back (338,510); siteT 2423/2423; kwgrep 0. T11 rows 5-6, REPORT rows updated.
- 06:07 started own fid GLS of BQ#1 seed d (the old target's route, xray 357f17cb) at log-normal 3x (region 0.48, wire 0.378) draw 2, to check research d239ae2d / bq1_logn3x_draw2.tsv row d (16/16, 24/18/28).
- 07:12 BQ#1 seed d log-normal 3x draw 2: 16/16 errs 0, 24/18/28 exactly as research d239ae2d; lapcheck CLEAN (run survived a container restart). Row added.
- 07:46 B's answer to T6/T8 (746aba05): all corrections accepted and applied (README period 901, cex downgraded, recovery claim withdrawn). Logged under Responses.
- 07:49 T13: C's gcd_hw_seq (ed402afd) compiles, standard axioms, statement as claimed, 2-credit mutation breaks it. Row added.
- 07:50 started T12 FAST_MIN spot-check of research 28993bba (1000/1000 at both corners): chunk c07 of gcd_ps_vec1000.hex (lines 449-512, 64 vectors) on my rebuild, my oracle. Fixed run_ps.sh output cap (head -80 would truncate 64-vector runs; now 400).
- 08:11 T12 row 3: research's vec1000 chunk c07 at FAST_MIN on my rebuild: 64/64 by my oracle, min margin 4112 ps = research. Row added.
- 08:22 T14: B's RaceStaticPS (κ 0.435/0.44) confirmed on my gcd_ps decode (unique path, loop, sums with new Adm, cell name); ArbCleanPS data 9/9 (INIT, fb pin, tied pin); SpecFbChain + SpecChain compile, standard axioms.
- 08:54 T15: C's HuffmanPS recounted on my decode (19878/4597/15281, acyclic, depth 96) = C's numbers; B's TargetLinkPS compiles (concatenated), standard axioms. CViewPS Lean build to queue.
- 09:26 read C's tcheck κ* rows on gcd_ps (fab4c247/13b0f38e): binding rule F cm12.udly κ* 0.038 (sufficient condition), adversarial simb correct to κ 0.6 on 4 pairs; C labels both untrusted/evidence. κ* = (req-data)/(req+data) follows from the new Adm (no band clip) by reading; not re-run. No row (no proof claim). CViewPS build at V022 (105 rc=0).
- 09:58 T15 row 3: C's boundary_reset checked by own 3-valued fixpoint on my decode: rst=1 forces a_ack/b_ack/start_ack/out0_req to 0 from all-X; rst=0 control leaves them X. Lean build of BoundaryReset/Island/RaceTablePS/RaceFrontierPS queued after build26 (CViewPS, at V072).
- 10:25 T15 row 4: C's correct_n0 (n = 0) logical core confirmed by own greatest self-confirming island (85,465 nodes incl. the 4 outputs at 0). Lean builds of Idle0/IslandPS/BoundaryReset and B's RaceTable/Link/FrontierPS queued (build27 at 9d3e3a3d after build26).
- 10:44 build26 (eb4503b7) 311/311 rc=0: C's CViewPS collapsed view + HuffmanPS; comb_ranked/collapsed/view_complete standard axioms. build27 (9d3e3a3d) started.
- 10:51 C discharged correct_n0's side conditions: correct_n0_p1 (g=1, κ=0, R >= 353 ns; dcc8cc94) and correct_n0_all (all Sane p with κ<1, R >= Cp·A1 + 87·Cp·M1 + 1; baf03e79; Σdmin >= 1 holds because integer ceil of a positive window end). build27 at IslandChk3 (Reset module peaked at 13 GB); build28 (baf03e79: Idle0P1, Idle0All) chained after it.
- 11:00 build27 (9d3e3a3d): 24/25 rc=0; boundary_reset, island_PS, correct_n0, RaceTablePS, RaceFrontierPS standard axioms; RaceLinkPS OOM-killed (13.8 GB, exit 137) -> UNVERIFIED. build28 (baf03e79) running.
- 11:18 build28 (baf03e79) 12/12: correct_n0_p1/_all standard axioms; R bound 353,248 ps at (1,0). Non-vacuity open (no Lean behaviour witness for gcd_ps; C's caveat).
- 11:50 C's witness_n0 (d23f97eb, Wit0.lean): ∃ x, Behaves p1 (circuit net boundary) x ∧ Env x boundary 400000 su Δo (some 0) va vb (p1 = g 1, κ 0; reset 400 ns >= the 353 ns bound), plus witness_n0_correct. Building (build29 at cd5e452f, 153 modules). B withdrew the monolithic RaceLinkPS (4c765981) after the OOM; split version pending.
- 12:22 C's one-pair witness: Wit1 (58e82170; behaves_w1, w1_result: out0.req rises at 771,456 ps, data = gcd 12 18 at 774,455) and Wit1Env (w1_all_hyps' : Behaves p1 ∧ ArbOK T (T >= 220) ∧ Env (some 1) (12,18), su any, Δo 3000, R 400 ns ∧ SeqEnv). build30 (9f778d3b) chained after build29 (at W033).
- 12:51 build29 153/153: witness_n0 (gcd_ps behaviour under Env n=0 at p1, R 400 ns) standard axioms -> zero-pair theorems non-vacuous at (1,0). build30 (one-pair witness) running.
- 13:54 C revised the one-pair witness (24a3c3a3: L chunks, Wit1, + Wit1Correct w1_hyps_and_correct) and B split RaceLinkPS (4e76f75f: 183/185 rows, rows 174/184 unchecked for memory). build31 at aef36d4d chained after build30 (at X059).
- 14:08 build30 (9f778d3b, C's first one-pair witness): 79/79 rc=0. build31 (aef36d4d, revised witness + Wit1Correct + B's split RaceLinkPS) did not start from the chained watcher (nohup child died with the task shell); started by hand with setsid.
- 15:25 T15 row 8: C's one-pair witness (gcd 12,18; all NetCorrectSeq hyps + Correct) built, standard axioms. build31 had two concurrent instances (chain watcher did start + my manual setsid); killed the later one at RaceLinkPS.B08; remaining instance finishing RaceLinkPS.
- 16:25 build31 done: B's split RaceLinkPS rows_linked (183/185, rows 174/184 excluded) standard axioms. REPORT row updated.
- 16:58 build32 at formal head 0be49560: 4 NChk EXITMOD 0, default lake build EXIT 0 (4821 jobs, incremental). Axiom audit of all Formal modules added/changed since 65323d29 started (MODLIST /root/modlist_0be49560.txt).
- 18:38 axiom audit of 763 Formal modules changed since 65323d29 (at 0be49560): 4741 constants, bad 0; kwgrep 1 hit (opaque constructor). Row added.
- 19:09 quiet branches; started T12 SLOW_MAX spot-check: chunk c11 (lines 705-768) of research's vec1000 on my rebuild, my oracle (research claims min margin 12043 ps at SLOW_MAX).
- 19:30 T12 row 4: vec1000 chunk c11 at SLOW_MAX: 64/64 own oracle, margin 12043 ps = research.
- 07:18 research ee0483c4 answers RISK row 108 with scatter evidence, keeps it a non-refutation: logged under Responses (runs partly reproduced by me). Also 7a37857b cost model (not a target claim).
- 10:01 research 25847170: vec1000 at band 0.38 + 1x scatter (region 0.16, wire 0.126, draw 1) 1000/1000, margin 7341 ps. Spot-check of chunk c03 started (expect t_end 391156293, margin 7341).
- 10:18 T12 row 5: band+1x chunk c03 64/64 own oracle, t_end and margin identical to research's row.
- 14:50 research 60f3cb76: BQ#1 log-normal 3x draw 3 8/8 PASS (seed d 22/17/26). Own spot-check of seed d started (r23/run_point2.sh, region 0.48, wire 0.378, logn, seed 3).
- 15:37 BQ#1 seed d log-normal 3x draw 3: 16/16 errs 0, 22/17/26 exactly as research 60f3cb76; lapcheck CLEAN.
- 17:32 owner commit db3c299b on research: August n=128 ring raw data and build (answers BOARD-QUEUE's data request); noted, no audit claim yet.
- 18:19 T16: research's band recalibration (0.38 -> 0.288) from the owner's August ring data reproduced independently (md5s, bitstream = route, SDF f20c1bf4, own ring walk 0 ps vs pred, own fit 0.2877 / +11.45% at 0.38 / held-out <= 3.06%).
- 00:31 research 1d7d73c7 cell-type check (BQ#2 8/8 PASS at LUT+wire band 0.288, CARRY4/F7F8/FF at SLOW_MAX; seed 6 61/50/72): own spot-check of seed 6 started (saved build /root/bq2s6, wt-r14 now at research 22fe1811 for GLS_SDF_BAND_CELL).
- 01:33 cell-type check BQ#2 seed 6: 16/16 errs 0, 61/50/72 exactly as research 1d7d73c7; lapcheck CLEAN.
- 03:19 owner 1dd0a675 (research PROGRAM + research/board/aug: all August board builds and 331 logs): research to fit a datapath band on the August gcd build, default uncalibrated-cell band 0.288 with a SLOW_MAX cell gate, shrink matched delays to what the full stack proves, run the other kernels, one ordered board list. audit/PROGRAM.md unchanged. Audit focus when claims land: the datapath band fit (reproduce from the August build + logs) and every delay-shrink step (full stack both corners, >= 8 seeds, own oracle spot-checks).
- 05:25 T17 started: research item 2 (August gcd kernel x = 0.21). Board column = owner's table; x recomputed from research's logs (median 0.211; 48/48 results = math.gcd). Own FAST_MIN rerun of the August build running.
- 05:47Z T17: own FAST_MIN rerun of Aug gcd_bench_gen in progress (research 382c321b host, +VECFILE +NRUNS=2); first attempt on 22fe1811 lacked +VECFILE (1 batch), discarded.
- 06:06Z new research claim c73c8214 (band 0.288 on Aug gcd: 24/24 complete, every vector 9-10% slow, x=0.21 uniform). Queued own band run after aug_min (T17 row 4).
- 06:23Z T17 row 3 CONFIRMED exact: own FAST_MIN rerun 24/24 batches clean, latmin = research's on 24/24, x median 0.211. REPORT row added for 359e0728. Own band-0.288 run started (row 4).
- 06:37Z research bc77bdd1 (cell-slow = band latencies; 'x=0.21 is the chains'') -> T17 rows 5 (pending own rerun, queued after band run) and 6 (OVERSTATED as wording: inference across designs, conservative consequence).
- 07:12Z T17 row 4 CONFIRMED exact: own band-0.288 run = research's on 24/24 (end time equal), band/board 1.092-1.111, cost coefficients equal. Cell-slow run (row 5) started.
- 07:16Z lock; cell-slow run in vvp; research added tools aug_board_vectors.py / aug_x.py (tooling, no new claim).
- 07:57Z T17 row 5: cell-slow override verified in annot.sdf (CARRY4 90, SELMUX 1454, FFX 1950, + 2 SLICE_LATX latches moved by the SLICE_FFX knob). Sim running.
- 08:02Z T17 row 5 done: own cell-slow = research's cellslow log exactly; latmin = band 24/24, but latmax of (786432,262144) 334 vs 333 (also in research's logs) -> 'identical cycle for cycle' OVERSTATED (minor). T17 complete except SLOW_MAX own re-sim.
- 08:38Z lock; own SLOW_MAX rerun of Aug gcd in vvp (closes T17 row 3 UNVERIFIED part). No new research/formal claims.
- 09:15Z T17 row 3 closed: own SLOW_MAX rerun = research's max log on all 24 batches (race batches too); x from own runs only: 0.211. T17 complete.
- 09:16Z T17 row 7: per-term x 0.196-0.210 CONFIRMED from own runs.
- 09:18Z T17 row 8: GLS_SDF_BAND_INST chain selection CONFIRMED (own src-line selection = regex, 1183) and arc count 8756 reproduced; scope note (anchor + tail route not moved).
- 09:59Z lock; no new research/formal claims since ae13f18f / 0be49560.
- 10:40Z T18 started: research b624a41a BQ#3 cell check 8/8. sdf md5s for d, 9 = my earlier routes; journal/table swap seeds 4/5 laps; own seed-5 route + cell check running.
- 11:21Z T18: own seed-5 route sdf c71ed2cb / xray f3ca9bea = table's seed-5 row; cell check sim at vec 5/16.
- 12:02Z lock; T18 seed-5 cell check 13/16 vectors, errs 0 so far.
- 12:16Z T18 row 3: own seed-5 cell check 16/16 errs 0, 62/50/73 = TSV (journal 06:32 has 4/5 swapped), EQUIVALENT; rerunning for lapcheck (sweep logs deleted).
- 12:42Z lock; T18 seed-5 rerun for lapcheck in progress.
- 13:22Z lock; T18 seed-5 rerun in progress.
- 13:51Z T18 done: seed-5 rerun identical, LAPCHECK CLEAN; REPORT row for b624a41a.
- 14:03Z lock; no new claims (research locks only; formal 0be49560).
- 14:43Z lock; T18 seed-4 route + cell check running.
- 15:34Z lock; container restart at ~14:50 left the seed-4 run alive (setsid); watchers re-armed.
- 15:42Z T18 row 4: own seed-4 cell check 16/16 errs 0, 56/44/65 = TSV, md5s = TSV, lapcheck CLEAN. Research worst-case gate (journal 14:59, BQ#2 4/4) not yet tabled; will check seed 6 when it is.
- 15:44Z T19 started: own worst-case gate run (chains 0.21 + cells SLOW_MAX + 0.288 + M) on BQ#2 s6 ahead of research's table.
- 16:14Z lock; T19 run in progress.
- 16:55Z lock; T19 run in progress.
- 17:32Z T19 row 1: own worst-case gate run BQ#2 s6 (draw 1): 16/16 errs 0, 64/52/75, lapcheck CLEAN, 8756 chain arcs = research's. Awaiting research's table.
- 17:35Z lock; T19 draw-2 run in progress.
- 17:35Z T19 row 1 CONFIRMED exactly vs research 1c3df20c seed-6 row (64/52/75, draw 1). REPORT row added. Draw 2 running.
- 18:15Z lock; T19 draw-2 in progress.
- 18:17Z T20: research 7edc6af6 'live LUT written as constant 0 (FASM-writer defect)' REFUTED: both LUT2 inputs on A1 (X_ORIG_PORT_A1 'I1 I0', GND-driven), INIT 4'h4 -> constant 0 in the netlist; bits (own read-back) INIT 0 = correct; fasm_equiv false positive.
- 18:55Z lock; T19 draw-2 in progress.
- 18:57Z T21 started: research ca6756ba ipow x = 0.225. Board latencies own-extracted = research's 17/17, results = a^b mod 2^32. Own min/max sims running. (Research README repeats the T20-refuted 'live LUT'.)
- 19:15Z T19 row 2: worst-case gate BQ#2 s6 draw 2 PASS 16/16, 64/52/75, lapcheck CLEAN.
- 19:33Z T21 CONFIRMED: own ipow min/max = research's logs, results = board, x 0.226 median / 0.225 LS.
- 19:33Z T22: research d9b5dc8a isprime GND-buffer classification CONFIRMED (JSON GND buffers -> 0; own read-back INIT 0).
- 19:36Z lock.
- 20:16Z lock.
- 20:16Z T19: own route of BQ#2 seed 13 + worst-case gate started (route_wc.sh), second route for the gate.
- 20:56Z lock.
- 20:57Z T19 row 3: own BQ#2 s13 route md5s = research's (f3cacada/2634727b); sim running. T21 isprime (research 6665dad1): board 25/25 = own extraction; (143,0) 'did not complete' is a restart-truncated log; own min/max running.
- 21:36Z lock.
- 21:59Z T19 row 3 CONFIRMED: own BQ#2 s13 worst-case gate 16/16, 58/46/68 = TSV, lapcheck CLEAN.
- 22:07Z T21 isprime CONFIRMED: own min/max = research's logs, x 0.222; (143,0) completes in own run.
- 22:17Z lock.
- 22:17Z prep: own board tables for collatz (29 vectors) and collatz64 (27) extracted (t21/*_board_own.txt) ahead of research's item-2 claims.
- 22:57Z lock.
- 22:57Z T21 collatz (research 18a33cc6): board 29/29 (48,18 min over logs 103); own min/max running.
- 23:37Z lock.
- 23:46Z lock; container restart ~23:40 killed the collatz SLOW_MAX run (FAST_MIN done); relaunched.
- 00:09Z lock; second container restart (~00:05) killed collatz SLOW_MAX again; relaunched with restart-tolerant chunked runner t21/run_kernel_resume.sh.
- 00:49Z lock; collatz SLOW_MAX chunk 8/8 running. Research started items 3 (R5 x0.9 shrink) and 4 (other kernels' routes): no results yet.
- 00:50Z T23: research item-3 candidate R5s90 = ceil(0.9 R5) on all 220 sizes, 19 moved: CONFIRMED (file). Gate pending.
- 00:53Z T21 collatz CONFIRMED: own min/max = research's on 29/29, x 0.222.
- 01:29Z lock.
- 01:36Z T24: H_RUNT rig (BQ item 2) CONFIRMED pre-board: rebuild reproduces, bits = FASM, 128 cell functions on physical pins correct in bits, predictions reproduced on 128 rows by own JSON walk, runt_tb PASS/inject FAIL, judge reviewed.
- 02:10Z lock.
- 02:11Z T20 resolved (research withdrew the ipow 'FASM-writer defect' in 5e5b9963). T25: item-4 ipow 12/12 table UNVERIFIED (no md5s/commands committed).
- 02:50Z lock.
- 03:30Z lock.
- 03:30Z T25: collatz T3 and xorshift T3 item-4 rows (bff63c38, 3d5c5012), same unverifiable record shape.
- 04:10Z lock.
- 04:12Z T25: own reconstruction of item-4 collatz T3 seed 1 started (fusion_bench --mlir fixtures/collatz --sizes T3 --route --nextpnr-seeds 1, BD_DSP=1; then soak_fid fasm --gate at max/min/worst with own xray SDF + own chain list).
- 04:38Z T25 row 3: own reconstruction collatz T3 s1 passes max/min/worst; tighten 6 rule-D screens as stated.
- 04:50Z lock.
- 05:31Z lock.
- 05:32Z T19: research 367580db BQ#3 worst case 8/8 (board list item 3 now BQ#3); own seed-4 worst-case run started on my T18 route.
- 06:11Z lock.
- 06:51Z lock.
- 06:52Z T23 row 3: R5s75 = ceil(0.75 R5) on all 220, 52 moved (file only).
- 06:58Z T19 row 4: BQ#3 s4 worst case reproduced exactly (58/46/67, lapcheck CLEAN).
- 07:32Z lock.
- 07:32Z T23 row 4: own s90 seed-6 route + worst-case gate started ahead of research's verdict.
- 08:12Z lock.
- 08:53Z lock.
- 09:05Z T23 row 4: own s90 seed-6 worst case PASS 16/16, lapcheck CLEAN; laps 57/45/67 < R5's 64/52/75 on the same seed (route-dependent).
- 09:34Z lock.
- 09:34Z T25 row 4: collatz64 T4 item-4 rows (e0b47038), same record shape.
- 10:14Z lock.
- 10:14Z research e574b300 (soak_fid: constant-driven port bits bind to the bits netlist's GND/VCC): reviewed, a harness fix; note: those 31 isprime result bits are then read from the decoded netlist's constant net, not from a driver the bits route to the port -- the routed JSON's constness is trusted for them. No verdict row (no result claim).
- 10:55Z lock.
- 11:35Z lock.
- 11:35Z T23 row 2: research e031b13f s90 8/8 / paired 1.00 CONFIRMED (seed 6 = my pre-registered run exactly; ratios recomputed).
- 12:15Z lock.
- 12:16Z T23 row 5: own s75 seed-6 route + worst case started (pre-registered, ahead of research).
- 12:56Z lock.
- 12:56Z T23 row 6: xorshift s75 candidate OVERSTATED as a shrink (18 of 31 moves are 0->1 by the never-below-1 clamp). T25 row 5: item 4 '60/60' noted, same record shape.
- 13:05Z lock; restart ~13:00 left the s75 run alive (vec 7/16); watchers re-armed.
- 13:45Z lock.
- 13:46Z T23 rows 7-8: research fixed the 0->1 clamp (d59e4d0e; regenerated file = pure shrink); xorshift s75 1.13x UNVERIFIED (no latencies committed).
- 13:58Z T23 row 5: own s75 seed-6 worst case PASS 16/16, 66/53/77, lapcheck CLEAN (pre-registered: sdf d6887667 / xray 2e8c528a).
- 14:26Z lock.
- 14:26Z T23 row 9: xorshift x0.5 / x0 size files confirmed; x0.5 12/12 / 1.46x unverifiable as committed; research's own negative-control plan noted.
- 14:27Z T23 row 10: own pre-registered negative control xorshift x0 seed 1 started.
- 15:06Z lock.
- 15:08Z T23 rows 10-11: own xorshift x0 seed 1: nominal routed GLS FAIL (timeout vec 0); research reports x0.25 fails the worst case (only); s375 file confirmed.
- 15:47Z lock.
- 16:27Z lock.
- 16:27Z T23 row 10: own x0 seed 1 full stack SLOW_MAX FAIL (timeout vec 0).
- 17:07Z lock.
- 17:08Z T23 row 12: xorshift item-3 bracket (x0.5 holds, x0.375/x0.25 fail) UNVERIFIED as committed; x0.25 FAST_MIN also fails on seed 3 (the 16:05 'not either uniform corner' was seed 1 only).
- 17:48Z lock.
- 17:49Z owner bdc07ece on claude/audit: PROGRAM now allows <= 2 subagents at a time (no git in subagents), max effort. Rebased onto it.
- 17:49Z T23 row 13: own xorshift T3 vs T3s50 seed-1 pair started (to check 1.44x and the passes on an own route).
- 18:28Z T23 row 10: x0 FAST_MIN gave no verdict within the 7000 s wall limit (no PASS).
- 18:28Z lock.
- 18:29Z T23 row 13: own xorshift T3 vs x0.5 seed 1: both pass all three configs; speedup 1.46-1.47 (inside research's range).
- 19:09Z lock.
- 19:09Z T23 row 14: research's gcd s75 8/8 / 1.074x CONFIRMED (seed 6 = my pre-registered run exactly; pairing recomputed). Collatz x0.5 recorded FAIL by research (98a94070); corner_sdf/corner_audit drafts not claims.
- 19:49Z lock.
- 20:20Z T23 row 10 done: x0 control fails/hangs in every configuration (nominal GLS, SLOW_MAX FAIL; FAST_MIN and worst no verdict in 7000 s).
- 20:30Z lock.
- 20:31Z T23 row 15: research's per-cell corner tools + collatz per-cell candidate noted UNVERIFIED (tool validation not reproduced; candidate not judged).
- 21:11Z lock.
- 21:11Z research a06615fa (xorshift operator-only x0.25 seed 1: corners pass, worst fails) and e8fc708b (ipow per-cell candidate 332 -> 251, not judged): negative result / candidate, no check needed; T23 row 12's nuance (worst case is the most sensitive corner, FAST_MIN also failed x0.25 seed 3) stands.
- 21:52Z lock.
- 21:52Z T23 row 16: per-cell candidate link totals confirmed (files only).
- 22:33Z lock.
- 22:33Z T23 row 17: own collatz T3 vs T3cs seed-1 pair started (research 166877ef claims 12/12 at 1.16x).
- 23:14Z lock.
- 23:22Z T23 row 17: own collatz T3 vs T3cs seed 1: both pass all three; speedup 1.09-1.12 (research mean 1.16, range 1.09-1.27).
- 23:54Z lock.
- 23:55Z T23 row 18: ipow per-cell and xorshift operator-only x0.5 (small gains) noted UNVERIFIED.
- 00:34Z lock.
- 00:46Z lock (after container restart).
- 01:26Z lock.
- 01:27Z T23 row 19: collatz per-cell 8 routes 24/24 noted.
- 02:07Z lock.
- 02:07Z T23 row 20: collatz64 x0.75 12/12 at 1.17x noted UNVERIFIED.
- 02:47Z lock.
- 03:28Z lock.
- 03:28Z T23 row 21 noted.
- 04:08Z lock.
- 04:48Z lock.
- 04:49Z T23 row 22 noted.
- 05:17Z lock (after restart).
- 05:57Z lock.
- 06:37Z lock.
- 06:38Z T23 row 23: item-3 per-kernel summary mapped to audit status.
- 07:18Z lock.
- 07:19Z T26: formal A resumed; STATUS.md claims SpecRunt 'corrected' (T9) and SpecMono, neither committed -> OVERSTATED (premature).
- 07:59Z lock.
- 08:06Z T26: formal 5a9f9237 built (10 modules rc=0) + axiom audit clean (436 constants); H_RUNT fix resolves T9 (own T9 file no longer compiles; runt_nonlut_iff; no zero-arc LUT pin on target). SpecMono confirmed. New B/C/A modules' content next.
- 08:53Z T27: B's S3 cell layer builds clean (66 modules, 172 constants 0 bad); CElemPS 361 rows confirmed; view theorems generic until CElemViewPS/LatchViewPS instances land.
- 09:19Z lock.
- 09:43Z T27 row 4: CElemViewPS (361) and ArbViewPS (9) instances build clean, axioms OK.
- 10:00Z lock.
- 10:06Z T28: C's k84b counterexample to NetCorrectSeq (g=1, κ=0.84) CONFIRMED by own transport + Env/SeqEnv/ArbOK/Correct checkers.
- 10:40Z lock.
- 11:21Z lock; building C's CexPS refutation (e9780623).
- 12:01Z lock.
- 12:28Z T28 row 5: C's Lean refutation CexPS.not_netCorrectSeq (g=1, κ=21/25) builds (154 modules) with standard axioms; statement = frozen NetCorrectSeq on THE target (Spec/NetPS unchanged).
- 12:42Z lock.
- 13:22Z lock; building CexPS72 + B's cell modules (d2494073).
- 14:02Z lock.
- 14:43Z lock.
- 15:24Z lock.
- 15:24Z T28 row 6: CexPS72 Lean refutation at κ=18/25 (T>=62) builds, standard axioms.
- 16:04Z lock.
- 16:44Z lock.
- 16:58Z T27 row 5: B's full S3 cell layer (latches 4185, mux joins 42, grants, acks) builds, axioms clean; all 4597 storage gates covered.
- 17:25Z lock; rebuilding CexPS for A's FrontierPS.
- 17:25Z T23 row 24: s75ff worst case 8/8, pairing 1.132 recomputed; seed 10 NOT_EQUIVALENT classified by inspection only.
- 18:05Z lock.
- 18:10Z T28 row 7: A's FrontierPS.not_seq_above (g>=1, κ>=21/25) and not_seq_above72 confirmed (build, axioms).
- 18:12Z lock (after restart).
- 18:53Z lock.
- 19:35Z lock.
- 20:15Z lock.
- 20:16Z T30: A's roundtrip_sel (selects re-encoded, leftovers 9017) noted; build pending (needs RTPS rebuild, disk).
- 20:32Z T30: roundtrip_sel build abandoned (RTPS needs > 2 GB disk; guard stopped at 640 MB); UNVERIFIED.
- 20:55Z lock.
- 21:36Z lock.
- 22:16Z lock.
- 22:56Z lock.
- 23:36Z lock.
- 00:16Z lock.
- 00:17Z T31: research ce_return screen (169 routes) noted UNVERIFIED; contrasted with formal's mixed-corner C-element runt (T28).
- 00:19Z lock (after restart).
- 00:59Z lock.
- 01:39Z lock.
- 02:19Z lock.
- 02:59Z lock.
- 03:40Z lock.
- 03:40Z T32: board list item 3 now s75ff (#5); own seed-6 route + worst case started.
- 04:20Z lock.
- 04:56Z T32 row 1: board build s75ff seed 6 reproduced (sdf 39d30709), worst case 16/16 67/54/78 = TSV, lapcheck CLEAN; corners running.
- 05:00Z lock.
- 05:40Z lock.
- 06:20Z lock.
- 2026-11-07T06:35:47Z T32: FAST_MIN s75ff seed 6 killed by container restart after vec 0-8 (vec 6 = 95 laps, errs 0, matches research); resumed vec 9-15 in the same work dir.
- 2026-11-07T06:39:23Z T33 started: own route BQ#1 seed 6 (research claims sdf 753059c0, xray 140e2572, worst case 16/16 30/24/34) + combined worst case (audit/t33/route_wc_bq1.sh). T34 (subagent, no git): own bench-route return-path delay for research 1c998e95 ufork0 claim, isprime seed 25.
- 2026-11-07T06:45:23Z T34 done: research 1c998e95 isprime 25 FAST_MIN ufork0 loop/return/margin 397/2962/+2565 reproduced exactly with own route + own path walk; other rows UNVERIFIED (findings/T34.md).
- 2026-11-07T07:02:37Z T32 done: s75ff seed 6 FAST_MIN 16/16 errs 0, vec 6 = 95 laps (matches research), lapcheck CLEAN; board candidate #5 CONFIRMED at all three corners on the board seed. T33 worst case now running.
- 2026-11-07T07:23:54Z T35: formal A f446facf k72w20 dump checked with own H_RUNT(w) checker: GateOKRunt 20 behaviour, Env/SeqEnv/ArbOK T>=61, no out0 -> NetCorrectSeqRunt 20 false at g=1, kappa 18/25 (simulation; Lean pending). Owner notified.
- 2026-11-07T07:40:26Z T33 done: BQ#1 seed 6 combined worst case reproduced exactly (16/16, 30/24/34, lapcheck CLEAN).
- 2026-11-07T07:42:18Z T35 row 4: own check of w=25 dump (generated with formal's simrunt) CONFIRMS the counterexample for every w <= 25; w=26 run violates lag bound on 4 LUT pins (not a behaviour).
- 2026-11-07T08:08:44Z T36 started: building formal B RaceCertPS (63129f39) in own worktree; audit file lean/T36/AuditT36.lean (axioms, mutation kappa 0.42). Formal A CexRunt72 Lean (1e1c7c85/12b9d156) present but not yet claimed.
- 2026-11-07T08:10:08Z T36 done: RaceCertPS builds, standard axioms, statements as claimed, mutations (42/100, 44/100) fail; integer margin holds to 0.42, fails at 0.44.
- 2026-11-07T08:41:49Z CexRunt72 build (formal 2ad639a8) one module at a time: 89 modules rc=0 (L000-074, EncR, RBase, Ch, X000-010, X peak 6.6 GB) before a container restart; resumed.
- 2026-11-07T09:24:48Z T37: C's k44w20 (headline H_RUNT(20) at kappa 11/25) confirmed by own checker + env checker; CexRunt44 Lean build running (CexRunt72 build stopped at X032, superseded).
- 2026-11-07T10:06:07Z T37 rows 6-8: guard-axis g16w20 (g=8/5, kappa 0) confirmed by own checker (now g-general) + env checker; Lean CexRuntG16 to build.
- 2026-11-07T11:00:24Z T37 row 5: CexRunt44 + FrontierRunt Lean CONFIRMED (156 modules, standard axioms): headline NetCorrectSeqRunt w (w<=20) false for every g>=1, kappa>=11/25, T>=123.
- 2026-11-07T11:01:13Z queued build42 (C CexR44+AllR, CexRg16; B RaceAllPS/CertRowsPS/RaceAllPS2/CertArbPS/ArbServer) after build40/41. Deleted superseded CexRunt72 oleans (disk).
- 2026-11-07T11:43:43Z T38: build40 (15 modules: B certificates, target_b_switch_041; C Stretch/Smax/Periodic) build + axioms CONFIRMED (703 constants).
- 2026-11-07T12:41:35Z container restart: build41 (CexRuntG16 at 6dfd8b6f) had 149 modules rc=0 through X070; resumed without re-checkout (build41_resume.sh); build42 waiter relaunched.
- 2026-11-07T12:53:56Z T37 row 8: CexRuntG16 + FrontierRunt Lean CONFIRMED (guard axis g >= 8/5, kappa >= 0, w <= 20).
- 2026-11-07T13:23:20Z build42 attempt 1 OOM (alphabetical order put CexR44.AllR first; lake built X chunks in parallel, X019 killed). Restarted with data/bases/X chunks first, one module at a time (build42.sh fixed; attempt-1 log kept).
- 2026-11-07T14:02:36Z T37 row 9: C CexR44 AllR (every reset >= 400 ns, plain + H_RUNT(20), kappa 11/25) Lean CONFIRMED.
- 2026-11-07T16:02:53Z T37 row 10: C CexRg16 AllR (g=8/5, kappa 0, every reset >= 400 ns) Lean CONFIRMED.
- 2026-11-07T16:47:19Z build42 done (491 MOD lines rc=0: CexR44, CexRg16, B RaceAllPS/CertRowsPS/RaceAllPS2/CertArbPS/ArbServer). Axiom audit of 177 B modules running.
- 2026-11-07T16:50:10Z T38 rows 5-8: B's 158 race rows (RaceAllPS/2) + ArbServerPS build/axioms/statements CONFIRMED.
- 2026-11-07T16:53:02Z build43 launched at formal 234e1135 (A: CexRunt44/G16 AnyR, CexRuntD60 w=40 kappa 15/25, FrontierRunt40, FrontierRuntR; B: BigCertPS, RaceAllTarget 181 rows, CertArbPS2-4, ArbOneAck*, LatchHold*). Note: deleting .lake/build/ir marks modules out of date (lake rebuilds); not doing that again.
- 2026-11-07T17:27:57Z build43 attempt 1 killed (deleted IR -> lake rebuilt CexRunt44 chunks in parallel, 3 OOM exits 137). Relaunched with CexPS72.KBase, CexRunt44 and CexRuntG16 chunks first, one at a time.
- 2026-11-07T18:14:02Z disk: removed audited CexPS (kappa 0.84) and C's CexR44 olean dirs (nothing in the queue imports them; FrontierPS/CexR44 would need a rebuild to re-audit).
- 2026-11-07T21:35:54Z T39: FrontierRuntR (every R >= 400 ns; w<=20 kappa>=0.44; g>=1.6; w<=40 kappa>=0.6) Lean CONFIRMED; k60w40 witness checked by own checker with explicit arc delays.
- 2026-11-07T22:14:51Z disk: deleted CexPS72 X/Wit/Refute oleans (only FrontierPS imports them; CexPS72.KBase + L kept, used by every CexRunt*).
- 2026-11-07T22:15:21Z disk: deleted 1.8 GB of yosys build object files (*.o) under /root/audit-tc/openxc7-src/yosys; the installed toolchain (/root/audit-tc/openxc7/bin) is separate and unchanged.
- 2026-11-07T22:55:54Z T40 started (subagent, no git, /root/t40 + git-free research copy at dc03fbcc): BOARD-QUEUE #6 xorshift x0.5 bench -- own seed-1 builds (sdf c5b8ca02 / e3024283) + worst-case full-stack run with own oracle.
- 2026-11-07T23:28:59Z build43 done (965 MOD rc=0 incl. rebuilt CexRunt44/G16 chunks, CexRuntD60, FrontierRuntR, B BigCertPS/RaceAllTarget/CertArbPS2-4/ArbOneAck*/LatchHold*); axiom audit of 496 B modules running.
- 2026-11-07T23:43:21Z T40 done: BOARD-QUEUE #6 xorshift x0.5 seed 1 CONFIRMED (sdf md5s, worst 17/17 own oracle, 3.784/round exact, SLOW_MAX exact).
- 2026-11-08T00:46:10Z T38 rows 9-12: build43 B modules (496) axioms clean (3069 constants); RaceAllTarget 181 rows CONFIRMED.
- 2026-11-08T00:46:33Z build44 launched at formal 86a9ffa0 (B latch holds, 670 latches, data pin; binding latch kappa <= 0.440 claimed).
- 2026-11-08T00:47:04Z T41 started (subagent, no git, /root/t41): research 9bd25f84/4cdc975e isprime env-turnaround A/B (isprime_b seed 30 FAST_MIN: D=0 FAIL, D=15 FAIL, D=20 PASS).
- 2026-11-08T00:55:31Z T40 note: research 0709b5a6 moves #6 board commands to 83.3 MHz (harness latency register mis-captures at 100 MHz SLOW_MAX on one route); T40 sim verdicts unchanged; August-board effect open.
- 2026-11-08T01:38:02Z container restart: build44 survived (setsid); T41 subagent's D=0 soak killed, subagent resumed with setsid instructions.
- 2026-11-08T02:56:17Z build44 done (521 B latch modules rc=0 at 86a9ffa0); axiom audit running.
- 2026-11-08T03:23:55Z T41 done: isprime envd A/B CONFIRMED at D=0/15 FAIL, D=20 PASS (own route, own oracle); 'only turnaround' PLAUSIBLE.
- 2026-11-08T04:13:08Z T38 rows 13-17: B latch holds (670) build/axioms/statement CONFIRMED; kappa bounds recomputed (0.440/0.421 binding, min 0.376).
- 2026-11-08T04:14:57Z disk: deleted lib+ir of audited CexRunt44/G16/D60 and CexRg16 (FrontierRunt* would need a rebuild to re-audit). T30 retry: build45 (RTPS + RTPSSel, roundtrip_sel) at 86a9ffa0 (FormalWit unchanged since 0506f776), 3.6 GB free.
- 2026-11-08T04:19:01Z build45: lake builds RTPS data chunks in parallel (4 procs, ~3 GB RAM, fine); disk watchdog (stop below 250 MB) added.
- 2026-11-08T04:56:05Z disk: deleted lib+ir of Formal/Net/FasmDesign (4.1 GB; older gcd_hw design audits; not imported by RTPS/NetPS/CexRunt*/B's cells -- a rebuild is needed to re-audit those old modules).
- 2026-11-08T08:03:45Z T30 CONFIRMED: roundtrip_sel builds (436 modules), standard axioms, statement as claimed, 9017 leftovers.
- 2026-11-08T08:04:17Z build46 launched at formal 5a2a67e1 (C OccNet/OccNetDec/TimedOcc/TimedOccX/TimedBridge; A NodeMerge/Lut/Pin -- H_DECODE pip endpoints vs prjxray tileconn, generic checker).
- 2026-11-08T08:05:31Z T42: build46 (8 modules) build + axioms CONFIRMED; NodeMerge generic, no target instance yet.
- 2026-11-08T08:20:41Z T42 row 6: C TimedOccRT + TimedOccX (f089a5bb) build + axioms CONFIRMED.
- 2026-11-08T08:49:13Z T43: NodeMerge instance -- trusted DB contained in prjxray-db (own export + own check, controls caught); PipOK parse exact; Lean build in progress.
- 2026-11-08T08:50:06Z T44: own 5FF/5FFMUX scan -- THE target and audited board candidates unaffected by research's nextpnr 5FF gap.
- 2026-11-08T10:46:45Z disk: deleted lib+ir of Formal/Target/Net (old gcd_hw netlist; imported only by TargetLink, FormalWit/RT, V9V4c -- all older audits) and ir of FormalWit/RTPS (T30 done; a rebuild needed to re-audit). 5.2 GB free for NM.
- 2026-11-08T12:07:07Z build48: NM X000-X004 OOM-killed (13.8 GB) at 22cfe0df; formal head rewrote all 75 X files; build49 relaunched at head (lake skips unchanged DB/C/S/L/K).
- 2026-11-08T12:43:27Z container restart killed build49 at X014 (175 rc=0, X chunks now ~3.9 GB); resumed at a24381ad without re-checkout.
- 2026-11-08T14:50:12Z T43 done: NodeMerge on THE target CONFIRMED (build, axioms, statements; all trusted tables independently checked against prjxray-db).
- 2026-11-08T14:51:10Z T45/T46 started (2 subagents, no git, git-free research copies at 61c532db): BOARD-QUEUE #7 collatz64 x0.75 (sdf 412bd505) and #8 ipow x0.75 (sdf 95a362ff) -- own builds + worst-case full stack + own oracles.
- 2026-11-08T15:11:18Z T46 done: BOARD-QUEUE #8 ipow x0.75 seed 1 CONFIRMED (sdf md5s, EQUIVALENT, worst 17/17 own oracle, cyc31 298 exact).
- 2026-11-08T15:16:53Z T45 done: BOARD-QUEUE #7 collatz64 x0.75 seed 1 CONFIRMED (sdf md5s, EQUIVALENT, worst 14/14 own oracle, cyc350 3778 exact).
- 2026-11-08T15:25:22Z T47: B's kappa 0.40 candidate (full-width pair) CONFIRMED by own runt + env checkers (simulation). Owner notified.
- 2026-11-08T16:52:25Z build50 launched at formal 5ffee5a7: B's CexX16 (Lean refutation of the headline at g=1, kappa 10/25, T >= 132). Also B d8ea3f0f: X16Y21 race fails on 16/60 pairs at 0.40, 0/60 at 0.35 (simulation; not re-run).
- 2026-11-08T18:50:46Z T47 row 4: CexX16 Lean refutation at g=1, kappa 10/25 CONFIRMED (156 modules, standard axioms).
- 2026-11-08T18:52:28Z T47 row 6: B's sub-0.40 livelock (kappa 0.36-0.37) noted UNVERIFIED (no dump, no claim).
- 2026-11-08T19:33:12Z T48 started (subagent, no git, git-free research cb6a85b6): BOARD-QUEUE #9 collatz per-cell bench (sdf 1ab39716 / 6134880a). B 0e7b1a57 corrects its reading: the 0.40 race is not B's row race for that node (pin 0 vs feedback) -- consistent with T47's note.
- 2026-11-08T19:55:32Z T48 done: BOARD-QUEUE #9 collatz per-cell seed 1 CONFIRMED.
- 2026-11-08T20:53:04Z research 4087ca57: fasm_equiv now folds constant-INIT LUT drivers on DSP data pins (as other pins already); read the diff -- a LUT with all-0/all-1 INIT is that constant, their negative control fails as it must. My T45/T46/T48 EQUIVALENT verdicts ran on the earlier, stricter checker (61c532db / cb6a85b6), so they are unaffected.
- 2026-11-08T21:37:42Z T49: H_RUNT rig bit = committed FASM (own read-back + fasm2frames, identical frames); 5FF scan clean.
- 2026-11-09T09:42:31Z T50 started: C's reset_quiet_PS (06e25398, THE target's 3,224-node reset island) -- build51 at formal head; planned independent check: every member holds valR during reset in own-checked behaviours (k44w20, k40w20, k72w20 dumps).
- 2026-11-09T10:00:27Z T50 done: reset_quiet_PS CONFIRMED (build, axioms, statement; all 3,224 members match valR in 4 own-checked behaviours; non-vacuous).
- 2026-11-09T10:32:41Z T51: uselect1_ps + generic modules (49) CONFIRMED; own evaluation of decoded uselect1 gates matches |e0-e1| on 300 pairs.
- 2026-11-09T11:14:53Z T52: uselect1_timed CONFIRMED as stated; 8815 ps reproduced by own longest-path; note: stated over DecodedPS.net, not circuit (composition gap).
- 2026-11-09T12:35:26Z formal 539b0d14 batch (4 generic modules) build + axioms CONFIRMED.
- 2026-11-09T17:19:38Z formal 49d5b3fa batch (3 generic B modules) build + axioms CONFIRMED.
- 2026-11-09T17:58:00Z T53 started (own scripts, no subagent -- owner reports usage near the weekly limit): BOARD-QUEUE #10 collatz BDC_CONST_DATA + per-cell (sdf 3cbe05d8) seed 1 build + worst-case run, research copy c10d82ea.
- 2026-11-09T18:15:30Z T53 done: BOARD-QUEUE #10 collatz const-data seed 1 CONFIRMED (sdf 3cbe05d8, EQUIVALENT, 13/13 own oracle, cyc261 2610 exact).
- 2026-11-09T18:37:40Z T54 started: build56 of C's 17 more datapath units (da84aadb) one unit at a time. Owner commit 0455acf2 sets research's next lead (second latch at handshake couplings) -- no claim yet.
- 2026-11-09T19:36:28Z build56: Ushrsi0 failed (Chk68/70/72/73; peak 7.3 GB with lake's parallel jobs; cause not yet known); serial retry (-j1) queued after build56 (lean/T29/retry56.sh).
- 2026-11-09T20:16:24Z T54 done: 17 datapath units CONFIRMED (build incl. serial Ushrsi0 rebuild, axioms; uaddi0 own evaluation).
- 2026-11-09T21:20:14Z T54 row 6: ushli0_ps build + axioms CONFIRMED (19/20 units).
- 2026-11-10T05:34:18Z T55 started (own scripts): BOARD-QUEUE #11 ipow BDC_CONST_DATA + T9cdd (sdf f0af6ff8) seed 1; note: the board seed decodes NOT_EQUIVALENT per research (benign GND-buffer kind) -- to inspect.
- 2026-11-10T05:50:13Z T55 done: BOARD-QUEUE #11 ipow const-data seed 1 CONFIRMED (sdf, 17/17 own oracle, cyc31 268); NOT_EQUIVALENT is benign by own analysis (GND-buffer LUT shares a live LUT; bits give GND).
- 2026-11-10T07:39:30Z formal b3bf2fb8 batch (4 modules incl. A's PlanPS) build + axioms CONFIRMED. Research b4a59904: second-latch p8mo fails on the bench top (their own finding).

## 2026-11-10T08:18:08Z T56
PlanRPS (A 154c44cd) built at 464838c1, axioms clean. Conditional on StepHypR; StepHypR false at kappa 0.44 / g 8/5 by CexR44/CexRg16. Non-vacuity at small kappa UNVERIFIED. REPORT row added.

## 2026-11-10T08:18:49Z T56 rows 7-8
A 9cd05ce7 NetCorrectSeqOn/the_on_of_stepR_all rebuilt at c9a545d7, axioms clean, conditional. Refutations cover Q containing the cex pair only; (12,18) open.

## 2026-11-10T08:22:05Z T57
C AO layer (14 modules) and Ucmpi2T/3T built at c9a545d7; axioms clean; toy non-vacuity; D 1871/1562 reproduced by own script. Generic, no target instance.

## 2026-11-10T09:03:22Z T58
uori4 (20th unit) confirmed incl. own eval; 7 timed units + D reproduced; AO Unroll* build; PlanRPS doc now conditional (T56 resolved). Next: CexQ36/Frontier36 build (A CHECKED 5d1e710a).

## 2026-11-10T09:04:34Z build65
CexQ36 + Frontier36 build started (one module at a time, formal 066ee0ee), script lean/T29/build65.sh.

## 2026-11-10T09:34:26Z progress
build65 at CexQ36.X004 (82 rc=0, none failed, peak 6.5 GB). New formal: A CertSpec/CertN1/NetCorrectSeqOnN, B StartBound (to audit after build).

## 2026-11-10T10:56:02Z T60 start
BQ#12 (xorshift x0.5 + second latch, research 8161a5d9) own build started at research 0a557234 (t60/build.sh).

## 2026-11-10T10:57:46Z T60
BQ#12 own build: knobs took effect (olink 1), sdf 1e51be7e = gated route. Worst-case and SLOW_MAX GLS at 83.3 MHz running (t60/run_worst.sh).

## 2026-11-10T11:21:31Z T60
p8 worst case at 83.3 MHz: oracle 17/17, EQUIVALENT, 2.4762 cyc/round. SLOW_MAX still running; x0.5 base rebuilt for a same-clock ratio (T40 base was at 100 MHz: 3.7837 cyc = 37.8 ns/round vs p8 29.7 ns, 1.27x provisional).

## 2026-11-10T11:42:50Z T60 done
BQ#12 CONFIRMED on board seed: sdf 1e51be7e, worst+SLOW_MAX 17/17 EQUIVALENT at 83.3 MHz, 1.273x same-clock worst case.

## 2026-11-10T12:16:10Z T59
CexQ36 + Frontier36 CONFIRMED (Lean, own build 157 modules): headline false for g>=1, kappa>=9/25, w<=20, every R>=400ns, plain too.

## 2026-11-10T12:17:48Z build66
Large formal batch (e5f31db2) building one module at a time: B SliceNetPS/StartBoundPS/ArcTreePS/CovUpChunk, A CertSpec/CertN1, C AO TimedUp/Unroll*, TimedOccUp, 4 timed units.

## 2026-11-10T13:08:43Z T61
Batch at e5f31db2: 328 modules rc=0, 205 theorems axiom-clean; D of uaddi0/uori2/uori3/uselect0 reproduced; CertN1/SliceNetPS conditional bridges.

## 2026-11-10T13:11:22Z T62 (partial)
C reset_quiet_all: own M2 4636 and A2 19832 reproduced exactly (t62); B 33002 too (T61 row 2 upgraded). build67 (RIslBnd, ~250 modules) running.

## 2026-11-10T15:12:00Z T62
reset_quiet_all CONFIRMED (313 modules, axioms, A2/M2 own). Next: C 52911a5a..825a6cce (liveUX, UnrollClaimU, timed ushrsi0).

## 2026-11-10T15:22:57Z T63
Formal paused by owner (formal PROGRAM 9bcd7122); audit PROGRAM unchanged, continuing. Last formal commits audited (T63). Formal backlog now empty.

## 2026-11-10T15:26:58Z T59 row 5
CexQ36 source dump re-checked with own runt checker (0 mismatches to 1.2us, neg control 3); checker gained AUDIT_TMAX.

## 2026-11-10T16:07:06Z T60 row 6
100 MHz SLOW_MAX on p8: 8/17, every wrong result = one flipped op0 bit (28, once 29), kernel correct: harness operand path CONFIRMED (sim).

## 2026-11-10T16:08:06Z T60 row 7 started
Spot check of bench route seed 3 (p8mo + x0.5 base, worst case, 83.3 MHz): t60/chain_s3.sh.

## 2026-11-10T16:49:29Z T60 row 7
Seed-3 spot check: p8mo 17/17, base 17/17, 1.248x (in 1.18-1.36). Base seed-3 decode DRIVER DIFFERS (69 CARRY4 CO2 SDF sources, ?-named) noted.

## 2026-11-10T17:39:55Z REPORT layout
Moved this session's CONFIRMED rows (T57, T58, T60-T63) out of the REFUTED/OVERSTATED table into CONFIRMED/UNVERIFIED (they had been inserted at the wrong header); T59 (headline refuted at kappa>=0.36) and T56 stay at the top.

## 2026-11-10T21:40:44Z note
research f12c7570: collatz64 BDC_CONST_DATA + per-cell (T4cd), soak top 24/24 on 8 routes, 1.23-1.24x over T4; bench top next. Not yet a board item; audit when it is (as #10/#11).

## 2026-11-10T23:01:06Z note
formal B session close 49792162: its Lean list (CornerSlice, SliceReads, SliceNet, SliceNetPS, StartBound(PS), ArcTree(PS), CovUpChunk) matches what T51/T61 confirmed; "no hypothesis on the STATUS list was discharged today" agrees with the audit (bridges conditional). Slice covers (12,18)/(8,12)/(17,5) are untrusted Python, not audited.

## 2026-11-11T01:40:09Z note
research cc95dc0e/01754319: board items (collatz cd = audit T53, ipow cd = audit T55) ON HOLD -- corner_audit sizes shorten mux-select links; collatz64 cd failed seed 7 FAST_MIN (hold race). REPORT rows annotated: audit confirmation was board-seed worst case only. Will audit the select-safe re-gates (T4cdb/T3cdb/T9cde) when posted.

## 2026-11-11T02:21:15Z T64
Hold scope OVERSTATED: uniform-scale items #4/#6/#12 (xorshift x0.5, umux1 select 15->8) and #7 (collatz64 x0.75, ulink_n14__1 19->15) shorten select links. Next: FAST_MIN on #12 and #7 board seeds.

## 2026-11-11T02:34:26Z T64 progress
#12 board seed FAST_MIN at 83.3 MHz: EQUIVALENT, oracle 17/17. #7 rebuilt (sdf 412bd505 reproduced); first FAST_MIN sim truncated (disk full, vvp syntax error), rerunning alone after cleanup.

## 2026-11-11T02:49:27Z T64 row 4
#7 board seed FAST_MIN: sdf 412bd505 reproduced, EQUIVALENT, oracle 14/14. Both exposed board seeds pass FAST_MIN.

## 2026-11-11T04:50:20Z STOP (owner pause, audit PROGRAM 08340010)
Stopped on the owner's pause until 2026-11-12 00:00 UTC. No builds or simulations running; no subagents.
Where this session stopped: findings T56-T64 committed (headline refuted for g >= 1, kappa >= 9/25, T59, witness
re-checked by own checker; reset_quiet_all, 20/20 datapath units, 16/20 timed units confirmed; formal backlog empty
at its pause; BQ#12 confirmed on two routes; T64: research's select-link hold is narrower than its reasoning, but #7
and #12 board seeds pass FAST_MIN).
Next steps for the next session: (1) audit research's select-safe re-gates (collatz64 T4cdb, collatz T3cdb, ipow T9cde)
when posted, incl. whether T3cdb's 5 shortened SDELAYs are on non-select pipes in collatz's kernel; (2) FAST_MIN on
other routes of the uniform-scale items (#4/#6/#7/#12) if the owner wants T64 pursued; (3) the 4 remaining timed
datapath units if formal resumes (parked in Wip/TimedShift, unchecked).
Lock released.

## Session 2026-11-12T02:51:06Z
Pause over (audit PROGRAM 2e82cf24). Formal idle since 8fd62f82 (2026-11-10 23:22, paused). Research new: 01754319..4c977781 (select-safe re-gates: collatz64 item 12, collatz item 9 1.18x; ipow item 10 withdrawn; corner_audit --shrink-selects). Plan: audit the re-gates (BOARD-QUEUE first).

### progress 02:54 T65
Research re-gates: own select-path trace -- T3cdb/T4cdb select-safe (incl. UACK; controls flagged), T64 open point resolved; rule gap: control-merge delay feeding the select shortened (T3cdb merge0 11->5, T4cdb merge1 5->3), hazard UNVERIFIED. All paired ratios reproduce; on the board seed item 12 is 0.96-1.00x of item 6 (BQ "1.03-1.05x" is the 8-route mean). Builds of both board seeds running (toolchain restored, fingerprint OK).

### progress 03:01 T65
Own builds at research 4c977781: item 9 collatz T3cdb seed 1 sdf **a7882dfa** reproduced (flag in effect; kernel identical to the one traced, header aside); item 12 collatz64 T4cdb seed 1 sdf **b883dcb5** reproduced. Both decode EQUIVALENT (collatz). Full-stack worst/FAST_MIN/SLOW_MAX at 83.3 MHz running.

### progress 03:14 T65
Item 9 (collatz T3cdb, seed 1, sdf a7882dfa): worst case 13/13 own oracle, cyc261 2896; FAST_MIN 13/13, cyc261 2064 -- both equal research results.tsv exactly; EQUIVALENT. SLOW_MAX and collatz64 runs going.

### progress 03:21 T65
Item 12 (collatz64 T4cdb, seed 1, sdf b883dcb5): worst case EQUIVALENT, 14/14 own oracle, cyc350 3792 = research exact. Started: item 6 (x0.75) seed-7 rebuild + FAST_MIN (the route/corner where T4cd failed; select-unsafe by own trace).

### progress 03:39 T65
Item 9 SLOW_MAX 13/13, cyc261 5854 = research exact: item 9 board seed CONFIRMED at all 3 corners. Item 6 seed-7 rebuild sdf 5220d51a (research records no sdf for that seed), FAST_MIN queued after collatz64 FAST_MIN.

### progress 03:39 T65
Item 12 FAST_MIN 14/14, cyc350 2728 = research exact. Item 6 (x0.75) seed 7 FAST_MIN: EQUIVALENT, 14/14, cyc350 2866 = research s75 seed 7 min exactly (same route). Negative control started: held T4cd seed 7 FAST_MIN (research: FAIL 12/14) -- must fail here too.

### progress 04:08 T65
Item 12 SLOW_MAX 14/14, cyc350 7622 = research exact: item 12 board seed CONFIRMED at 3 corners. NEGATIVE CONTROL held T4cd seed 7 (own build sdf 98809562) FAST_MIN: EQUIVALENT but **12/14**, n=871 -> 306 steps, n=77031 -> 606 -- research's reported failure reproduced exactly; the stack detects the select race. Diagnosis test running (T4cd with ulink_n14__1/SDELAY at 19/2).

### progress 04:11 T66
Research eventgraph (PROGRAM FIRST item): own max-cycle-ratio solver on all 27 committed graphs = their period = trace P to the ps; but the equality is structural (slack >= 0 everywhere and a zero-slack in-arc at every node), so step 1 checks extraction, not the model. Step-3 table recomputed exactly (mean |err| 0.71 ns, 17 runs; p12 miss -5.27; not blind, as research says). Step-4 predictions committed before the pmf measurement. findings/T66.md.

### progress 04:30 T65 done / T67 started
T65 row 10: diagnosis test (T4cd seed 7, n14__1 at 19/2) FAST_MIN 14/14, but re-routed (sdf acc06847), a confound research's test shares. T67: own builds at research 7fa9f0c1 of x0.5 s1 (sdf c5b8ca02 reproduced, own FF/FFMUX scan clean) and pmf s1/s2; period by own latmin difference (256 vs 2048 rounds), no trace tool.

### progress 04:50 T67
Own period method (latmin difference, 256 vs 2048 rounds): x0.5 s1 39.060 ns (research 39.058), pmf s1 29.143 (research 29.144); pmf_1 DRIVER DIFFERS benign by own FASM read. pmf_2 AFF gap CONFIRMED by own scan. Building x50/pmf seeds 3-5 to recompute the 1.344x pairing.

### progress 05:01 T67
x50/pmf seeds 3-5 built: sdf md5s equal research graphs/*/build.txt for x50_4/5 and pmf_3/4/5; x50_3 has none recorded there (own e09793fb = own T60 build of the same route). Period runs in two lanes.

### note 05:11 watch items (research 3579be91)
- research step-4 collatz "cd + BDC_LINK_FASTFALL + merge-output link" (1.13x over cd, measured = predicted) is built on the HELD T3cd sizes (select links shortened; held by research's own rule). Not a board item; if proposed as one, check the sizes against the select rule (t65/seltrace.py).
- ipowfm (x0.75 + fast fall + merge link) is being gated by research/tools/eventgraph/bench_gate.sh; x0.75 shortens select links by uniform scale (T64). Audit when it reaches BOARD-QUEUE.

### progress 05:51 T65 addendum / T67
Item 7 (ipow x0.75) shortens 9 select-path params (own trace); board seed sdf 95a362ff reproduced, FAST_MIN 17/17 cyc31 220 exact. T67 periods (own latmin method): x50 s3 40.594 / s4 39.429; pmf s3 29.545 / s4 32.424 / s5 28.460 -- all = research to the ps-level resolution; x50 s5 still running.

### progress 05:57 T67 done
pmf vs x0.5 pairing reproduced by own builds + own period method: 1.340/1.374/1.216/1.447, mean 1.344 (= research). AFF gap confirmed. REPORT row added.

### progress 05:58 T67
Research gate (bench_gate.sh) oracles = own oracles (47/47). ipowfm_1 FAST_MIN was never judged by research (script syntax error); own ipowfm seeds 1 and 7 building: seed 1 -> FAST_MIN + worst, seed 7 -> own FF scan for the reported BFF gap.

### progress 06:15 T67
ipowfm_7 BFF gap CONFIRMED by own build+scan (CLBLM_R_X9Y30 SLICEM_X0 B). ipowfm_1 (sdf e5000e23 = research) FAST_MIN 17/17, the run research did not judge. Worst case running.

### progress 06:15 T68 (target re-check, formal unchanged at 8fd62f82)
formal/target md5s re-checked from a git archive: gcd_hw bit 594bd861 (sha256 03e82630...), FASM 1a3909f6, fromBit 418f36ae, SDF 6f8b99e6, json ff7c6997; gcd_ps bit aa83c8b7 (sha256 e6bb4aec...) = research/board copy, FASM 2dbf962d -- all = README. Spec.lean last changed 7050f26f (2026-11-01, journaled owner decision 3, audited then). No new formal claims.

### progress 06:31 T67
ipowfm_1 combined worst case 17/17 (own vectors). pmf_1 FAST_MIN (own 17 xorshift vectors) running.

### progress 06:41 T69
New BOARD-QUEUE item 13 (#14, ipowfm, research 16e68a56): route e5000e23 = own; FAST_MIN + worst 17/17; own per-iteration ratio over item 7 1.190 (FAST_MIN) / 1.175 (worst) vs predicted 1.18-1.19. SLOW_MAX queued.

### progress 07:02 T67
pmf seed 1 (sdf 169ce4d6): FAST_MIN / worst / SLOW_MAX all 17/17 (own vectors); worst 1.336x over x0.5, 1.050x over item 11. ipowfm_1 SLOW_MAX running.

### progress 07:17 T69 done
Board item 13 (ipowfm) CONFIRMED on the board seed at 3 corners (own oracle) and ratio 1.175-1.190 over item 7. REPORT row added.

### progress 07:35 T65 row 13
Item 12 T4cdb on bench seed 7 (where T4cd failed) FAST_MIN: 14/14, cyc350 2804 = research exact.

### progress 07:35 T65 stress
Rule-gap probe started: T4cdb with only UCONTROL_MERGE0 6 -> 1 (the merge whose output is the umux0/umux1 select token), bench seed 7, FAST_MIN.

### progress 07:53 T65 row 14
Stress: T4cdb with UCONTROL_MERGE0 6->1, seed 7 FAST_MIN: 14/14 (benign F7 decode). No hazard shown from the merge-delay gap on this route.

### progress 08:08 T65 row 15
Item 4 board seed FAST_MIN 17/17; all uniform-scale board seeds (items 4, 6, 7, 11) + item 13 now pass FAST_MIN in own runs.

### progress 08:09 T70 started
Stress corner no gate runs: FAST_MIN (SDF min) + the M within-die scatter (region 0.02 + wire 0.126, wire mode; gen.py applies scatter on any column), draws 1 and 2, on the select-unsafe board seeds item 7 (95a362ff), item 13 (e5000e23), item 4 (c5b8ca02). t65/run3.sh, t65/lanes70.sh.

### progress 08:49 T70 done
FAST_MIN + M scatter, draws 1-2, items 7/13/4 board seeds: 6/6 PASS 17/17. No positive control for the scatter part.

### progress 08:50 T70b
Positive-control attempt for the FAST_MIN+scatter corner: held T4cd on bench seed 1 (passed plain FAST_MIN in research's gate): plain FAST_MIN, then + M scatter draws 1, 2. Running.

### progress 09:23 T70b done
T4cd seed 1 (sdf 13e5c529): plain FAST_MIN and +scatter draws 1-2 all 14/14 -- no positive control; the stress corner adds no demonstrated sensitivity.

### progress 09:23 T66 row 6
Eventgraph README summary understates the p12 miss (4 seeds +2.1..+5.3 ns, mean 3.6, same sign; "one outlier" in the summary). OVERSTATED (minor wording) row at top of REPORT.

### progress 09:25 T71/T72
T71: collatz colb (T3cdb + fast fall + merge link) seed 1 sdf e20325f3 = research; 3 corners running. T72: BDC_LINK_FASTFALL puts one-hop falls on every bd_mux output delay and every bare select link (item 13: umux0-3, ulink_n17__1), outside research's size-only select rule, while research's failure trace speaks of an early return to zero. Test: T4cdb + fast fall only, seed 7 FAST_MIN.

### progress 09:43 T72 done
T4cdb + fast fall only, seed 7 FAST_MIN: 14/14 (16 fast-fall instances). No hazard from fast fall on select paths shown; documented as a coverage note. colb_1 FAST_MIN 13/13.

### progress 10:03 T71 done
colb seed 1 (sdf e20325f3 = research): 13/13 at 3 corners; 1.124/1.140/1.134 over item 9 on the same route. Pre-audit for a likely board item.

### progress 10:19 T67 row 12
ipowfm_7: NOT EQUIVALENT (unconfigured BFF with loads) but 17/17 -- oracle passes do not clear a route; research's statement confirmed.

### progress 10:19 T73 started
Item 13 extra routes: ipowfm seeds 2, 3 (own builds) FAST_MIN + worst.

### progress 11:07 T73 done
Item 13 seeds 2, 3: sdf = research, FF clean, FAST_MIN + worst 17/17. Own harness bug (shared chain-band file under concurrent worst runs) found, fixed, seed 2 rerun passes.

### progress 11:08 T74
New board item 14 (#15, pmf, research 6a9bfe6e) CONFIRMED on the board route from runs already done (T67): sdf, RFAST 8, 3 corners 17/17, ratio 1.331-1.340 over x0.5 (pred 1.33-1.35), 1.05-1.08 over item 11 (pred ~1.07). x0.5 SLOW_MAX running for the last ratio.

### progress 11:40 T74 done
x0.5 board seed SLOW_MAX 17/17 at 83.3 MHz; pmf/x0.5 SLOW_MAX 1.328. Item 14 ratio 1.328-1.340 at every corner (pred 1.33-1.35).

### progress 11:41 T71 -> item 15
Research listed colb as board item 15 (#16, cb06f432). Pre-audit covers it: CONFIRMED on board route (3 corners, ratio 1.124-1.140 vs predicted 1.13). Next: research 55214521 (gcd event graph) claims.

### progress 11:45 T75 started
Item 14 extra routes: pmf seeds 3, 4 (own builds from T67) FAST_MIN + worst.

### progress 11:56 T66 rows 8-9
Held-out accuracy recomputed on 20/23 builds from journal-stated predictions: -0.60 / 1.38 / 3.13 ns (research -0.71/1.38/3.13). Step 5 (T3 seed 2) being reproduced by own builds.

### progress 12:26 T75 done
pmf seeds 3, 4: FAST_MIN + worst 17/17 (EQUIVALENT).

### progress 12:55 T66 row 9 done
Step 5 reproduced: own T3 seed 2 base 56.571 ns, knobbed 39.382 ns (1.436x; predicted 1.59x, miss 3.7 ns as research says).

### progress 12:56 T77 started
Pre-audit of research's collatz64 c64fm (T4cdb + fast fall + merge link; gate running at research): own seed 1 (3 corners) and seed 3 (reported C5FF gap).

### progress 13:41 T77 done
c64fm seed 1 (own sdf 2c06cd36): 14/14 at 3 corners; 1.199-1.210 over item 12 (research itercost 1.205). Seed 3 C5FF gap confirmed.

### progress 13:41 T78 started
Item 15 (colb) seeds 2, 3: own builds, FF scan, FAST_MIN + worst.

### progress 14:14 T78 done
colb seeds 2, 3: sdf = research, FF clean, FAST_MIN + worst 13/13.

### progress 14:15 T67 row 13
research ffmux_scan.py validated as a gate: 3/3 defect routes exit 1, 4/4 board seeds exit 0, planted deletion caught.

### progress 14:58 T79
ipowfm seed 4 (sdf = research, FF clean) and pmf seed 5 FAST_MIN 17/17. Item 13: 4 routes covered (1 all corners, 2-3 FAST_MIN+worst, 4 FAST_MIN); item 14: 4 routes (1 all corners, 3-4 FAST_MIN+worst, 5 FAST_MIN).

### summary 15:23 (session so far)
- Board items audited this session, all CONFIRMED on their board routes with own builds + own oracles at FAST_MIN / worst+scatter / SLOW_MAX: item 9 (T65), 12 (T65), 13 (T69, +seeds 2-4), 14 (T74, +seeds 3-5), 15 (T71/T78, +seeds 2-3). Ratios on the board route match the predictions; small OVERSTATED rows: item 9/12 per-route ranges (T65 row 5); eventgraph README p12 wording (T66 row 6).
- Negative control: held T4cd seed 7 fails exactly as research reported (T65 row 8); select-safe T4cdb passes there (row 13).
- Eventgraph: step 1 holds by construction (T66 row 1); step 3/4/5 and held-out numbers reproduce (T66, T67).
- nextpnr constant-D flop gap: AFF, BFF, C5FF instances reproduced by own scan; research ffmux_scan validated with a planted deletion (T67 row 13).
- Notes, no hazard shown: control-merge delay outside the select rule (T65 rows 3, 14); BDC_LINK_FASTFALL on select paths (T72); FAST_MIN + scatter stress 6/6 pass, no positive control (T70).
- Formal: no commits since 8fd62f82 (paused); target md5s re-checked (T68).
- Pending: c64fm (pre-audited T77) if research lists it; compare its sdf md5 (own seed 1 2c06cd36).

### progress 15:47
Container restart ~15:45 (nothing running then; all results pushed; toolchain and worktrees intact). Watching for research/formal commits.

### note 16:48
Owner research PROGRAM db2c8f53: stay four-phase; push xorshift toward 15 ns. Its starting figures (item 14 ~30 ns, 28.5-32.4 by seed) agree with T67 own periods (28.46-32.42 on seeds 1/3/4/5). Audit PROGRAM unchanged.

### progress 17:15 T80
BDC_MERGE_RES_LINK byte-identical default CONFIRMED by own emit diff (8 emitting kernels, default and board knobs). Prediction 21.9-23.6 ns pre-registered in 922fca2b.

### progress 17:26 T81 started
Research ef92f2be: item 14 + BDC_MERGE_RES_LINK=ucontrol_merge0 "23.37 / 23.40 ns on seeds 1, 3 (1.25x over item 14)". Own builds at ef92f2be + own period method running.

### progress 17:46 T81
pmr reproduced: 23.377 / 23.404 ns (research 23.37/23.40), 1.247/1.262x over item 14. Pre-running seed 1 at FAST_MIN/worst/SLOW_MAX.

### progress 18:21 T83
Latch monitor on item 14 board route (worst): closing-edge setup >= 9.9 ns on all 22 data latches (they capture at RTZ). Exposure is at request-edge sampling: steer monitor (16 cond_br LUTs, incl. ucmpi1 result n31) running at worst + FAST_MIN.

### progress 18:33 T83 done
Item 14 board route: data latches setup >= 9.9 ns (capture at RTZ); loop steers on the i+1 compare: rise margin >= 1.67 ns (worst) / 1.77 (FAST_MIN), 0 select changes while req high. Research's open question is not a violation on this route.

### progress 18:34 T84 started
Research bb155ecf lever 5 (BDC_NO_LINK=ulink_n30__1 on lever 3; 18.45/17.64 ns): own builds of levers 3 and 5, seeds 1 and 3, at bb155ecf; own period method.

### progress 19:30 T84/T85
Levers 3 and 5 reproduced (19.862/20.638, 18.455/17.645 ns). Lever 5 seed 1: FAST_MIN/worst/SLOW_MAX 17/17; monitors 0 steer violations but the 50-us report interval covered only ~25% of the loop iterations: rerunning lever 5 s1 and item 14 s1 with 5-us reports.

### progress 20:00 T83/T84 done
Full-coverage monitors: item 14 s1 steer margin 1.668 (worst) / 1.770 (FAST_MIN) ns, lever 5 s1 2.159 / 2.154 ns, 0 violations, all 17/17.

### progress 20:01
Research head b40410e3: emit defaults still byte-identical to 7fa9f0c1 (t80/emitdiff_head.log); no bdc/cells changes since 7d9af285. Lever 6 (dup_add, research tool) not built into bdc; nothing to audit there yet.

### progress 21:09 T83 mux monitor
Item 14 board route: 4 muxes, 0 select changes while z_req high; min margin umux3 0.85 (worst) / 0.57 ns (FAST_MIN, pessimistic by one LUT), loop muxes >= 1.29 ns.

### progress 21:10 T86 started
Monitor sweep (latch/steer/mux) at FAST_MIN on the board routes of items 9, 12, 7, 13, 15, 4 (own builds from T65/T67/T71).

### progress 21:32 T77 -> item 16; item 17 started
Research 8a15fc52 lists c64fm as item 16 (sdf 2c06cd36 = own T77 build): CONFIRMED on board route. Item 17 (#18, xorshift levers 1-3, sdf e88b0712 = own T84 l3_1; recipe grep 2, FF clean): 3 corners queued after the T86 sweep.

### progress 21:55 T86 done
FAST_MIN monitor sweep, 7 board routes: 0 select violations; tightest = xorshift exit mux umux3 (0.57 ns item 14, 0.71 ns item 4).

### progress 22:27 item 17 done
Board item 17 (levers 1-3) CONFIRMED on board route: 3 corners 17/17, 1.93-1.99x over x0.5, 1.45-1.49x over item 14.

### progress 22:28 item 18 done
Board item 18 (lever 5) CONFIRMED on board route from T84 runs: sdf, kernel diff = link only, 3 corners 17/17, monitors clean, 2.08-2.14x over x0.5 (pred ~2.12).

### progress 22:36 T87 started
Research f1111b59 lever 1 on other kernels: spot check colr seed 1 (claimed 47.56 ns; item 15 59.58) by own build at bb155ecf and own collatz period method (n=27 vs n=6171 latmin difference).

### progress 22:45 T87 done
colr seed 1 47.52 ns (research 47.56), colb control 59.52 (59.58): lever 1 on collatz CONFIRMED (spot). Research journal times for these entries do not match commit times (note).

### progress 23:27 T86 extended
Items 16, 17 at FAST_MIN with monitors: 0 violations (item 17 umux3 0.84 ns). Sweep now covers 10 board routes, all 0 violations.

### progress 23:57
Research d457a2fb: lever 1 on collatz/ipow/collatz64 over 8 routes (1.20/1.17/1.18x), gates running; audit spot check T87 (colr s1) stands. Watching for board items.

### progress 00:22 T88 started
Pre-audit of likely next board items: ipowr (item 13 + BDC_MERGE_RES_LINK) and c64r (item 16 + it), seed 1, own builds at bb155ecf, 3 corners.

### progress 00:30
Container restart ~00:25 killed T88 sims (builds had finished); sims restarted (t65/lanes92.sh).

### progress 00:52 T88
Second container restart ~00:45. ipowr/c64r seed 1 FAST_MIN 17/17 and 14/14 kept; worst/SLOW_MAX rerunning one at a time.

### progress 01:50 T88 done
ipowr / c64r seed 1: 3 corners pass (17/17, 14/14); gains 1.17x over item 13, 1.15-1.17x over item 16 (research 1.18, 1.17).

### summary 02:15 (since the 15:25 summary)
- Board items 16, 17, 18 CONFIRMED on their board routes (own sdf = recipe; 3 corners vs own oracle; ratios as predicted).
- 15 ns lead reproduced: lever 1 23.38 ns, lever 3 19.86/20.64, lever 5 18.46/17.65 (T81, T84); collatz lever 1 spot check 47.52 ns (T87); ipowr/c64r pre-audited (T88).
- New own monitors (latch closing-edge setup, steer select, mux select) in the full stack: 10 board routes at FAST_MIN, 0 violations; tightest = xorshift exit mux umux3 0.57-0.84 ns (T83, T86). Research's i+1 margin question on item 14 is not a violation on its route (+1.67 ns at the steers).
- All new bdc knobs default byte-identical (T80); ffmux_scan validated as a gate.
- Two container restarts (00:25, 00:45) cost reruns, no results lost.
- Pending: new board items as research lists them (ipowr/c64r and the collatz lever-1 build are pre-audited for seed 1).

### progress 02:25 item 19
Board item 19 (ipowr, sdf a6a2951b = own T88) CONFIRMED on board route from pre-audit.

### progress 03:07
Third container restart (~03:00); nothing was running; all pushed. Watching.

### note 03:45
Research 630b574a: lever 6 (fused add+compare) rejected by research itself (static worst path 7.55 ns over the safe size). No positive claim to audit.

### progress 04:25 item 20
Research cd258f06: colr = board item 20 (#21), recipe sdf 44536c3c = own T87 build; rlink 1; FF scan clean. 3 corners running (sequential).

### progress 05:14 item 20 done
Board item 20 (colr) CONFIRMED on board route: 3 corners 13/13, 1.23-1.25x over item 15.

### progress 07:46 item 21
Board item 21 (c64r, sdf 29655e86 = own T88) CONFIRMED on board route from pre-audit.

### note 07:47
Research 59d9d9e7: "after lever 1, storage is spent on collatz/ipow/collatz64 (each at its no-polarity-change floor)" -- a statement about research's graph model; the audit has not implemented the no-polarity-change floor: UNVERIFIED.

### progress 07:49 T89 started
Lever 7 (research 9166a842) removes umux0's select link ulink_n12__0 (own kernel read): against research's select rule, gate to decide (research says so). Own pre-audit: seeds 1, 3 builds + FAST_MIN/worst with monitors.

### progress 09:31 T89 done
Lever 7 rejection reproduced (own 19.413/20.417 ns = research 19.41/20.42). Monitors: 0 violations; umux0 select margin falls to 0.77 ns (s1 FAST_MIN).

### progress 09:31
Research to 3d04e32a: levers 5 (other kernels), 8, 9 explored; new bdc knobs BDC_FORK_OUT_FASTFALL / BDC_MERGE_RES_DEPTH: emit output still byte-identical unset (t80/emitdiff_3d04e32a.log). No new board item yet.

## Session 2026-11-13T19:18:49Z
Previous lock (10:17Z) stale. Fresh container (no toolchain, no worktrees). Heads: research 3d04e32a (emit check done last session, t80/emitdiff_3d04e32a.log), formal 8fd62f82 (paused since 2026-11-10). Nothing new on either branch. Plan: restore toolchain into /root/audit-tc (worktree /root/wt-r90 = 3d04e32a); T90 = pre-audit of collatz64 lever 5 (c64r - ulink_n30__1; research 6e62b264/575be223: 43.45 / 45.28 ns seeds 1/3, "-> 8 routes + gate") and collatz lever 5 seed 3 (45.92 vs colr_3 48.10).

### progress 19:20
Formal target re-check (clean worktree of 8fd62f82): both .bit md5s (594bd861, aa83c8b7) and uncompressed sdf/fasm md5s (6f8b99e6, 1a3909f6, cbdbea3a, 2dbf962d) match formal/target/README.md. Formal unchanged since the last full audit. Toolchain restore from cache branch toolchain-cache/d6ab12db3d4f8e30 running; T90 scripts in audit/t90.

### progress 19:30 T90
Toolchain restored (nextpnr sha256 9c732bc6303458df, fingerprint OK). Own builds at 3d04e32a (two worktrees): c64r/c64nl seeds 1, 3 and colr/colnl seeds 1, 3. Bases reproduce board recipes: c64r_1 sdf 29655e86 (item 21), colr_1 44536c3c (item 20). Lever-5 sdfs: c64nl_1 aac8ef27, c64nl_3 229a0f59, colnl_1 9063dc11, colnl_3 e4ea1224. Emit diff c64r->c64nl and colr->colnl = only ulink_n30__1 / ulink_n28__1 removed, no deepening (research's claim CONFIRMED). Own FF scan: 0 missing mux on all six new routes. Period runs (itercost corner, own latmin method) running; an OOM kill (8 GLS in parallel) failed 2, rerunning; gate corners queued (lanes2.sh, 3 lanes).

### progress 19:51 T90
Own periods (itercost corner, latmin method): c64r_1 46.946 / c64nl_1 43.481 / c64r_3 46.192 / c64nl_3 45.289; colnl_1 47.520 / colr_3 48.160 / colnl_3 45.920 ns -- all within 0.06 ns of research's numbers. Research built no c64r seed 3; own c64r_3 = 46.19, so the paired seed-3 gain is 0.90 ns (research compared 45.28 with the 8-route lever-1 mean 47.64). FAST_MIN vs own oracle: c64nl_1 14/14, c64nl_3 14/14, colnl_3 13/13 (EQUIVALENT). worst/SLOW_MAX then t83 monitors queued (findings/T90.md).

### progress 20:25 T90
Gate corners vs own oracle: c64nl_1 / c64nl_3 14/14 at FAST_MIN, worst+scatter, SLOW_MAX; colnl_3 13/13 at all three. c64nl_1 over c64r_1 (cyc350): 1.074 / 1.081 / 1.084x. t83 monitors (FAST_MIN, worst) running on the three routes.

### progress 20:36 T90
REPORT rows added (CONFIRMED numbers/corners; OVERSTATED minor: seed-3 collatz64 gain framed against the 8-route mean). Monitors (FAST_MIN, worst) running on c64nl_1/3, colnl_3. T90b started: own collatz64 c64nl/c64r seeds 2, 4-8 (lanes4.sh) for an independent paired 8-route comparison.

### progress 20:54 T90 monitors
c64nl_1, c64nl_3, colnl_3 at FAST_MIN and worst with t83 monitors: 0 violations; min steer margin 3.37 (c64) / 1.97 ns (collatz), mux >= 3.02 ns. T90 pre-audit complete; T90b (seeds 2, 4-8) periods running.

### note 20:54
Research arithmetic at 3d04e32a recomputed from its own quoted per-seed values: lever 7 4-seed mean 19.44 vs lever 5 18.74; lever 9 2-seed means 9a 19.48, 9b 17.96, lever 5 18.05; ipow lever 5 mean gain 0.40 ns -- all as stated (rejections, no positive claim; per-seed values for levers 8/9 not rebuilt).

### progress 21:32 T90b done
Own collatz64 seeds 1-8, c64r vs c64nl: own c64r = research per-seed within 0.04 ns; c64nl mean 44.98 ns, paired gain 2.45 ns (1.054x), every seed gains (0.50-6.03). Pre-registered for research's 8-route claim (findings/T90.md): vs research's c64r mean 47.64 (seeds 1,2,4-9) it would read 1.059x.

### progress 22:03 T90c done
Own collatz seeds 1-8, colr vs colnl: colr mean 48.88 (research 48.86), colnl 47.16, paired gain 1.72 ns (1.036x), 7/8 seeds gain. Pre-registered in findings/T90.md. Both kernels' lever-5 routes built for seeds 1-8 and kept in /root/t65 for the gate corners if research lists them.

### progress 22:03 T90d started
Own FF scan on the 12 further lever-5 routes: 0 missing mux (t90/logs/ffscan_t90d.txt). FAST_MIN + own oracle on the 13 remaining lever-5 routes (c64nl 2,4-8; colnl 1,2,4-8) running (lanes6.sh).

### note 22:24
Research new session (6323c2e2..3a4768c8): the previous research session's lever-5 8-route runs were lost with its container; re-running. Research accepted the T90 OVERSTATED row (paired gains only from now on). New tool research/tools/fifteen/lane.sh and committed itercost vectors (not audited; the audit uses its own vectors). Audit's paired 8-route numbers (T90b/c) are pre-registered ahead of research's re-run.

### progress 23:00 T90d done
FAST_MIN on all 16 lever-5 routes (collatz64/collatz seeds 1-8): 14/14 and 13/13 everywhere vs own oracle; FF scans clean. Five NOT EQUIVALENT decodes, all the 69-CARRY4-CO2 SDF-source kind in the clocked bench harness comparators (as T60/T67): benign for the kernel.

### note 23:01 research to a1c36645
- collatz64 lever 5 paired (research 22:25/22:51): s1/2/4/5/6/7/8 = 43.45/44.51/43.29/45.68/46.40/45.23/45.95 vs own 43.48/44.54/43.28/45.69/46.39/45.24/45.94 (T90b): agree <= 0.03 ns. Their s2/s7 NOT EQUIVALENT "kind to be checked": own check (T90d) = clocked-harness CARRY4 CO2 SDF-source kind, benign. collatz colnl s2/s5 46.30/47.46 vs own 46.24/47.44.
- Lever 9c 17.66 (not a lever) and lever 10 (negative) are rejections: not rebuilt.
- WATCH (new collatz sizing lead, prediction 47.51 -> 39.11): research says "select paths never shortened", but its corner_audit output cuts ucontrol_merge0 5 -> 1 and ucontrol_merge1 9 -> 1 -- the merges that produce the mux select tokens (audit T65 row 3 NOTE). At 22:25 the same research session declined to tighten xorshift's merge "it drives the select channels (not touched: select rule)". When the sized collatz builds land: own seltrace of the merge->select paths, FAST_MIN on all routes + t83 mux/steer monitors; T65 row 14 (merge0 6->1 on collatz64 s7) passed, one route only.

### progress 23:03 T90e started
Stress probe of the control-merge select gap on the current collatz knobs: colnl + only UCONTROL_MERGE0 5->1 and UCONTROL_MERGE1 9->1 (own sizes t90/sizes_T3cdb_m01x1_bench.vh; synth.log shows DELAY_UCONTROL_MERGE0 = 1), seeds 1 (sdf 489ad64a), 3 (464414b9). FAST_MIN + worst with t83 monitors, own oracle; period seed 1.

### progress 23:15 T90d correction
My T90d attribution of the 5 NOT EQUIVALENT decodes to the 69 CARRY4-CO2 SDF lines was WRONG (those lines are on every route). Real cause, from fid/equiv.txt: 7 DRIVER DIFFERS, each a nextpnr packer GND-buffer LUT (output 0) in the JSON vs constant 0 in the bits (6 F7 mux inputs + 1 CARRY4 DI3 of the harness counter): benign, as research says (462b177f). findings/T90.md corrected. Research 462b177f collatz64 lever 5 8 paired routes: mean 45.06 vs 47.64 = 1.057x -- note research pairs against item 22's seeds 1,2,4-9 (its c64nl set is also 1,2,4-9), so it is paired; own seeds 1-8 give 1.054x.

### progress 23:31 T90e done; seed 9
Merge-cut probe (colnl + merge0/merge1 -> 1 only), seeds 1, 3, FAST_MIN + worst with monitors: 13/13, 0 violations, select margins larger than colnl's; period s1 45.60 (colnl 47.52). Own c64nl_9 45.99 / c64r_9 47.95 = research; research's 8-route 1.057x CONFIRMED from all 16 own periods.

### progress 23:31
Research d5c85ab3 graph records: all 16 lever-5 route sdfs = own builds (byte-identical md5). Watching for the collatz sizing build and research's lever-5 gate result.

### progress 23:44 T91 started
Research 03b84af4/6e63890c: board item 18 (xorshift lever 5) ON HOLD -- static rule E -4.65 ns raw at ucond_br6, on long loop-counter carries the gate's <=1000-round vectors never exercise. The audit CONFIRMED item 18 (T84/T86) on those same vectors, so that verdict only covered the gate domain. T91: own rebuilds of item 18 (sdf c6519c91 reproduced) and item 17 (e88b0712 reproduced); GLS with rounds 256/1024/2048/4095 (board bench masks rounds to 12 bits; rounds 2^k put the longest carry at the exit compare) + t83 steer/mux monitors at worst+scatter and FAST_MIN. lanes8 (extra lever-5 gating) stopped to free memory.

### progress 00:10 T91
Container restart ~00:09 cut the long-carry runs after 3 of 5 vectors at worst+scatter: item 18 (own l5_1 = c6519c91) correct at rounds 256/1024/2048, 0 monitor violations, ucond_br6 margin 2.27 -> 2.04 ns as carries grew to 11 bits; item 17 same, correct. Remaining vectors (seed 1 x 2048, 4095) and FAST_MIN rerunning (t91/lanes2.sh). REPORT item-18 row annotated: the audit's CONFIRMED shared the gate's <=1000-round blind spot.

### progress 00:31 T92 started
Research 5e1738a1: collatz per-cell sizes over 8 lever-5 routes (collatz_sizes_T3cdb_nl_bench.vh: uaddi0 18->12, uselect0 23->16, merge0 5->1, merge1 9->1, pads up), prediction 47.18 -> 41.45 ns. Own builds at 9cff46ca (worktree wt-r91; control colnl_1 = 9063dc11, default flow unchanged). **colsz seed 1 fails the bench harness timing: 82.88 MHz < 83 MHz target, build_bench.sh exit 1, no bitstream** (sdf ab269aec). Seeds 2-8 built (a48aaf17 250feeb7 9a119c6a 05f260d8 77b55d1d 46400796). Period + FAST_MIN with monitors queued after T91.

### progress 00:52 T91
Item 18 (own c6519c91) at worst+scatter: all 5 long vectors correct (rounds 256/1024/2048/4095 seed 92d68ca2; 2048 seed 1), 0 monitor violations; ucond_br6 min rise margin 2.04 ns, set at the 2048-round exit (11-bit carry) -- no lower at 4095. FAST_MIN running.

### progress 01:12 T91 done
Item 18 / item 17 at FAST_MIN with long vectors: correct, 0 violations. T91 verdict: coverage gap CONFIRMED (incl. the audit's own item-18 check); no hazard on the bench's 12-bit range (+2.04 ns at worst+scatter); full 32-bit UNVERIFIED. Owner rule bead13d7 (research PROGRAM, 2026-11-14): every kernel judged over its full input range, static A/E for paths the gate cannot reach. Audit consequence: board-item verdicts so far are bench-range verdicts; an own static rule-A/E check for loop-counter paths is the next audit tool to build.

### progress 01:37 T93
Own static rule E at ucond_br6 (audit/t93, subagent-written, re-run by me: identical): item 18 holds rule E for a full 32-bit carry, +1587 ps worst / +1949 FAST_MIN, when the steer's join C-element waits for its last input. Research's skew.py seeds crossed storage nodes with the earliest input (OR); its own run on c6519c91 reproduces -4651 raw with req 4581 ps, too short to include ucmpi1's 9-element chain. Verdict: research's worst-corner violation REFUTED (artifact); nextpnr-nominal with a correct join UNVERIFIED (~-0.9 ns rough). REPORT top row added.

### progress 02:08 T92 done
colsz (collatz lever 5 + per-cell sizes) seeds 2-8: own periods = research within 0.07 ns, paired 1.172x over colnl / 1.221x over colr (research 1.17 / 1.22) CONFIRMED; FAST_MIN 13/13 with monitors 0 violations; s1 harness 82.88 MHz reproduced; s2/s5 decodes benign.

### progress 02:09
Research's skew.py (plain nextpnr SDF, its own guards) run for diagnosis on items 18 and 17: 8 and 12 guarded violations (t93/research_skew_*.txt). Subagent generalising the own rule-E check (t93) to every steer/mux site on both routes, own vs OR-join. lanes8 (worst/SLOW_MAX on the 13 remaining lever-5 routes) restarted.

### note 02:19 research 2fc78d4e..caaf271a
Full-range xorshift sizes: uaddi0 6 -> 13 is bound by rule A' (worst corner), not by rule E; ucmpi0/ucmpi1/ulink_n30__1 "bound by rule E with margin" (if that is corner_audit's walk, the T93 OR-join pessimism applies to those E numbers; to check with the all-sites run). Note: on item 17 the own composite rule E from ulink_n7 through the transparent ulink_n30__1 is +1022 ps worst / full carry at uaddi0 = 6 (T93), so rule A' at uaddi0 is a local rule stricter than the end-to-end steer check; it is the owner's rule (bead13d7), not contested. Owner question on "i+1 != rounds" rewrite: not the audit's to answer.

### progress 02:30 T93 all sites
Own rule E over all 24 steer/mux sites of items 17 and 18 (sites.py, re-run identical): none negative at worst or FAST_MIN with C-element joins; min +754 ps (item 17 ucond_br6, upstream launch through transparent latches). Research's single raw negative is OR-join-only; its guard formula reproduced exactly. findings/T93.md updated.

### progress 04:01
colsz routes 2-8 in research's graphs (0c5e5ede) = own builds (md5). lanes8: 18/29 corner runs done, all pass vs own oracle.

### progress 05:02 T94 started
**colnl_4 (collatz lever 5, seed 4, sdf 634db189) at SLOW_MAX: 4/13 vs own oracle** -- batches 0-3 correct, batch 4 (n=256) never completes; PS harness TIMEOUT at 5 ms simulated (a batch takes ~3 us). Every other lever-5 corner run so far passes (48 runs). Research never gated colnl (moved on to colsz). Rerun (determinism / infra check) and control colr_4 (item-20 recipe, seed 4) SLOW_MAX running (lanes9.sh).

### note 05:03 owner decisions (research PROGRAM ad4b0eac, 134e11b1)
- A static miss > 0.5 ns at nominal on a board item needs a named false path shown with a trace, or the size restored (trigger: ipow item 19 umux3 rule A -1.7 ns). Audit to check that any such "false path" explanation is shown by trace.
- The != loop exit: owner approves an opt-in frontend.sh knob (indvars with a 32-bit-only data layout), byte-identical default, handshake-MLIR diff of every kernel, simcheck rounds 0/1/INT_MAX, static check, gate. Research a24b4a59/c7317936 started it. Audit: check default byte-identity and the MLIR diff when it reaches a candidate.

### progress 05:33 T90f / T94
lanes8 done: worst+scatter and SLOW_MAX on c64nl 2, 4-9 and colnl 1, 2, 4-8, plus c64nl_9 FAST_MIN: every run passes vs own oracle EXCEPT colnl_4 SLOW_MAX (4/13, hang at batch 4). Control colr_4 SLOW_MAX: 13/13. colnl_4 SLOW_MAX rerun in progress; a monitored SLOW_MAX run of colnl_4 started.

### progress 06:01 T94
colnl_4 SLOW_MAX hang reproduced exactly on rerun (4/13); control colr_4 SLOW_MAX 13/13. Own value tracer (audit/t94/mon_val.py): in batch 4 (n=256) uselect0's output n27 is 0 from the first iteration (expected 128), so the loop spins on n=0 (collatz fixed point) -- a wrong value, not a deadlock; t83 monitors show 0 select/latch violations. Tracing uselect0's inputs over batches 3-4.

### progress 06:59 T94
Two worker restarts (~06:55) killed the trace3 run. Value trace (trace2) shows batch 4's loop input n10__3 = 0 from the first iteration (n=256 enters as 0); the error is at loop entry. findings/T94.md + REPORT top row (colnl_4 SLOW_MAX failure, deterministic). Relaunching the entry trace fully detached.

### progress 07:18 T94
Entry operand n_falseResult_3 is already 0 in batch 4 (bd_pipe latch output); the kernel input reaches that latch D with no storage. Hypothesis: input bit 8 (first used in batch 4) is late at the latch at SLOW_MAX. Edge trace (trace4) running. Research side: owner-provided farm (c5a0f210) running 32-route checks of fxf2/fcolsz/fc64nl; ipow item 19 umux3 false path "shown by trace" (40e531f7) to audit.

### progress 07:37 T94 re-read
Trace4: bench_op0[8] (clocked harness register, FIXED-mode S_PREP load) never loads 1 while bit 6 loads on the same edge -> kernel gets n=0. Likely a harness setup failure at the SLOW_MAX column at 83.3 MHz, not the kernel. REPORT row corrected from "FAILS" to UNVERIFIED (harness artifact under test). Running SLOW_MAX at 41.7 MHz host clock and a direct bench_op0[8] edge trace.

### progress 07:48 T95
Item 19 (own rebuild a6a2951b) umux3 with the mux monitor: +1.91 ns FAST_MIN / +2.56 ns worst, 0 violations, 17/17. Research's false-path explanation of the -1.6 ns rule-A row CONFIRMED (margins smaller than its 3.6 ns, still positive).

### progress 07:56 T94 resolved
colnl_4 SLOW_MAX at 41.7 MHz host clock: 13/13. Direct trace: bench_op0[6] loads, bench_op0[8] never does (harness flop setup miss at the max column at 83.3 MHz). Not a kernel failure. REPORT: colnl row removed from the top; audit-method NOTE row added; lever-5 row now records all 3 corners passing on all 16 routes.

### progress 07:57
Research farm fcolsz (8bcb16cb): overlap with own colsz 2-8 identical (sdf, periods <= 0.07 ns); summary stats recomputed exactly; farm routes 9-32 UNVERIFIED. Next: fcolsz2 when it lands (pre-audit its seed-2..8 builds then).

### progress 07:57 T96 started
Pre-audit of fcolsz2 (collatz lever 5 + collatz_sizes_T3cdb_nl2_bench.vh: merges 1 -> 2), own builds at research 8bcb16cb (no cell/flow change since 9cff46ca), seeds 2-5: periods; seed 2 FAST_MIN/worst/SLOW_MAX with monitors; seeds 3-5 FAST_MIN with monitors.

### progress 08:18 T97 started
Research a491c2b4: farm fxf2 (xorshift full-range round-2 sizes on item 17's knobs) gate FAIL on seed 1 FAST_MIN 6/17 (route sdf dc138ea2); research tracing it, no full-range xorshift candidate meanwhile. Own reproduction: build xf2 seed 1 at 8bcb16cb, FAST_MIN/worst/SLOW_MAX with t83 monitors and own oracle (t91/xf2.sh).

### progress 08:32 T97
fxf2 seed 1 (own build dc138ea2 = research's) FAST_MIN: 9/17 vs own oracle, varying latencies -> race; failure CONFIRMED independently. Monitors: no select violation; data latch ulink_n_trueResult_6 stage[0] min setup 22 ps / hold 11 ps (item 17 had >= 4.2 ns). worst/SLOW_MAX running.

### progress 08:42 T96 done
fcolsz2 seeds 2-5 own builds: periods 41.44/39.84/42.40/38.80; FAST_MIN 13/13 with monitors 0 violations on all four; seed 2 also worst and SLOW_MAX 13/13; FF clean; s5 decode benign. Pre-audited.

### progress 09:13 T97
Counter trace on a failing vector: run 2 counts 1, 2, 7 -- the counter input became 6 = mix of the stale loop-back value 4 and the new 2 (mixed latch capture on the counter loop-back path; consistent with trueResult_6 stage[0] setup 22 / hold 11 ps). Failure CONFIRMED; mechanism under trace (research also tracing, 0135caeb).

### progress 09:18 T97 mechanism
Edge trace: the new counter value passes the transparent ulink_n7, the combinational adder recomputes, and its output races through the trueResult_6 pipe's still-open stage 0 and stage 1 (stage 0 closes ~0.3 ns later). The pipe captures 6 instead of 2 and the counter exits early. A race-through/hold failure of the counter ring at FAST_MIN, a class the static rules A/E do not check. findings/T97.md.

### progress 09:19 T98 started
BOARD-QUEUE item 22 (#23, research 514ac04a): collatz full range (fcolsz2), board seed 26, recipe sdf bc2fe0c8, "ratio ~1.19 over item 20 on this route". Own builds colsz2_26 + colr_26 (baseline), FF scan, periods, FAST_MIN/worst/SLOW_MAX with monitors (t94/item22.sh). Also: research's fxf2 stale-rounds hypothesis (db935e60) contradicted by the own trace on the own failing vector (REPORT top row).

### progress 09:54 T98 done
Board item 22 (collatz full range, seed 26) CONFIRMED on its board route: own sdf bc2fe0c8 = recipe, FF clean, 41.04 ns, 1.209x over own item-20 build on the same seed (pred 1.19), 3 corners 13/13 with monitors clean.

### progress 09:55
Subagent: generalising the own rule-E checker (t93/sites.py) to the collatz kernel and running it on item 22's route (worst/FAST_MIN/SLOW_MAX work dirs).

### note 09:55 research 013fd5b1..30e6290d
Research withdrew the stale-rounds hypothesis and traced the same counter-pipe race-through as T97 (two independent traces agree); stale-rounds REPORT row removed. Next research step: xf3 (latch on the adder fork's steer branch) and a static hold check; audit when built.

### progress 09:56 T99
Own dynamic hold margins (t83 latch monitor, FAST_MIN) on 11 board routes: >= 0.63 ns (items 17/18's ulink_n_trueResult_6 > 2 ns), vs fxf2 seed 1 11 ps. No board route checked is near the T97 race. findings/T99.md, REPORT note.

### progress 10:06 T98 static
Own rule E (t93/sites_gen.py, re-run identical; xorshift regen identical) on item 22's route: all 9 sites positive at worst/FAST_MIN/SLOW_MAX, min +1982 ps. REPORT item-22 row updated.

### progress 10:13 T99
Items 19/20/21 board routes at FAST_MIN with monitors: min hold 697 / 1707 / 735 ps, 0 violations, oracle full. 14 board routes now covered; item 11 remaining.

### progress 10:13 T100 started
Research db2a8157..800e7cc5: xf3 (xf2 + latch on the adder fork's steer branch, BDC_FORK_OUT_LINK=n11__0,n30__0) seed 1 24.19 ns, all checks pass; research says the hold blind spot moves to ulink_n30__0_folink. New research tool hold_trace.py (flags xf2_1 at -1850 ps). Own pre-audit of xf3 seed 1 (build at research HEAD, period, FAST_MIN/worst with latch monitor incl. hold at the new folink).

### progress 10:34 T100
xf3 seed 1: own sdf 2261e3bb = research's; FAST_MIN 17/17, monitors clean; new ulink_n30__0_folink and trueResult_6 stages hold > 2 ns (xf2_1 had 11 ps). worst running.

### progress 11:02 T100 done
xf3 seed 1 period own 24.194 ns (research 24.19); FAST_MIN/worst clean. REPORT row. Research 92602f01: fxne (!= exit test) no gain (median 23.76 vs 23.29) -- a negative result, not rebuilt.

### progress 11:17 T99b
Item 11 (p8mo seed 1, own sdf 1e51be7e = recipe) FAST_MIN with monitors: 17/17, min hold 799 ps, 0 violations. Hold sweep now covers all 15 board routes of items 4, 7, 9, 11-22 (min 0.63 ns). xf2_1 own period 22.922 ns (research 22.93).

### summary 11:17 (session since 19:17 Nov 13)
- Lever 5 on collatz/collatz64 (T90): all research numbers reproduce; own paired 8-route gains 1.054x / 1.036x; all 16 routes pass FAST_MIN, worst, SLOW_MAX (colnl_4 SLOW_MAX only at a slower host clock: T94 harness setup artifact, not the kernel). Minor OVERSTATED (seed-3 framing), accepted by research.
- Item 18 hold (T91, T93): coverage gap CONFIRMED (incl. the audit's own earlier check); dynamic long-carry runs pass (+2.04 ns); own static rule E with C-element joins: +1.59 ns full carry -- research's -3.2 / -4.65 ns violation is an OR-join artifact of skew.py (REFUTED at the calibrated corner; nominal-nextpnr UNVERIFIED). All 24 rule-E sites of items 17/18 positive under the own model.
- colsz (T92), fcolsz2 (T96), board item 22 (T98) CONFIRMED on own builds; own static rule E on item 22 all positive (min +1.98 ns).
- ipow item 19 umux3 false path CONFIRMED by own mux monitor (T95).
- fxf2 FAST_MIN failure CONFIRMED and traced (T97): counter-ring race-through at the loop-back pipe, a hold hazard static A/E do not see; research reached the same mechanism after a withdrawn hypothesis. xf3 seed 1 clean (T100).
- Own dynamic hold sweep (T99): 15 board routes, min hold >= 0.63 ns at FAST_MIN (fxf2: 11 ps).
- Formal: unchanged (8fd62f82); target md5s re-checked.

### progress 11:57 T101
Research fxf2h hold check (flags only seed 1): own spot check of the tightest passing route, seed 30 (sdf 5d778616 = research's): 17/17 at FAST_MIN, race-stage hold 1699 ps (research +1421). CONFIRMED on the 2 routes checked.

### progress 11:58 T102 started
Research 619ac3c2: fxf3 31 routes, gate 93/93, median 23.04 ns; hold_trace violation on seed 4 at ulink_n_trueResult_10 (-612 ps) with the gate passing. Own build of xf3 seed 4, FAST_MIN with own latch monitor (own 17 vectors, and long vectors with monitors).

### progress 12:38 T102
xf3 seed 4 (own sdf b1e3c2b0 = research's) FAST_MIN own vectors: 17/17, no select violation, trueResult_10 stage[0] hold 792 ps / setup 15.9 ns -- consistent with research's x-pulse (glitch-only) explanation of its -612 ps flag. Long-vector run pending. Research next: xf4 (umux2 1->2, farm fxf4) and farm hold checks for items 22, 19, collatz64 lever 5.

### progress 12:46 T102 done
xf3 seed 4 long vectors at FAST_MIN: 5/5, 0 violations, min hold 792 ps. Research's glitch-only explanation consistent with own evidence. REPORT xf3 row updated.

### progress 12:46 T103 started
Pre-audit xf4 seed 1 (fr3 = fr2 with UMUX2 1 -> 2, own diff; xf3 knobs): own build at research HEAD, period, FAST_MIN/worst/SLOW_MAX with monitors.

### progress 13:33 T103 done
xf4 seed 1: own sdf 8319b816, 23.464 ns, 17/17 at FAST_MIN/worst/SLOW_MAX with monitors clean. Pre-audited for fxf4.

### progress 13:34 T104 started
Research 047ec916: hold check flags item 19's design (ulink_n_index_15, the 1-bit select pipe into umux3) on 15/31 farm routes, -1..-247 ps at stage 0, results correct; "hold_trace measures stage 0 only, so it cannot show how much margin stage 1 had". Own tool t104/mon_latch1.py (t83 latch monitor + single-LUT latches) on item 19's board route at FAST_MIN, own 17 vectors and a select-flipping set: measures stage-1 hold directly.

### progress 13:46 T104 done
Item 19 board route, own 1-bit latch monitor at FAST_MIN (own + select-flip vectors): correct; ulink_n_index_15 stage 1 has no data change within 2 ns of closing -- the stage-0 leak research flags (-124 ps on seed 1) does not reach stage 1 in time to matter. No hazard on the board route.

### progress 15:07
Watching. Research idle since 13:37 (c2aa4a4e), formal since 2026-11-10 (8fd62f82). Nothing pending in the audit queue; all findings pushed.

### progress 15:40
Research 951c9190: fcolsz2h 31 routes (gate 93/93, static 31/31); 5 overlapping routes = own builds. fc64nlh: old-tool hold flags on ulink_n_index_11 on every collatz64 lever-5 route (worst seed 3, -748 ps), research re-measuring. T105: own 1-bit latch monitor on c64nl_3 at FAST_MIN running.

### progress 15:53 T105
c64nl_3 (research's worst old-tool hold flag, -748 ps): own 1-bit monitor at FAST_MIN: 14/14, index_11 stage 0 hold 849 ps / setup 9.4 ns, stage 1 no change within 2 ns. No hold issue seen.

### progress 15:57
Research 6e861a0e corrected hold readings (c64nl_3 +734 ps) agree with own T105 (849 ps). REPORT row. Watching.

### summary 17:10 (since the 11:20 summary)
- T101: research's farm hold check (fxf2h) spot-checked on the tightest passing route (seed 30): agrees.
- T102/T103: xf3 seed 4 (research's glitch-only hold flag) clean in own runs incl. long vectors; xf4 seed 1 pre-audited clean at 3 corners (23.46 ns).
- T104/T105: own 1-bit latch monitor (t104/mon_latch1.py). Item 19's select pipe and collatz64 lever 5's index_11: stage 1 never sees the stage-0 leak within 2 ns; research withdrew its old-tool flags (tool error) and its corrected readings agree.
- Farm overlap checks: fcolsz2h routes = own builds.
- Research idle since 15:56, formal since 2026-11-10. Watching.

### progress 17:58 fxf4
Research 72eb63d5 fxf4 (xorshift full-range candidate): seed 1 = own T103 build (8319b816, 23.464 vs 23.465 ns); summary stats recomputed exactly; own FF scan confirms seed 9's exclusion (missing mux at CLBLM_L_X8Y41). REPORT row.

### progress 18:36 T106 started
BOARD-QUEUE item 23 (#24, research bf5289ce): xorshift full range (xf4), board seed 10, recipe sdf 2f825834, 23.31 ns, "ratio ~1.66 over x0.5 on this route (39.06 / 23.5)". Own build, FF scan, period, 3 corners with 1-bit latch monitor, long vectors at FAST_MIN (t106/item23.sh).

### progress 19:26 T106 done
Board item 23 (xorshift full range, seed 10) CONFIRMED on its board route: own sdf 2f825834 = recipe, FF clean, 23.310 ns, 1.676x over x0.5 (pred 1.66), 3 corners 17/17 + long vectors 5/5, monitors clean.

### progress 19:27 T106b
Own rule E on item 23's route (3 corners, 366 rows): all positive, min +1050 ps. REPORT item-23 row updated.

### note 19:27
Research caa7cc10: corner_audit --osc; gcd item 5 static check running. Nothing to audit yet. Watching.

### note 21:23
Research bd9f770e: gcd item 5 static check (preliminary): rule E clean, rule A -210 ps nominal at ushrsi4 (spanned datapath; below the owner's 0.5 ns explanation threshold). Preliminary, research's tool; not reproduced. Watching.

### progress 23:26 T107 started
Research 0b983ea2: BOARD-QUEUE item 24 (#25) collatz64 full range = c64nl (T4cdb sizes + lever 5), board seed 17, sdf 3a370768, 45.19 ns, "ratio ~1.05 over item 21 on this route". dc970109: gcd item 5 static final (worst A' -359 ps, spanned). Own build c64nl_17 + c64r_17, FF scan, periods, 3 corners with monitors (t107/item24.sh).

### progress 00:02 T107 done
Board item 24 (collatz64 full range, c64nl seed 17) CONFIRMED: own sdf 3a370768 = recipe, FF clean, 45.188 ns, 1.068x paired (1.039x vs item 21's seed-1 route; pred ~1.05), 3 corners 14/14, monitors clean. Next: own rule E on this route; research 16d4fb20/970859e6 speculative incrementer (static check via --cut case analysis) to examine.

### progress 00:10 T107b + T108 started
Own rule E on item 24's route: 474 rows, min +2687 ps, no negatives. T108: research 16d4fb20 speculative incrementer (xs_10 = xf4_10 + BDC_SPEC_INC=uaddi0:4:6, recipe sdf 41a915c2). Own build running (t108/build.sh). Plan: own measure of the select race research left open (spec_abort settled before z_short rises at the uspec LUT3), z_req glitch check, gate at 3 corners, latency vs xf4_10.

### progress 00:35 T108 running
Own build xs_10 at research 970859e6: sdf 41a915c2 = recipe; FF scan 1916 flops, 0 missing. Own monitor t108/mon_spec.py (uspec LUT3 nets from the routed json: abort LUT, udly_s g[5], udly g[12], z_req) + t104 monitors; GLS at FAST_MIN / worst / SLOW_MAX and own 256 vs 2048 round latency running (t108/run.sh).

### progress 00:25 T108 done
xs_10 CONFIRMED on seed 10: -1.694 ns/iter mean (research -1.73), 17/17 at 3 corners, monitors clean; own select-race monitor: min abort settle before z_short 912 ps (FAST_MIN), 0 hazards. Note: the SHORT-case static cut is sound only under the counter invariant (input = previous output or restart at 0), which BDC_SPEC_INC does not check. Watching.

### note 00:34
Research c0d19791: xs_10 3-corner gate PASS + hold check clean -- consistent with own T108 (independent). Their select-race row still open; own T108 measures it dynamically (min 912 ps FAST_MIN). Watching.

### note 00:37
Research da1752e6: spec_select.py static select-race row, xs_10 +1361 nom / +1124 worst (neg control -1728). Consistent with own worst dynamic 1135 ps, but own FAST_MIN dynamic 912 ps is lower than both of research's corners: their row misses the FAST_MIN corner (minor; positive). Falling phase: own monitor saw no abort change while z_short/z_long high (3 corners). Added to the T108 REPORT row.

### note 00:39
Research 49a33c47: spec_select FALL row (+2730 nom / +2707 worst) -- consistent with own dynamic T108 (0 abort changes while either line high, 3 corners). Static rows are research's tool (UNVERIFIED as static). Waiting for farm fxs/fxss2 and a board item.

### progress 01:20 T109 started (rule H, after research c09dcf51)
Research c09dcf51: rules H/I computed but never read; BOARD-QUEUE flags items 19/22-24 as not statically hold-clean. Owner notified; own board-item rows marked "hold static OPEN" plus a self-OVERSTATED row at the top.
Own rule H (t109/rule_h.py, own graph t93/sta_lib on the baked GLS netlist; OR-join lower bound like research's earliest_disturbance): item 23 route xf4_10 worst: ulink_n7 -313 (research -274 guarded), trueResult_8 stage1 -112, trueResult_10 stage2 -75, trueResult_6 stage1 -28; FAST_MIN ulink_n7 -235, n8 -70; SLOW_MAX ulink_n7 -221. Reproduces research's sign and size. ulink_n7's path: n7 node falls -> ulink_n12__0 controller (umux0's select link) fires -> its 1-bit latch opens -> new select s -> umux0 data LUT -> n7 D (bit 1, late enable wire). Real only if n12__0 already holds the next select token when n7 releases; the select is computed from the counter value n7 carries (causal), so likely an OR-join artifact -- testing dynamically: t109/mon_h.py (per latch bit: first D change after the release minus that bit's close; and at the first state node, which input fired it last). Positive control: xf2_1 FAST_MIN (the route that failed). Runs: t109/run_xf4_10.sh.

### progress 01:15 T109 item 23 done
Own rule H (OR-join) on xf4_10 reproduces research's rows; dynamic rule H monitor: 0 violations at 3 corners, min +5188 ps (ulink_n7 FAST_MIN); flagged paths' upstream controllers never fired on the ack (waited >= 6.9 ns for their token) -> OR-join artifacts. Positive control xf2_1 FAST_MIN 2708 violations at ulink_n7 (D 139 ps before close). findings/T109.md. Next: items 24 (c64nl_17), 22 (colsz2_26), 19.

### progress 01:20 T109b started
Own static rule H (OR-join) on the other board routes: c64nl_17 (item 24) falseResult_9 stage[1] -509 / -740 / -787 (FAST_MIN / worst / SLOW_MAX), n13 -39 FAST_MIN, trueResult_4 st1 -23; ipowr_1 (item 19) trueResult_6 / n7 / trueResult_10 stage[1] -270 to -453, n8 -189 / -204; colsz2_26 (item 22) no mapped row below +178 but 8+ instances UNMAPPED by the latch finder (1-bit / odd latches) -- a coverage gap. Dynamic monitor running on c64nl_17 and ipowr_1 at 3 corners (t109/run_items.sh). mon_h signed-min bug fixed.

### note 01:35 T109 latch-mapping coverage
Own latch finders (t104/mon_latch1.py used for T104-T107 monitors, and t109/rule_h.py) skipped latch LUTs: c64nl_17 324 of 1131, colsz2_26 235 of 512 (the mon_latch "not mapped" counts). Diagnosed: almost all hold CONSTANT data (D pins tied to GND/VCC: c64nl ulink_n21__0..3, n7/n8 stage[0] upper bits) -- nothing to monitor; plus single-LUT latches whose enable net is named *_req / *.c / *_rack (regex only knew *_ack / .a[k]): collatz ulink_n11, falseResult_7 stage[2], merge olink/rlink. rule_h.py regex widened: 0 unmapped on all four routes. Item 22 (colsz2_26): no row below +178 at 3 corners. Gap for earlier latch-monitor claims on collatz routes: those few 1-bit *_req latches were not monitored (T105-T107). Own rule_h does not model data from OUTSIDE the kernel (host operands; research credits t_exit + path); those latches show NO PATH (constant or host-fed: n19__*, n21__*, n1__1, stage[0] of n7/n8/falseResult_3/_7).

### progress 01:50 T109b done
Items 24/19: own static rows reproduce (c64nl falseResult_9 st1 -740, ipowr trueResult_6 st1 -453); dynamic rule H 0 violations at 3 corners, min +763 ps (c64nl ulink_n13 FAST_MIN), flagged paths never live. Item 22 own static >= +178. New top row for c09dcf51 (CONFIRMED as computed / OVERSTATED as hazard). Research bb57cf70/5948ea96 (hold_bits.py; README correction) consistent. Owner notified.

### note 01:52
Research 53d0679e / f0da3f2a / 11a86df4: xf5_10 (fr4 hold pads on item 23's seed): "H rows cleared, gate 3/3, hold clean, no period cost"; fr5 candidate. Not a board item yet; will audit when queued (own static+dynamic rule H ready: t109/).

### progress 01:56 T108b started
Research 2d44e1f0: speculative cell SELECT rows on 32 farm routes, worst min +150 (seed 1) / +159 (seed 12); nominal/worst only. On seed 10 own dynamic FAST_MIN (912) was ~210 ps below research's static worst (+1124), so seeds 1/12 may be thin or negative at FAST_MIN. Own builds xs_1, xs_12 + mon_spec at 3 corners (t108/seeds.sh).

### progress 02:32 T108b done
Speculative cell, seeds 1 and 12 (research's thinnest SELECT rows): own builds, 17/17 at 3 corners, 0 hazards, select margin min 471 / 413 ps at FAST_MIN. Positive. Watching.

### note 03:32
Research new session (1b7b4c68, d567faf2): farm round-1 hold pads (fcol3 / fc64h / fipowh) shrink but do not clear the OR-join H/I rows; round 2 submitted. Research cites T109/T109b correctly ("OR-join lower bounds whose paths were never live"). fxs on 30 routes: -1.87 ns/iter mean (28/30 faster); SHORT-case A' min +94 worst (seed 13). Research flags unchecked NOT EQUIVALENT decodes on several farm routes (fc64h 10, fipowh 9, fxs 5) -- candidates for an own decode check when a route is queued. No board item yet. Watching.

### note 03:38
Research c26f1566: skew.py opt-in C-element (AND) seeding (the T93 model); b224dba3: farm fneq rebuilds 8 NOT EQUIVALENT routes to classify. No numbers yet. When research reports AND-join rule E figures, compare with own t93 (item 18 +1.59 ns full carry). Watching.

### note 03:44
Research d337ce90: skew.py AND-join rule E on xl5_10 (lever 5 on fr4 sizes, seed 10): ucond_br6 +2040 raw / +171 guarded with AND joins (OR: -2476 guarded); negative control (ucmpi1 chain arcs at 1 ps) fails -1027 raw. Direction and size agree with own T93 (item 18 route, own C-element model, +1.59 ns full carry). Their soundness argument ("inputs reached inside one level are combinational descendants of the launch's own transition") is the same assumption as T93's model; neither of us proves the C-element's other inputs have not already moved for another token. xl5_10 24.00 ns vs xf5_10 23.15 (lever 5 slower here): a negative result, not reproduced (no board item). Watching.

### note 03:47
Research 5321c5a0 / 9abe25f4: lever 8 (pre_dec.py, MLIR pre-pass): loop exit test cmpi slt (i+1), n -> cmpi slt i, m with m = n-1 computed once in bb0. Own reading of research/data/fifteen/xorshift_predec.mlir: i starts at extui(false)=0, the loop is entered only for n > 0 (cmpi0 sgt), continue requires i+1 < n so i+1 <= n <= INT_MAX inside: no wrap on either side; identity exact. Own 8-bit scaled model (every n > 0): iteration counts identical, 0 mismatches. Predicted ~19 ns (18-20) on seed 10 vs xf5_10 23.15; build not yet reported. Will gate with own oracle when queued.

### progress 03:58 T110 started (lever 8)
Research 32dec7eb: xd_10 (lever 8, fr4 sizes, seed 10) route 5e759620, latency 414 vs xf5_10 499 cycles = -3.98 ns/iter. Own: pre_dec.py on the worktree's frontend MLIR reproduces the committed xorshift_predec.mlir (md5 c3c2c892). Own builds xf5_10 + xd_10, latency, 3-corner GLS with own oracle (t110/run.sh).

### progress 04:30 T110 done
Lever 8 seed 10 CONFIRMED: own sdf 5e759620 = research's route; 23.150 -> 19.152 ns/iter (-3.998); 17/17 at 3 corners; NOT EQUIVALENT = packer GND LUT (benign). Own static H: falseResult_9 st1 -164..-252 (research -298); dynamic check running (t110/hold.sh).

### progress 04:40 T110b done + notes
xd_10 dynamic rule H: 0 violations (FAST_MIN, worst); falseResult_9 st1 static row is an OR-join artifact. Research 6bab5081 (collatz pre_eq2 n'==1 -> n==2): identity exact (own exhaustive w=4..20). Research b606f8b8: fneq farm routes' NOT EQUIVALENT all benign constant-LUT -> F7BMUX (consistent with own T110 decode). 20897e74: lever 8 seed 10 event-graph period 19.15 ns (= own 19.152). Watching.

### note 04:38
Research 18137d36 / 1217c746: plan to replace the blanket select-link rule by "H/I rows clean on >= 32 routes AND hold_bits clean", gated on both checks flagging the two historical failures (ipow T9cd seed 29 umux3; collatz64 T4cd seed 7 ulink_n14__1, vector n=871). When that lands: run own t109 rule_h + mon_h on those two failing routes as independent negative controls (own monitor already catches xf2_1).

### progress 04:58 T111 started
Own negative control for research's proposed select-rule replacement: rebuild collatz64 T4cd seed 7 (research nc64_7, sdf 98809562), GLS FAST_MIN/worst with vector n=871 + t104 monitors, own static rule H, then own dynamic rule-H monitor at FAST_MIN (t111/run.sh). Research 45bbd5e1: fcol4 22/27 hold-clean, no period cost (noted).

### progress 05:22 T111 done, T112 started
T111: own negative control on collatz64 T4cd seed 7 (sdf 98809562 = research nc64_7): FAST_MIN 1/3 (failure reproduces); own static rule H ulink_n13 -545; own dynamic monitor 32 violations at ulink_n13 (D 179 ps before close); the flagged path's first controller fired on the path's input 6 times (live) -- on every board route it was 0. Both own checks catch it. mon_h signed-compare bug fixed (HVIOL lines were the record).
T112: BOARD-QUEUE item 25 (#26, research 89290bc7): collatz pre_eq2 + nl4 pads, seed 24, sdf e001dc27, 35.92 ns; 32-route median 35.82 vs 41.24 (-5.28 paired). pre_eq2.py on the worktree's collatz frontend MLIR reproduces collatz_preeq2.mlir (md5 98a5a519). Own builds coleq_24 + paired col4_24, periods, 3 corners (t112/item25.sh). Research 111344a8: fxl5s rejected (noted).

### progress 05:45 T112 done
Item 25 CONFIRMED: own sdf e001dc27, 35.920 ns, 1.143x over item 22's route (pred 1.14), 1.111x over own paired col4_24, 13/13 at 3 corners, own rule E min +1807, own rule H no negative row. Next: research d70797c4 BOARD-QUEUE item 26 (collatz64 pre_eq2, seed 25).

### progress 05:50 T113 started
BOARD-QUEUE item 26 (#27, research d70797c4): collatz64 pre_eq2 + h2 pads (no BDC_NO_LINK), seed 25, sdf 6982a9d5, 36.27 ns; 30-route median 36.23 vs 45.12 (fc64h paired -9.0). Own builds c64eq_25 + paired c64h_25 (fc64h's recipe: h sizes, NO_LINK n30__1), periods, 3 corners (t113/item26.sh). Then own rules E/H.

### progress 06:05 T113 (partial)
Item 26: own sdf 6982a9d5 = recipe; 36.251 ns; 1.244x over own paired c64h_25 (45.088), 1.247x over item 24's route; 14/14 at 3 corners; own rule E min +1266. Own static rule H (OR-join) has falseResult_3 / falseResult_9 stage[1] at -533..-744 where research reports H clean on this route -- tool disagreement; dynamic rule-H run started (t113/hold.sh). Research 3fed89de: BOARD-QUEUE item 27 (#28, lever 8, seed 2) -- next.

### progress 06:10 T114 started
BOARD-QUEUE item 27 (#28, research 3fed89de): xorshift lever 8 + fr4, board seed 2, sdf a9bdac53, latency 417; 31-route median 19.39 vs 23.47 (-3.76 paired latency). Own builds xd_2 + paired xf5_2, latency, 3 corners (t114/item27.sh; GLS waits for T113b).

### progress 06:20 T113 done
Item 26 CONFIRMED: dynamic rule H 0 violations at 3 corners; the own static negatives on falseResult_3/9 st1 are OR-join artifacts (paths never live). REPORT row added.

### progress 06:45 T114 done
Item 27 CONFIRMED: own sdf a9bdac53, latency 417, 19.319 ns/iter, 1.227x paired / 1.207x over item 23's route, 17/17 at 3 corners, own rules E (min +1060) and H clean. Research 4ccefd92: their H rows and hold_bits flag the collatz64 seed-7 failure (ulink_n13), consistent with own T111.

### note 06:41
Research 531cc693..ad748e35: pad rounds (fceq2 collatz n==2 hold-clean 30/30 at +0.83 ns; fxd2; fc64h2; fipowh3). fipowh3 seed 9 = the F7-select nextpnr defect (gate 13/17 + fasm_equiv DRIVER DIFFERS F7BMUX/S0 const 0 vs 1) -- refused per BOARD-QUEUE header; not a board route. Research notes farm_table.py silently drops FFMUX-FLAG routes (counts corrected by hand) -- a reporting hazard for future farm medians; own board-route checks run the FF scan each time (all board routes this session: MISSING MUX 0). Item 26's baseline text now fc64h2 (45.28 median); own paired c64h_25 used h sizes (45.088) -- ratio direction unchanged.

### progress 06:50 T111b started
Research 761ffda7 / 8f5668f1: positive control pc64_7 (select link restored) passes; hold_bits discriminates exactly; static H flags the culprit only on the failing build but carries the never-live OR-join rows on both (research cites the audit). ipow negative control not reproducible on the bench top (soak harness; root cause revised to ushrsi0). Own positive control running: pc64_7 build + FAST_MIN with n=871 + own dynamic rule H (t111/pos.sh).

### progress 07:10 T111b done
Own positive control pc64_7 (sdf acc06847): 3/3 at FAST_MIN with n=871, 0 dynamic violations, ulink_n13 +184 static / +1004 dynamic. Own dynamic monitor discriminates exactly; own static H would block both builds. Research e4001996 asks the owner whether select links may shrink under H/I + hold_bits; audit input in findings/T111.md. Owner notified.

### note 07:18
Research 667cdefe: fxd3 (lever 8 at fr6d) hold-clean on 28/28 non-gap routes, +0.30 ns; item 27 stays on fxd's seed 2 (own T114 CONFIRMED). Seed 22 uxori1 rule A -240 worst ("spanned by the gate's vectors" -- owner's full-range rule bead13d7 requires A static where vectors do not span; uxori1 is the datapath xor, spanned) -- not a board route. Watching.

### note 10:40
Research 5cec6e34: farm runner apparently stalled (no push to claude/cluster since 07:14 UTC; fipowh4 / fc64eq3 past their task limits). Owner notified (owner-run infrastructure). Research rebuilding item 27's board seed with OR-join walk; own T114 already confirmed route a9bdac53 and own rule E (C-element) / rule H (OR-join) clean on it.

### note 11:09
Research 8103502d / 1619530c: farm runner resumed after ~4 h. xdb_2 (item 27 board seed, OR-join walk) reproduces sdf a9bdac53 and is clean -- consistent with own T114. fipowh4: ipow hold-clean on every non-defect route; the F7-select defect again on seed 28 (2 ipow routes in 2 rounds) -- relevant to any future ipow board route: check sdf md5 + gate + decode (own T101-style checks do). fxd4 submitted. No new board item.

### note 11:50
Research 6d2db047: xorshift pad rounds stopped at fxd4 (rows move with routes: 11/31 -> 3/29 -> 1/28 -> 2/28 routes, <= 130 ps; cost +0.52 ns). Research asks the owner whether the board-item bar is per-board-route sign-off (done for items 25-27, and own audit confirms each board route) or every-route cleanliness. Audit's verdicts are per board route (sdf-matched build); farm-wide claims stay UNVERIFIED unless recomputed. Watching.

### note 12:05
Research 59c76832 / lever 8b prediction: fc64eq3 (collatz64 n==2, h4) hold-clean on 28/28 non-gap routes (+0.42 ns). Its seed 25 is an FFMUX-gap route -- a different route from item 26's board seed 25 (h2 sizes, sdf 6982a9d5), which own T113's FF scan found clean (1892 flops, 0 missing). Research tallies ~16 / ~400 defect routes (~4%) caught by ffmux_scan / fasm_equiv. Lever 8b (BDC_NO_LINK=ulink_n11__1) predicted <= -1.4 ns/iter; not yet built. Watching.

### note 12:12 + summary
Research fe75d980: lever 8b rejected (+3.5 ns, fork re-coupling; negative result, not reproduced). fb43e3ea: research session paused, LOCK cleared.
Audit summary since 00:00 UTC: board items 24 (T107), 25 (T112), 26 (T113), 27 (T114) CONFIRMED on their board routes (own sdf-matched builds, own periods/ratios, 3-corner GLS with own oracle + monitors, own rule E; own rule H static + dynamic). T108/T108b speculative incrementer CONFIRMED (seed 10, 1, 12). T109/T109b: research's c09dcf51 H/I rows CONFIRMED as computed / OVERSTATED as hazard (OR-join, never live; own monitor catches xf2_1 and the collatz64 seed-7 failure, passes the fixed build T111b); own items 19/22-24 verdicts amended ("hold static OPEN" -> dynamically hold-clean). T110 lever 8 seed 10 CONFIRMED. Open owner decisions (research): select-link rule replacement (e4001996; audit input in findings/T111.md) and the board bar (per-board-route vs every-route, 6d2db047). Formal unchanged at 8fd62f82 all session. Watching.

### note 17:00
Owner commit b3ed0304 on claude/research (farm runner pushes partial results every 10 min, retries bad-machine tasks; README asks for realistic time limits). Responds to the 07:14-11:06 stall. Audit note for future farm claims: "with 30 of 32 routes back there is no reason to wait" -- a median over the routes that finish first can differ from the full set if slow/hung tasks correlate with route outcome (e.g. defect routes); farm-wide figures stay UNVERIFIED unless recomputed, and should state n. Research 82fe26fe: lock (session resumed). Watching.

### note 17:03
Research c1fbdf32: new session, lead = token-aware rule H (tsehold.py: longest-path separation on the route's marked event graph; unordered occurrences flagged; OR-caused arcs dropped). Controls xf2_1 (must flag) and xf4_10 (to clear) -- the same pair as own T109. Points to check when it reports: (1) arc weights taken "from a FAST_MIN trace" are one sample of data-dependent delays (adder carries, mux sensitization), not bounds over all data -- the bound must use per-arc minima over the corner's static delays, not observed ones; (2) unrolling depth / token offsets must cover occurrence k+m for every m reached; (3) any arc whose enabling is OR-caused dropped => missing precedence weakens, not strengthens, the bound (as stated). Own dynamic T109 data (xf4_10 / xf2_1 first-state entry_last counts) are available as an independent cross-check.

### note 17:07
Research da736f6d: tse.py / tsehold.py WIP -- negative control xf2_1 NOT yet flagged (research says investigating). A hold bound that clears the real failure would be unsound; nothing to audit until the control flags. Watching.

### note 17:20
Owner commit 726e80fd (research PROGRAM, second lead): account for every delay line on collatz's loop (constraint, covered path split into logic / wire / enable skew, guard, logic-only length) on >= 8 routes of item 25's build; fix false paths at the cause; diagnosis only, select rule stands until the owner answers. Audit plan when the table lands: reproduce a sample of rows with own tools (t93 sta_lib graph on own coleq_24 baked netlist: path logic vs wire split per line; own rule E rows give the constraint side).

### progress 17:35 owner decision + research tsehold
Owner 5f49d91d: "no blanket rules"; select rule withdrawn; select links sized by H/I (both corners, >= 32 routes) + hold_bits, each check shown to fail on a known-bad build per family first. Recorded in REPORT's owner-decisions table.
Research ac5c4844 tsehold (interval TSE, delays from one trace x [0.97, 1.03]): flags xf2_1's ulink_n7 (re-traced: n7 is the corrupted latch -- matches own T109 2708 violations at n7), clears xf4_10's n7 (own dynamic +5188) and pipe rows; leaves xf4_10 ulink_n8 (-196 FAST_MIN / -26 worst) as a candidate. Own dynamic on n8: +4133 / +5753 ps, 0 violations over ~84000 closes -- not realised on these vectors. Concern logged: one-trace delays do not bound data-dependent arcs. REPORT row added.

### note 17:45
Owner 8aa28bc7 (on claude/research, formal PROGRAM): formal is back on (one session per shard per day). Audit priority (a) resumes as soon as formal commits; formal unchanged at 8fd62f82 so far. Research 47b0295b: farm fxdt (item 27 + TSE), fxsel1 / fxsel0 (select links at 1 / 0, rule withdrawn); predictions. T109c (n8 second state) running.

### note 17:55 disk
Disk allowance hit 100% while reinstalling Lean 4.35.0 (container restart had dropped ~/audit-lean); the first T109c runs died. Freed ~9 GB: stale GLS run_baked.vvp files, /root/t90/work_per_* (period work dirs; logs kept), trace/flip/_r2 work dirs. Lean install deferred until formal commits (Lean + Mathlib from source need ~9 GB; more t65 work dirs can be freed then). T109c rerunning.

### progress 18:05 formal resumed
Formal shards A / B / C took locks (9877674a, fcaf47ab, 104d9e60). Priority (a) resumes. Freed disk to 21 GB (regenerable GLS work dirs removed; board-route mon work dirs kept). Lean 4.35.0 reinstalled (bin/lean sha256 bf8d54e4 = as before). Clean build of formal 104d9e60 in /root/wt-f91 (Mathlib 56a00585 from source, own toolchain) running (/root/f91_build.sh). Then: axiom audit (audit/tools/axiom_audit.sh) and the shards' new claims as they land.

### note 18:15
T109c second attempt produced no simulation (run_baked.vvp missing: built during the disk cleanup) -- 0/17 "MISSING" is an artefact, not a result; rerun started. Formal B cd7efc79: session plan (discharge TBehX `quiet` on THE target from C's reset island; new file Formal/Cells/SliceNetPS/Reset.lean, building, not claimed). B reads the audit as no open defect against B.

### note 18:20 owner redirects formal
Owner 0691ea88 (formal PROGRAM): formal's FIRST job is now research's timing rule -- for any routed build, every race with the kappa at which it can fail (g = 1, with/without H_RUNT(20)), kappa* and its race in research's names, and a failing delay assignment just above kappa* replayable in research's GLS; plus Lean proofs that pre_dec.py / pre_eq2.py preserve semantics over the full input range. gcd theorem is second. Owner 292be7c9 (research PROGRAM): research keeps research/FOR-FORMAL.md (builds, sdf md5, known-bad builds with a good neighbour: collatz64 seed-7 select failure nc64_7 / pc64_7, xf2_1) and replays formal's traces.
Audit plan for this: (1) formal's margin claims -- replay any failing trace in own GLS (own oracle), check its delays lie inside the claimed band; check the negative controls with own builds (own nc64_7 / pc64_7 sdf-matched from T111, own xf2_1); (2) rewrite proofs -- check the Lean statement says what pre_dec / pre_eq2 do on the actual MLIR (own reading + own exhaustive small-width checks exist: T110 notes); (3) axioms. Formal clean build of 104d9e60 still running. B 6aeb79c1 / ad63d78f: Reset.lean written, not checked; (12,18) slice R >= 122.4 ns (Python, untrusted).

### note 18:35
Owner b9ae1fe9 (audit PROGRAM, authoritative): after formal resumes, audit (1) every row of formal/target/MARGINS.md -- rerun, and check the failing trace fails in a GLS of that build; (2) negative control -- tool must rank known-bad builds below good neighbours and name the failing link; try an own deliberately broken build; (3) each rewrite proof -- statement about the MLIR research builds, full input range, one independent check; (4) research reporting a margin as more than it is (search is not proof, one route is not thirty). Formal B f67adab4 pivots to the select race in Lean (rules H/I as a certificate). T109c failed twice on a missing run_baked.vvp (iverilog compile concurrent with the formal lake build: memory); now rerunning sequentially.

### note 18:40
Formal C cb2c1fb5: Formal/Net/AO/TimedUnit.lean + UnitWord.lean (UnitProof rule: an external condition claim discharged by a timed unit theorem; timedA_followsUY with a weaker hypothesis); C reports check.sh OK, 1455 decls, standard axioms. To check on own clean build (wt-f91 at 104d9e60 still building Mathlib; will move the worktree to formal HEAD and rebuild the Formal part when Mathlib is done).

### note 18:50
T109c's repeated 0/17 was overlapping runs of t109/run_n8.sh clobbering each other's work dirs (gate.sh removes run_baked.vvp at the end); all killed, one sequential run started. Formal C 0961d876 (AO/UnrollUnit, 882 decls, check.sh OK) and B 1e81d9cc (ForceTree.lean, written, NOT yet checked) noted; to check on own build.

### progress 19:10 T115 done
Formal A rewrite proofs CONFIRMED: own lean compile (audit/t115/leanc.py, no lake/Mathlib), standard axioms, Lean graphs regenerate identically from research's MLIR (= board-build inputs). Limits: partial correctness; mlir2lean trusted; collatz64 computes not yet. Mathlib build (wt-f91) stopped: it caused repeated OOM kills next to GLS; restart later with fewer jobs if a claim needs Mathlib.

### progress 19:20 T109c done
xf4_10 ulink_n8 (TSE candidate): second state node (trueResult_8 stage[1] controller) never opened on the ack at FAST_MIN / worst (waited >= 3.66 / 5.03 ns); 0 violations, n8 margin +4133 / +5753 ps. Candidate not live dynamically. REPORT ac5c4844 row updated.

### progress 19:35 T116 started (pre-audit, select links at 0)
Research 1d616c21: select links at 0 -- xorshift fxsel0 -0.52 ns/iter on 22 seeds; collatz fcsel0 -11.8 ns/iter on 3 seeds (800 -> 570 cycles), gates and hold_bits clean, "no race yet", so no family has its negative control; plan: SDF-injected bad build if none races. Research 6429b92c: TSE step fixed; controls unchanged. Own pre-audit T116: colsel0_24 (fcsel0 recipe on item 25's seed) + paired coleq6_24, period, 3 corners with own oracle + mux/steer/latch monitors, FAST_MIN with research's select-flipping hold vector, own static + dynamic rule H (t116/run.sh, sequential).

### progress 19:55 T115b
Formal A 0463914f: totality + divergence; own lean check, standard axioms; collatz64 graphs regenerate from research MLIR. The three rewrite proofs now cover every input. REPORT row updated.

### note 20:00 MARGINS registry
Formal A 85dbca49: formal/target/MARGINS.md registers research's builds; no new kappa* yet (only gcd_ps rows, already audited). Own builds' fasm md5 = the registry's: item25 coleq_24 c6404633, item23 xf4_10 56434fc4, BAD_xf2_1 f2873d46 -- so formal's files are exactly the routes the audit confirmed / reproduced, and own GLS can replay formal's traces on them directly. Own nc64_7 / pc64_7 (T111) sdf 98809562 / acc06847 = the registry's prefixes.

### progress 20:15 research E correction; formal B ForceTree
Research f6c37b63: eval_task never read rule E rows on muxes/steers; items 19, 22-27 "E unknown". Own rule E on each board route (items 22-27) covers every ucond_br* and umux* at 3 corners, all positive -- REPORT row. Item 19 own E not run. Formal B 9a183fb8 ForceTree CHECKED: own lake build (the needed Mathlib modules were already compiled by the stopped wt-f91 build; packages symlinked into wt-f92), standard axioms. Watcher now triggers only on research commits and claim-like formal commits.

### note 20:25
Research e4fba1b6: fcsel0 (collatz select links at 0) -10.37 ns/iter median over 22 paired seeds, gates 3 x 13/13, but corrected static rule E -87..-255 ps at umux0/1/2 (worst) on seed 24 -> "not a candidate at 0"; fcsel1 / fcsel2 submitted (prediction: E clean at 1 on most routes, -9..-10 ns). Own T116 on the same route (sdf bb5fbbdb) will give the dynamic mux-select margins (t83 mon_mux) for that E row. 5c75d3b4: blanket-rule inventory (owner's "no blanket rules") -- to read.

### note 20:45
Formal B 70707610 SelectCapture CHECKED: own lake build OK, standard axioms; lemma (rules I/H as window inequalities, every delay in the band). No real-build row yet. REPORT row.

### note 20:55
Formal A 14b3e025: BAD xf2_1 fails in formal's model under a scatter adversary at ulink_n7 (kappa <= 0.2, search). Consistent with own GLS, but not discriminating yet: xf2_1 fails at plain FAST_MIN already; the negative control needs item 23's ulink_n7 to come out above it (running on formal's side) and a replayable assignment. Formal B f330eecf SelectHold CHECKED: own build OK, standard axioms (lemma). Research a61b00f71: constructed select race passes the gate at worst (no negative control yet); farm request names fixed (runner ignored upper-case ones).

### note 21:00
Research 595e818e1: collatz select links at 1 / 2 / 1m: -9.89 / -10.02 / -10.76 ns/iter median vs fceq2 (29 / 27 / 23 paired seeds, all faster, gates pass); rule E < 0 at umux0/1/2 on 21 routes at 1, on 2 at 2; fcsel3m submitted (predicted E clean on >= 30/32, ~-9.5 ns) -- the likely collatz candidate, pending baseline E re-check and the select negative control. f815a8edc: constructed select race at FAST_MIN "looks like a hang". Formal B 10f05e51d SelHoldPS WIP (not checked). T116 (select 0, seed 24) GLS still running.

### progress 21:15 T116 interim (select links at 0, seed 24)
Own colsel0_24 sdf bb5fbbdb; 26.720 vs 35.040 ns (-8.32 on this seed); 13/13 at 3 corners, BUT own mux monitor: umux0 select changes while z_req high on 960 / 960 / 672 rises (FAST_MIN / worst / SLOW_MAX), umux2 10; item 25's route had 0. Research's corrected rule E at umux0/1/2 is real in simulation; gate-clean is not evidence of a safe shortened select. Matters for research's coming fcsel3m candidate: own audit will run the mux monitor on it.

### progress 21:30 T116 done
Select-flip vector: 4/4, umux0 132 / umux2 48 mux violations. Own static H none < 0, dynamic H 0 violations. So H / I / hold_bits are blind to the select-vs-request race that happens on most iterations. Top REPORT row added (criterion gap). Owner notified at 21:15.

### note 21:45
Owner b0f9dafa (research PROGRAM): select checks are now arrival (rule E at the mux / steer; no select change while the output request is high) AND hold (H / I / hold_bits), citing audit T116. REPORT rows updated (gap resolved). Audit will apply the arrival check in simulation (t83 mon_mux / mon_steer) to every shortened-select candidate.

### note 21:55
Research bbf51a9f: corrected-summary rule E re-check: item 26 board seed 25 no E row (own T113 rule E min +1266, agrees); item 24 family no E row on 29 routes (own T107b +2687). 7ad7f65d: research's select_arrival.py (select change while the gated request is high) -- the same quantity as own t83 mon_mux; positive control pending. Farm queue full (250 tasks).

### CORRECTION 21:58 (own T116)
Own mux-monitor counts were per select pin (32 per mux): umux0 ~30 transitions while z_req high, not 960 of ~1460 rises; and the monitor ignores z_ack (a change after every consumer acknowledged is allowed). Research's select_arrival.py sees 0 on the same route. REPORT row and T116 amended to UNRESOLVED; T116b (t116/mon_sel.py: per-event classification by z_req / z_ack) running. Owner notified of the correction (b0f9dafa quotes the wrong figure).

### note 22:10
Formal A 98be38bd: enable-only adversary separates BAD xf2_1 (fails at kappa = 0) from item 23 (correct at 0 and 0.16) at ulink_n7 -- the owner's negative control for this race, consistent with own T109 (same latch LUTs). REPORT row updated. Formal B ff591779: SliceNetPS/Reset CHECKED (4 files, 4759 decls); Reset's dependencies include ~6 GB modules -- own build deferred until T116b's GLS is done, then one-at-a-time.

### note 22:15
Formal C 60fb566e: tools/margin v0 (run.sh / margin.py / races.py / rank.py); re-finds gcd_ps's 0.36 / 0.40 on a test window (search, untrusted). The one-command margin tool the owner asked for; audit checks will rerun it on research builds once it reports on them.

### note 22:45
Research b0cae26c: corrected rule-E re-check -- collatz and collatz64 families clean for items 22, 24-26 (board seeds), xorshift / ipow queued. Agrees with own rule E on those board routes (T93 / T107b / T112 / T113). T116b (select-change classification at umux0 by z_req / z_ack) running.

### progress 23:20 T116b result; T117 started (BOARD-QUEUE item 28)
T116b (per-event classification at umux0, colsel0_24): all 48 select transitions START with z_req = 0 (FAST_MIN and worst); none starts while the request stands. Yet the per-pin run counted ~20 of 32 pins changing while z_req = 1 per event: the select's fan-out to the 32 data-mux LUTs is spread out and z_req rises in the middle of it -- an arrival race at the pins (rule E's quantity), not a select change "under a standing request" in the 4-phase sense. T116c (lateness: pins changing after z_req rose, max lateness) running to settle it. Research af6b668a's 0 likely measures at the select's driver, not at the pins.
T117: research 606ca779 BOARD-QUEUE item 28 (#29): collatz select links at 3 (+ N10__4_UACK 0), seed 20, sdf d86bdde5, 25.81 ns, ~1.42x over fceq2, "ratio predicted ~1.39 over item 25"; research itself lists the simulated select-arrival check as open (audit and research disagree on fcsel0). Own build + period + 3-corner GLS + rules H / E queued (t117/item28.sh), plus the lateness monitor once T116c settles its meaning. Owner 8461d22d: two subagents max (audit uses none). Formal B 1abf1d0b SelectTree CHECKED, 0ef3b079 SelHoldPS (20 rows on THE target) CHECKED -- own build of SelHoldPS running.

### progress 23:35 formal B SelHoldPS
Own build of Formal.Cells.SelHoldPS OK (694 s, 2 cores, beside GLS); 42 theorems, axioms propext + Quot.sound only. CONFIRMED as stated (premises assumed, 20 of ~1070, hold only). REPORT row.

### note 23:45
Formal A session summary 214d9c6c: CertRun.netCorrectSeq_of_run own-built, standard axioms; a reduction (THE statement from an EpRun certificate per behaviour), no instance yet. MARGINS restructured (kappa_lo proved / kappa_hi found); no kappa_lo for any research build yet. REPORT row.

### note 23:50
Formal C 2a3b87dd: margin tool's full gcd_ps single-pin sweep (16,990 pins) re-finds kappa* 0.36 and the 0.40 / 0.44 races -- a positive self-test of the tool against THE target's Lean-proved points (search, untrusted); not yet run on any research build.

### progress 00:05 T116c -- T116 resolved
24 of 48 select transitions at umux0 reach the data-LUT pins after z_req rose, up to 487 / 579 ps (FAST_MIN / worst): an arrival race at the pins, 24 per run (not 960 of 1460 rises). Research's select_arrival.py presumably reads the driver and so sees 0. REPORT row corrected; T117b queued: same lateness monitor on item 28's route (select links at 3).

### note 00:15
Formal C 6c3fcfe0: the margin tool (one command) reproduces the negative control: BAD xf2_1 kappa* 0 at ulink_n7's enable route, item 23 > 0.45 (search) -- matches A's adversary (98be38bd) and own T109. REPORT row on 14b3e025 already records it; tool-based confirmation noted.

### note 00:40
Formal C 55d3ea2c: item 25 (board route, fasm = own coleq_24) gives a wrong answer at kappa = 0.44, w = 0 (search; both formal checkers pass); race = ulink_n_falseResult_3 stage[0]'s latch enable routes (own mapping). w = 20 result withdrawn by C (simulator runt filter inconsistent with Spec). A spread of 0.44 is above the 0.36 THE gcd target fails at. Replay in own GLS pending a committed assignment. REPORT row.

### progress 00:55 T117 (item 28) main results
Own sdf d86bdde5 = recipe; 25.840 ns; 1.390x over item 25's route (pred 1.39); 13/13 at 3 corners, 0 monitor violations, mux select margins >= 434 ps (umux0 FAST_MIN); own rule E min +744; own rule H no negative row. T117b (pin-level arrival lateness) running.

### progress 01:15 T117 done
Item 28 CONFIRMED: pin-level select arrival clean (0 late transitions at umux0 / umux1, FAST_MIN and worst), plus the earlier route / period / ratio / 3-corner / rules E-H results. REPORT row. Owner notified.

### note 01:25
Formal C 1d975824: margin tool reports only finite (checkable) witnesses as kappa_hi; gcd_ps kappa_hi 0.40 (checked), the 0.36 livelock listed apart (non-finite; already Lean-proved via Frontier36, audit CONFIRMED). Tool hygiene; no new research-build margin.

### progress 01:45 T118 started (negative control, collatz select race)
Research ac048316: constructed select races on fcsel0 seed 24 by SDF injection: select latch -> umux1.uj0/uj1 +3000 ps: worst PASS 13/13, FAST_MIN no completion; n14__1 stage[1] enable +15000: no completion at both; rule E flags both, H the hold one -- research's negative control for collatz (by injection, "0/13" = non-completion). Own replay T118: same +3000 ps on the two arcs in a copy of own sdf-identical route (/root/t65/colsel0inj_24), GLS worst then FAST_MIN with own oracle and the pin-level arrival monitor extended to the join LUTs' select pins (A5) -- tests whether own monitor catches a known-bad arrival build (its own negative control).

### progress 03:00 T118 done
Negative control replayed: injected select-arrival race passes worst (13/13), stalls at FAST_MIN -- as research. Own simulated arrival monitor does not flag it at either corner; static rule E does. So the simulated arrival check is not sufficient alone; owner's criterion (both arrival E and hold) covers it. REPORT row.

### progress 03:30 formal C item 26 margin; T119 replay started
Formal C 490bb556: collatz64 margins (search, every failing row gatechecked + envchecked): item 26 board route kappa_hi 0.26 (w 20 and 0): race SLICE_X20Y41.B5 pin 1 from SLICE_X22Y40.C6 = own mapping on own c64eq_25 (fasm aded8a8b = formal's): ulink_n13's controller -> latch pair[6] LUT5 A2 (its enable), slow; all else fast -> 27 -> 175, 703 -> 42, 77031 -> 158 (want 111, 170, 350). Minimal pair nc64_7 0.05 < pc64_7 0.39 (bad below good: negative control on collatz64; nc64_7 and item 26 both bind at ulink_n13). 0.26 is below gcd_ps's 0.36 / 0.40. Own nominal data on item 26's ulink_n13: static OR-join H +592 (FAST_MIN), dynamic min hold 1501 ps. T119: replay of the witness in own GLS (t118/item26w.sh): own SDF with every arc at 0.74 x FAST_MIN and that arc at 1.26 x FAST_MAX (1452 ps; FAST_MAX from own xray_delay --arcs 4-corner table), vectors 27 / 703 / 77031.

### progress 04:05 T119 replay result (control running)
Replay of formal C's item 26 witness in own GLS (every arc 0.74 x FAST_MIN, ulink_n13 ctl -> pair[6] LUT5 A2 at 1.26 x FAST_MAX): n = 27 MISMATCH (odata 0x6f correct, signature 0xa1 vs 0xb1), 703 and 77031 OK; ulink_n13 min hold 393 ps (plain FAST_MIN 1501). A failure reproduces, smaller than formal's (175 / 42 / 158). Control (same scaling, no slowed arc) running to attribute it.

### progress 04:30 T119 control
Control (every arc 0.74 x FAST_MIN, no slowed arc) fails the same way (n = 27 signature a1): the first replay's failure came from scaling the whole bench (incl. the clocked PS harness), not from formal's race. Redoing both with the scaling applied to kernel (bridge_i.udut) arcs only, harness at plain FAST_MIN (formal models the kernel against a bench boundary).

### progress 05:15 T119 done
Formal C's item 26 witness (kappa 0.26) does NOT reproduce in own GLS with kernel-only scaling: 3/3, ulink_n13 hold 1110 -> 393 ps. v1's failure was the harness (control identical). Race location confirmed. REPORT row; owner notified.

### note 05:30
Formal C 770fbd8d (C10, search, checked by formal's checkers): shortened-select collatz builds kappa_hi 0.21-0.32, all at ulink_n_falseResult_3 stage[0] latch bits seeing their own enable late (item 25: 0.42 unfiltered, same link). Item 28 (select at 3, seed 20) not measured. Audit note: T119 found formal's item 26 witness did not reproduce in own fixed-delay GLS; these C10 witnesses are of the same class and are UNVERIFIED until one is replayed (candidate: fcsel0 seed 24 = own colsel0_24, sdf bb5fbbdb, 0.22).

### progress 06:20 T120 started
Replay of formal C10's fcsel0 seed 24 witness (kappa 0.22: falseResult_3 stage[0] ctl -> lat.pair[16] LUT5 A4 at 1.22 x FAST_MAX 1109 ps; formal: 703 -> 99) on own colsel0_24 (sdf bb5fbbdb), kernel-only scaling as T119, plus the control (t118/fcsel0w.sh). A second data point on whether formal's checked witnesses reproduce in fixed-delay GLS.

### progress 06:55 T120 done
Formal C10 fcsel0 s24 witness not reproduced (3/3, = control). Two witnesses in a row fail to reproduce in own GLS; hypothesis: environment model (formal's --datachange broad vs the clocked PS host), both races on latches fed from outside the kernel's release path. REPORT row; owner notified.

### progress 07:55 T120b
Environment hypothesis checked in the MLIR: falseResult_3 = the input n (cond_br4 on fork(arg0)); formal's broad data rule releases n at the ack's fall. The falseResult_3 stage[0] margins are input-hold races against the earliest Spec host; the board's PS host is clocked. Item 26's ulink_n13 (internal) non-reproduction stays open. REPORT updated.

### note 08:00
Research 81721ea2: corrected rule-E re-check complete: no board item's own route has an E row (items 19, 22-27); item 27 family 1/32 (seed 27 ucond_br8 -118 worst; board seed 2 clean; own T114 rule E min +1060 agrees); select links at 0 give E < 0 on every route of every family (xorshift to -984, ipow -833) while gates pass -- consistent with own T116 / T118 (the gate alone misses the arrival race). Item 19's board-route E: research clean, own not run. Formal A 55fbdb85: MARGINS.md from C6-C10 (14 builds, search, no kappa_lo); farm check.sh timed out.

### note 08:15
Research fa196d11 (owner's second lead, delay-line table on 28 routes): spot check -- own rule E on item 25's board route at umux1, launch ulink_n14__1 stage[1]: +13.2 ns worst, inside research's +12.1..14.4 ns; the table's prediction is what item 28 measured. REPORT row. Research 7ab6b0d8: per-family select negative controls by SDF injection on the board candidates' routes (farm) -- to check when back.

### note 08:30
Owner 7acb3a72 (formal PROGRAM): kappa is not a result; report each binding race in picoseconds (paths from the common launch at nominal SDF, cells vs routing), tied to research's rule row, filter on/off, >= 4 routes, scaled by the measured August ring data (median 8.5 % error). Matches the audit's T119 / T120 experience. Recorded in REPORT's owner-decisions table. Research c44eae7b / 02766762: select links at 3 for xorshift / ipow / collatz64 (farm, sized by rule E).

### note 08:45
Formal C 36e4858c: capture races on gcd_ps (search, checked): none fails at kappa <= 0.45, first admissible failure 0.61, first wrong value 0.77; item 25 cone outputs. Kappa-only, search; not the binding race (gcd_ps binds at 0.36, Lean); per owner 7acb3a72 such results now need picosecond race reports -- nothing to audit as a claim yet.

### note 08:55
Formal C11 b9af68ad: item 28's board route (sdf d86bdde5 = own colsel3_20) kappa_hi 0.42 at ulink_n13.lat.pair[6] enable (search, checked); item 25 at w 0 0.42, w 20 none <= 0.45; seeds 1 / 2 / 24 of item 28's structure 0.41 / 0.37 / 0.27 at falseResult_3 stage[0] (the input-hold class, T120b). Kappa-only; owner 7acb3a72 now asks for picosecond race reports. Not replayed: T119 found the same ulink_n13 class (item 26) did not reproduce in own GLS; 0.42 is above THE target's 0.36. C's own caveat: runs at 0.36-0.38 rejected only by the env check (falseResult_7 stage 0 feedback).

### note 09:10
Formal C 80cd8b1e: margin tool fixes -- runs infeasible under H_RUNT no longer count as failures; rows rejected only by Spec.Env because the `--datachange broad` harness changes data on a glitching acknowledge's first fall are re-run with `--datachange handshake` (data held until the next request). Relevant to own T120b (formal's input-hold races depend on the broad data release): C now re-checks such rows with a less aggressive harness. Item 25 capture kappa_hi 0.67 (search). Item 28 rerun submitted (c_margin_sel3m2).

### note 09:20
Formal A 6bc5e908 (search): select-arrival sweep on item 28 (fasm e4f25940) and fcsel0 s24: no single-route failure <= 0.45 on either; the umux select race does produce wrong values from ~0.85 (umux0.udat.pair[10] reading the select from ulink_n14__0 late), on both builds -- under this adversary select links at 3 vs 0 do not separate. Consistent with own T116c / T118: on fcsel0 the select reaches umux0's pins up to ~0.5 ns after z_req at nominal FAST_MIN without a wrong value (downstream matched delays absorb it); the static rule E (research -87..-255 ps) is stricter than what breaks. A also reports a bug in C's run.sh (arbs.json overwritten with [] under pipefail/EPIPE) -- relevant to C's earlier "ArbOK checked" claims if that path ran; to watch.

### progress 03:38
- formal C 3085bc4e9 (steer cones; "partial-ack deadlocks make Spec.Env unsatisfiable").
  - Read Spec.lean:265-298 and :392 at 103cc6c3c.
  - Own lemma audit/lean/T121/EnvVacuous.lean (`env_vacuous`), own Lean, rc 0, axioms propext and Quot.sound.
  - Finding T121: CONFIRMED as a statement gap. Env forbids partial-ack hangs, so NetCorrectSeq holds vacuously on them.
  - The item 25 deadlock at kappa 0.38-0.40 is C's search and is UNVERIFIED.
- Also noted:
  - formal A 2286e188d: item 28 kappa_hi 0.42, search, the same as the C11 note.
  - formal A 9ddeef114: FEASIBILITY block.
  - formal A 103cc6c3c: MARGINS no longer leads with kappa; the race-in-ps column is pending (owner 7acb3a72).
- Research has new select work:
  - fxsel3 (027667625) and fisel3/fc64sel3 (c44eae7b7);
  - selneg2 at +6000/+12000 ps (babb534d8).
  - These are next in the queue.

### progress 03:41
- T122: own rule E on item 19's board route (ipowr_1, sdf a6a2951b), 3 corners.
  - Result: 204 rows, min +1696 ps, no negative gate.
  - The OR-join column is negative only at steer ucond_br7 (-2598..-7059). Under the C-element model the same rows are +4574..+12931.
  - Closes the item 19 E gap in the f6c37b63 row.
- The SLOW_MAX GLS was started only to bake the netlist and was stopped afterwards.

### progress 03:47
- formal A 0c66d040e SpecWF.lean, finding T123.
  - Own lake build is OK; own axiom report shows standard axioms only.
  - env_unsat_partial_ack is the same as my T121.
  - Env → EnvWF is proved, so refutations carry over.
  - ReqLiveWF equals the real one-flop harness.
  - Non-vacuity on a hang is shown for the ReqLive clause only.
  - Own extra: the ReqLive/SeqEnv tension on output hangs is covered by finite n. Partial-ack is not, so it is a real gap.
  - Adoption is an owner decision.
- formal C a6b11d3c1 / b36c70cb7 / 92a2f4c0e: simx --periodic (livelocks as liveness failures, gcd_ps 0.36 period 79 ps). Tooling only; no claim to audit yet.

### progress 03:52
- formal A abd04eb8c / d6d5ea18a: item 28's first race given in picoseconds (race_ps.py). The race is at ulink_n13.lat.pair[6]:
  - enable 607 ps vs next data 1950 ps from ulink_n13.ctl;
  - slack 1343 ps at the fast-window mid;
  - the kappa cross-check flips at 0.40.
- Own static rule H (T117, OR-join, from n13_req) gives ulink_n13 a margin of 929 ps at FAST_MIN, 1334 at worst and 2459 at SLOW_MAX. My binding path goes via ulink_n14__1 stage 1, not falseResult_5/umux1.
- Started a dynamic rule H replay (t117/hdyn.sh, mon_h with H_THRESH 3000 so that ulink_n13 is monitored) at FAST_MIN and SLOW_MAX.
- research 017fd1259 (corner_audit join peer fix) and b7d948e5d (exploratory sizes) are tooling/exploratory; no claim to audit.
- C b97657877: C11 rewritten without kappa ranking.

### progress 03:55
- T124b: own input_hold.py (zero-hold sender race at the kernel input latch ulink_n_falseResult_3 stage 0, all 32 bits).
  - fcsel0 s24: 177 / 282 / 767 ps at FAST_MIN / worst / SLOW_MAX, all on pair[26].
  - item 28: 771 / 1088 / 2328 ps (bit 19).
- formal A9's ps column traced only vectors with bits <= 17. It names pair[16] (616 ps at fast mid); the full-range binding bit is pair[26].
- On item 28 the input race is tighter than the internal ulink_n13 race at FAST_MIN (771 vs 929, own static). A8's "first race internal" is vector-limited.
- Logged as OVERSTATED (full range); mechanism CONFIRMED. All slacks are positive, and the board PS is µs slow, so there is no board hazard.

### progress 03:58
- T124a, FAST_MIN half: item 28 dynamic rule H (mon_h, H_THRESH 3000).
  - ulink_n13: min D-after-release minus close is **1610 ps** over 40960 closes; 0 HVIOL; oracle 13/13.
  - formal A8 gives 1343 ps at the fast-window mid (3 traced vectors). Formal's figure is the more conservative one, not overstated.
  - SLOW_MAX is running.
- T125 started: own replay of research selneg task 14 (item 28 umux2, select latch ulink_n_index_11 stage 1 -> uj0/uj1 A5, +3000 ps).
  - Own injector t125/inject.py, copy /root/t65/cs3inj2_20.
  - GLS at FAST_MIN and worst with the pin-level select monitor.

### progress 04:05
- formal A 47f9d9e15 gives picosecond races for items 25 and 26.
  - Item 26: ulink_n13 race, slack 1209 ps at fast mid. Own static rule H on ulink_n13 (T113 rows): 592 / 707 / 1896 at FAST_MIN / worst / SLOW_MAX.
  - Item 25: input boundary, 1193 ps at fast mid. Own input_hold.py on coleq_24: min 360 / 608 / 1314 ps (pair[20], bit 21).
- **Own input_hold.py on item 26 (c64eq_25) is NEGATIVE at every corner**: -313 / -375 / -330 ps at lat.pair[40] (op1 bit 9 = n bit 41). Other bits are -74 / -66.
  - The enable route to pair[40] is 1198 ps.
  - The ack path is OR-join through the input fork's C-element c_003580 (A4), so it may be pessimistic: the fork also waits for its other branch.
- Dynamic check started: t124/mon_inhold.py measures n_ack fall minus enable-pin fall per bit (t124/inhold_c64.sh, FAST_MIN).
- Relevance: only against a zero-hold sender (Spec.Env broad). The board PS is µs slow.
  - Formal's vectors would never move n bits >= 32.
  - If the dynamic result is also negative, NetCorrectSeq-style margins for item 26 under Spec.Env are refuted at nominal delays for full-range inputs.

### progress 04:16
- T124c dynamic (item 26, FAST_MIN, 29 handshakes): n_ack falls 657 ps after pair[40]'s enable pin, so the zero-hold slack is +808 ps.
  - The static -313 was an OR-join artifact: the fork's C-element waits for its other branch.
  - No race. The full-range bound is UNVERIFIED.
- T124a done: ulink_n13 dynamic 1610 / 4224 ps vs formal's 1343 / 3345. CONFIRMED.
- research e94d3c6a8: fxsel3 rejected as noise (-0.23 ns median). No claim.

### progress 04:20
- T125 first pass: item 28 umux2 select +3000 ps (own injection, cs3inj2_20). Own oracle 13/13 at FAST_MIN and worst, which reproduces research selneg task 14 ("gate passes").
- The select monitor did not attach because umux2's z_ack is the kernel output ack = bridge_i.bench_o_ack. Rerunning with ZACKS (inj2_*).

### progress 04:19
- research 1b00b6ae7 FOR-FORMAL quotes T119 (3/3, ulink_n13 1110 -> 393 ps) and T120/T120b. Checked against findings/T119.md lines 12-18: accurate.
- research cc0abaa43: exploratory collatz nl6s3a (uselect0 7, uaddi0 9), 21.27 ns on one route (sdf 7aefc4bd); farm fcsel3a. Not on BOARD-QUEUE; to check if queued.
- research ef180ae09 is tooling.

### progress 04:22
- research 4666de8df queues BOARD-QUEUE items 29 and 30:
  - item 29: ipow h4 + select links at 3, seed 19, sdf 4a92cdf3, ratio ~1.10 over item 19;
  - item 30: collatz64 h4 + select links 3/6/3, pre_eq2, seed 10, sdf 637ff02e, ratio ~1.04 over item 26.
- Own pipeline t126/run.sh is started (sequential):
  - own build from the research worktree at its HEAD and an md5 check;
  - FF scan;
  - GLS at 3 corners with own oracle and t104 monitors;
  - own rule H and rule E (new generic wrapper t93/sites_any.py);
  - collatz64 period by run_per.sh.
- New build.sh variants: ipsel3, c64sel3.
- research f75b68056: selneg status. 4 of 13 +3000 injections make the gate fail; rule E flags all 4 and flags 4 more that pass. To be checked against own T125 (item 28 umux2: gate passes, as research says).
- formal A 63b476454: research's rule H row for item 28 (+1337) agrees with formal's 1343. Own dynamic is 1610 (T124a).

### progress 04:33
- T125 rerun, FAST_MIN: the own select monitor attached (umux2, 34 pins).
  - **One select event in the whole run, at reset**; nothing while z_req was high.
  - The +3000 injection is never exercised, so research's "E pessimistic (x_req lead)" does not explain this pass. REPORT row: REFUTED as explanation.
  - The worst run is still going.
- T126: ipsel3_19 built. FF scan clean (1956 flops, 0 missing). GLS running.
- research 42de937c2 (xorshift missing ack macro, farm fxu) is exploratory.

### progress 04:37
- T125 worst: 13/13. umux2 select has 2 events, both with z_req low; nothing late. The finding is complete.
- T126 item 29: own sdf **4a92cdf3 = recipe**; FF scan clean; FAST_MIN oracle **17/17**, 0 monitor violations. (The run log's "viol" figure counts summary lines and is not a violation count.)

### progress 04:47
- formal C f92133128, finding T127.
  - C13 (controller self-feedback vs the next stage's ack; none of research's rules checks it): own static t127/fb.py on item 28 gives +585 / +872 / +1712 ps at FAST_MIN / worst / SLOW_MAX. C reports +454 mid / +1117 SDF.
  - Structure CONFIRMED and positive. fcsel1 s24 (+45 worst in-band) has no own build: UNVERIFIED.
  - C14 (ulink_n13 in ps) is consistent with T124a and the own rule H rows.
- research 9d046ebdf / 5e1c368a0 are exploratory proposal farms (nl6s3p, h4s3p).

### progress 04:48
- T126 item 29: worst oracle 17/17, 0 monitor violations.
- Own slope (t67/ipow_slope.py, 12 pts):
  - item 29 25.13 ns/iter (FAST_MIN), 35.08 (worst);
  - item 19 (ipowr_1, own) 27.88, 39.23;
  - **ratio 1.110 / 1.118**. Research predicted ~1.10 (39.78 -> 36.06). CONFIRMED.
- SLOW_MAX, rule H and rule E are running.

### progress 05:01
- T126 item 29, recipe sdf 4a92cdf3:
  - gate 17/17 at FAST_MIN / worst / SLOW_MAX, 0 monitor violations at every corner;
  - ratio 1.110 / 1.118 over item 19 (CONFIRMED);
  - own rule E min **+406 ps**, no negative gate (204 rows).
- Own static rule H (OR-join): ulink_n_trueResult_10 stage 1 is -215 / -282 / -160 ps at FAST_MIN / worst / SLOW_MAX.
  - Item 19 (ipowr_1) has the same row (-340 / -436), which T109 showed is not live: 0 dynamic violations.
  - Started the dynamic check t126/hdyn29.sh (mon_h, FAST_MIN).
- T126 continues with item 30 (build c64sel3_10).

### progress 05:04
- research 944ebd16f queues BOARD-QUEUE item 31: collatz item 28 + uselect0 16 -> 7, uaddi0 12 -> 9 (nl6s3a), seed 20, sdf 7aefc4bd, ratio ~1.21 over item 28.
  - Own pipeline t126/item31.sh is queued after T126 (build variant colsel3a).
  - Note: the audit has no own static rule A (bundling) tool. Item 31's only big change is a bundling line (uselect0), so its evidence will be own GLS (oracle + latch capture monitors, 3 corners, 13 vectors) plus period. Research's rule A/A' clean rows are UNVERIFIED by own static means.
- T126 item 30: own sdf **637ff02e = recipe**; usinkeq2 1. Period and GLS are running.

### progress 05:04
- New own tool t128/bundle.py: static bundling check of a fused op on the baked netlist.
  - For each upstream link U and each downstream latch bit b: slack = (shortest en_U -> request side -> b's enable + en arc) - (longest en_U -> U latch -> combinational cone -> b's D + D arc).
  - The request side is OR-join (conservative).
- Item 28 (colsel3_20, uselect0 DELAY 16), uselect0 into ulink_n_falseResult_9 stage 0:
  - min slack **+484 ps** at FAST_MIN and worst, +1169 SLOW_MAX;
  - binding: the 1-bit ulink_n11 operand (e0) through the compare into the 32-bit select;
  - n10__3 +614, n26 +655 (FAST_MIN); n19__4's data is unused.
- Item 31 cuts this line to 7, so the check is needed on its route. t126/item31.sh is restarted to build now; GLS waits for T126.

### progress 05:11
- T128: own static bundling tool t128/bundle.py. It excludes delay-chain gate inputs on the rising request (the first version's uaddi0 negatives on item 28 were that model error).
- Item 31 (own build, sdf **7aefc4bd = recipe**, usinkeq2 1, FF clean):
  - uselect0: +1559 / +2070 / +4519 ps;
  - uaddi0: +1926 / +1905 / +5529 ps (FAST_MIN / worst / SLOW_MAX).
- Item 28 for reference: uselect0 +1448, uaddi0 +2914.
- Negative control (+3000 ps on ulink_n11's data arcs into uselect0): -1441 ps, naming ulink_n11 / pair[6]. The negative-control GLS is running.

### progress 05:15
- T126b: item 29 dynamic rule H (mon_h, FAST_MIN, own 17 vectors): 0 HVIOL; oracle 17/17.
  - ulink_n_trueResult_10 stage 1 (static OR-join -215): min D-after-release minus close **+13693 ps** over 9824 closes. Not live, as item 19 (T109).
  - The other monitored links (static < 500 ps) have a dynamic minimum >= 11537 ps. The HC check found the OR-join entry pin was never the last input (0 of 306 rises).
- **Item 29 verdict: CONFIRMED.**
  - recipe sdf;
  - FF clean;
  - gate 17/17 at 3 corners, 0 violations;
  - ratio 1.110 / 1.118;
  - rule E min +406;
  - rule H static row not live.

### progress 05:28
- formal A b35a40df4 / 818ddafa1: Assembly and CertRun (and 5 dependents) now take EnvWF instead of Env.
  - This weakens their hypothesis, so it strengthens them. Formal reports check.sh OK on 7 files, 2376 declarations.
  - Frozen Spec.lean is unchanged since 0c66d040e (own git diff: empty).
  - SpecWF is still a proposal; THE statement is unchanged.
- Own build of SpecWF + Assembly + CertRun is queued for after the running GLS jobs (earlier Lean builds OOM'd next to GLS). Until then UNVERIFIED by own build.
- T126 item 30: FAST_MIN oracle 14/14; worst and SLOW_MAX running.

### progress 05:28
- T126 item 30, FAST_MIN: oracle 14/14, but the old t83 MUXMON on umux0 reports **832 per-pin select changes with z_req=1** (26 events x 32 pins); min select-to-z_req is **22 ps**.
  - Item 26 (select link 15, same structure) has umux0 at +2434 ps and 0 such changes. umux1/umux2 on item 30 are clean (+2805 / +106).
- MUXMON does not look at z_ack (T116 lesson), so running mon_sel (A = req=1/ack=0 vs B/C) at FAST_MIN: t126/sel30.sh.
- Own rule E for item 30 is still to come in the T126 pipeline.

### progress 05:36
- T126d: the first mon_sel run found no z_ack wire for umux0/umux2. Resolved:
  - umux0's z_ack n9_ack is ufork3's top C-element = bridge_i.udut.n14__0_ack;
  - umux2's is out0_ack = bridge_i.bench_o_ack.
- Restarted with ZACKS (t126/sel30.sh).
- formal C 5b58c64dd queues a capture-cone farm on fcsel3a s20 (item 31's uselect0); no result yet.

### progress 05:43
- research 6edc4d882 (research/data/selneg/README.md): 39 injected runs, 20 gate failures, every one flagged by E; 12 more flagged by E but passing.
  - Its reading for the loop-header muxes ("the select changes only at loop entry / exit ... a late select arms a join that has no request yet") matches own T125.
  - The 20 failures are not replayed by the audit (own replays: T118 collatz fcsel0 umux1 fails at FAST_MIN; T125 item 28 umux2 passes).
- research db8fa32f7: corner_audit rule M, the select's path to the mux data LUTs. Its first control does not fail the gate (+3000, PASS). No claim to audit yet.
- T128 negative control +3000: GLS **PASS 13/13**, so the static bundling check is stricter than the gate. Running +10000 for a failing build.
- T126 item 30 worst: 14/14.

### progress 05:48
- T126d, item 30 (c64sel3_10, recipe sdf) at FAST_MIN with the mon_sel classifier (ZACKS fixed); oracle 14/14.
  - umux0: 52 select events, all starting with z_req low (state C); 0 in A or B.
  - **26 events have data-LUT select pins (udat, 32 pins) settling after z_req rose, max 101 ps late.**
  - umux1 / umux2: 0 late.
  - Item 26 (same structure, select link 15): umux0 select-to-z_req +2434 ps, no late pins.
- Own rule E at the request joins (sites_gen, FAST_MIN / worst):
  - umux0.uj1 +168 / +197, umux0.uj0 +442 / +608;
  - umux2.uj1 +318 / +363.
  - Clean, so research's "rule E clean" is CONFIRMED, but the margin is small.
- The late pins are on the DATA path, which rule E does not see (research's new rule M, db8fa32f7, covers it).
- Own bundling (t128/bundle.py) from the select link ulink_n14__0 through umux0's data LUTs to the downstream latches after ufork3:
  - min **+198 ps** FAST_MIN / **+227 ps** worst (ulink_n10__1);
  - n10__2..4: +375..+676.
  - Positive, but small.
- Reading:
  - The owner's text "no select change while the output request is high" is violated at the data-LUT pins by up to 101 ps in own GLS at FAST_MIN.
  - Data capture downstream is still statically safe by about 0.2 ns (OR-join request bound).
  - To report as OVERSTATED-risk: item 30's "every row clean" did not include the data-path select arrival (rule M postdates the queue entry).

### progress 05:50
- formal C ab395ed86 C15 (12 ns host): C10's input-hold races are gone, as T120b said.
- Item 31's first race is the falseResult_7 controller feedback race (+174 worst in-band / +764 SDF). Own fb.py on item 31:
  - stage 0: +305 / +409 / +828;
  - stage 1: +277 / +420 / +796 (FAST_MIN / worst / SLOW_MAX).
  - Positive and consistent (T127 addendum).
- C15 has no uselect0 slack; own T128 has it.

### progress 05:53
- T128 control +10000 on ulink_n11 -> uselect0: static -8441, gate **PASS 13/13**. The e0 operand delay is not exercised by the vectors (as T125).
- Started a third control: +3000 on ulink_n10__3 -> uselect0 (17 arcs/SDF; the operand changes every iteration).

### progress 05:54
- T126 done for item 30.
  - SLOW_MAX 14/14.
  - Own period 34.946 ns vs item 26 36.251: ratio 1.037 (research ~1.04, CONFIRMED).
  - Own rule E min +168 ps (186 rows, no negative gate).
  - umux0 select late by MUXMON at FAST_MIN (min 22 ps lead, 26 events late) and at worst (min 1 ps, 13 events), not at SLOW_MAX (+536).
  - Static rule H: falseResult_3 stage 1 at -326 / -330 / -74 is the same row as item 26 (-533..-744, dynamically clean in T113). Dynamic check t126/hdyn30.sh is running.
  - REPORT row updated.

### progress 05:55
- research f0fd426ba queues BOARD-QUEUE item 32: collatz64 item 30 + proposal round (h4s3p), seed 22, sdf 842dd4d7, 31.4 ns, ratio ~1.11 over item 30. It keeps item 30's select links at 3.
- Own pipeline t126/item32.sh: builds now (variant c64sel3p); GLS after item 31.
  - It includes the mon_sel classifier (ZACKS as item 30) and bundling from ulink_n14__0 through umux0.
  - The question is whether item 32 shares item 30's late umux0 select.

### progress 06:04
- T128 control 3 (+3000 on ulink_n10__3 -> uselect0): static -917, gate PASS 13/13. The request bound is loose by more than 3 ns (it takes the earlier input of the steer join).
- Control 4 (+12000) started.
- formal A fced4e797: items 29-32 registered as pending in MARGINS. No claim yet.

### progress 06:07
- T126e item 30 dynamic rule H (FAST_MIN): 0 HVIOL, oracle 14/14.
  - falseResult_3 stage 1 (static -326): min D-after-release minus close 1641855 ps (the data changes only with the host).
  - HC: the entry pin was never the last input (0/28).
  - Not live, as item 26. REPORT row updated.
- Item 30's only open point is umux0's late select at the data LUTs (owner's decision).

### progress 06:09
- T126c item 31:
  - own period **21.280 ns** (latency 468 = research's) vs item 28 25.840: **ratio 1.214**. Research predicted ~1.21 (25.81 vs 21.27). CONFIRMED.
  - GLS running.
- T126f item 32: own sdf **842dd4d7 = recipe**, usinkeq2 1, FF clean. Waiting for item 31's GLS.

### progress 06:12
- T128 control 4 (+12000 on ulink_n10__3 -> uselect0): gate **FAILS 1/13** (wrong values); static -9917 naming ulink_n10__3.
  - The negative control is met: a known-bad build is flagged and the link named.
  - The check is never looser than the gate in 4 runs, and is conservative by more than 3 ns on this path.

### progress 06:19
- T126c item 31 GLS so far: FAST_MIN 13/13 and worst 13/13.
  - FAST_MIN MUXMON: **umux0 select only 2 ps before z_req, 96 per-pin changes with z_req=1** (3 events x 32 pins). worst: 0 violations.
  - Item 28 (same seed, select links equal): 0 late pins, margins >= 434 ps (T117).
  - So item 31's resizing (uselect0 / uaddi0) moved umux0's select arrival, like item 30.
  - Classifier run t126/sel31.sh started.
- formal C b1ecaca1e (C15): uselect0's capture on item 31 is correct at kappa 0.45 and undecided at 0.90 (search). Own T128 static uselect0 +1559.

### progress 06:26
- research cdb38e11a: rule M (select -> mux data LUTs).
  - First local control: +3000 PASS; +8000 not completing (item 28's route).
  - Farm mneg is queued on all families.
  - No rule M result is reported for the board seeds of items 30-32, which own GLS shows late at umux0's data LUTs (item 30 confirmed by mon_sel, 101 ps; item 31 by MUXMON, classifier running).

### progress 06:29
- T126g item 31 mon_sel FAST_MIN: umux0 has 48 select events, all starting with z_req low.
  - **24 events with data-LUT pins late after z_req rose, max 100 ps.** umux1/umux2: 0 late. Oracle 13/13.
- Own bundling ulink_n14__0 -> umux0 data -> ulink_n10__1..4:
  - item 31: min +1491 FAST_MIN / +2119 worst;
  - item 28: +1360 FAST_MIN;
  - item 30 for comparison: +198.
- REPORT row for item 31 added (SLOW_MAX, rules H/E still to come).

### progress 06:31
- T126c item 31 complete:
  - SLOW_MAX 13/13, 0 violations (umux0 late only at FAST_MIN);
  - own rule E min +305 ps;
  - own static rule H at falseResult_9 stage 1: -31 / -12 / +245 (OR-join).
- Dynamic check t126/hdyn31.sh started.
- Item 32's GLS now starts (T126f).

### progress 06:35
- research 72d0a3eac: +8000 select -> umux0.udat on item 28's route. Rule M -5503 at worst; rule E has no negative row; gate FAST_MIN not completing.
  - This supports the own reading for items 30/31: the select's path to the data LUTs is not covered by E.
  - Research still reports no rule M result for the board seeds of items 30-32. The local run is not replayed by the audit.
- research nl6s3b (farm fcsel3b) is exploratory.

### progress 06:39
- research a6e90b96b: rule M negative on board seeds:
  - item 30 umux0 -1231 / -1321 (data link falseResult_3);
  - item 29 umux2 -279 / -382;
  - item 27 -13 / -117.
  - Research is tracing it.
- Finding T129:
  - Own static capture (bundle.py) from falseResult_3 through umux0 on item 30 is negative (-530 / -924 / -945); it measures the first enable edge, not the close.
  - Own dynamic LATCHMON at every consumer of umux0's output:
    - item 30: >= 9974 ps setup at FAST_MIN (ulink_n10__1..4), ulink_n11 16658;
    - item 31: >= 6885.
  - Capture is not threatened; only the request-edge criterion is broken. REPORT rows for items 30/31 updated.
- research 7d9f4aaee: mux_settle.py, a dynamic M counterpart (tool).

### progress 06:40
- T126h item 31 dynamic rule H (FAST_MIN): 0 HVIOL, oracle 13/13.
  - falseResult_9 stage 1 (static -31): dynamic min +6654 ps over 46560 closes.
  - HC: the entry pin was never last (0/1454). Not live.
- **Item 31 complete.** Everything is confirmed except the request-edge select criterion at umux0's data LUTs (owner's decision; T129).

### progress 07:01
- research f4b094782: a rule M miss breaks the link D-stable contract (late Q shrinks downstream margins); fc64sel3m pads umux0 to M.
  - Own: LATCHMON on every latch of item 30 gives min setup 7084 / 10227 / 18564 ps, so the propagation is absorbed in own GLS. T129 addendum.
- T126f item 32 (sdf 842dd4d7 = recipe):
  - own period **31.331 ns** vs item 30 34.946: **1.115** (research ~1.11), CONFIRMED;
  - FAST_MIN 14/14;
  - MUXMON umux0 select 21 ps before z_req, 1300 per-pin late changes (as items 30/31).
  - GLS continuing.

### progress 07:06
- research 242b20ce1 / 371f84b43: rule M miss on item 30 is real in simulation (352/458 tokens, up to 155 ps); items 27/29/30/32 are provisional.
- Own LATCHMON over all latches: item 29 >= 4246 / 5778 / 11430; item 32 >= 7406 / 10360 (FAST_MIN / worst).
  - The late outputs are absorbed in own GLS.
  - Item 29's REPORT row now carries research's provisional status and the own absorption figures.
- T126f item 32 worst: 14/14; MUXMON umux0 min 45 ps, 780 per-pin late.

### progress 07:16
- research 4e1c8f784 (journal): rule M misses do race in simulation, M passes do not; the static size is pessimistic. Consistent with own T126d/g and T129. Not a board claim.
- T126f item 32: SLOW_MAX GLS and the later steps are running.

### progress 07:21
- T126f item 32: SLOW_MAX 14/14.
  - MUXMON umux0 is late at all three corners: FAST_MIN 1300 per-pin (21 ps lead), worst 780 (45 ps), SLOW_MAX 156 (216 ps).
  - Item 30 was late only at FAST_MIN / worst.
- research 89c6a923c: rule M negative control confirmed (+8000 select -> umux0.udat on item 28's route: gate no completion in 55 min; E clean). Not replayed by the audit.

### progress 07:32
- research cfe3868a2 (journal): first mneg results; M catches wrong-value failures that E misses. fcsel3b complete (exploratory).
  - Not a board claim; not replayed.
- T126f item 32: select classifier run in progress.

### progress 07:35
- T126f item 32 done:
  - mon_sel umux0: 26 of 52 events late, **max 706 ps**;
  - rule E +779;
  - static rule H falseResult_9 st1 -573 / -479 / -453;
  - bundling -418 (first-edge bound);
  - LATCHMON all latches >= 7406 / 10360 / 19481.
- REPORT row added. Dynamic rule H (t126/hdyn32.sh) started.
- research c075fe32e: collatz64 rule-M fix per launch (h4s3n, farm fc64sel3n). 6bed4d9b2: README. Exploratory.

### progress 07:39
- research 866eaa2b6 (BOARD-QUEUE notes):
  - item 30 worst: 300/458 tokens late, up to 60 ps;
  - item 31: no late data, z_data leads z_req by >= 1.6 ns;
  - items 1-26 were never checked by rule M.
- Item 31 vs own T126g: the select PINS were late by up to 100 ps, but a pin change need not move the output. New own t130/mon_zdata.py watches the data-LUT outputs after the z_req rise. t130/run.sh on item 31, then item 30 (control) is started.
- Shell commands were briefly blocked around 07:37-07:39 (the command-safety check returned no verdict).

### progress 07:45
- T126i item 32 dynamic rule H (FAST_MIN): 0 HVIOL, oracle 14/14.
  - falseResult_9 stage 1 (static -573): dynamic min +12026 ps over 102848 closes.
  - HC: the entry pin was never last (0/1606). Not live.
- **Item 32 complete.** Everything is confirmed except the request-edge criterion at umux0's data LUTs (up to 706 ps; owner's decision).

### progress 07:49
- T130 v1 (z_data change while z_req=1, no z_ack condition) on item 31: umux0 975/1480 tokens, <= 501 ps.
  - Not valid: it counts state-B changes (after the consumer acknowledged), the same lesson as T116.
  - Fixed: mon_zdata now counts only while z_ack is not 1.
  - Rerun on item 28 (control, research M clean), item 31 and item 30 (must show late tokens).
- research e237e606b (journal): the xorshift item 27 mux race is absent in research's simulation; fisel3m static-clean. Not replayed.

### progress 07:52
- research 760b15f56 / 278bf35d6: exploratory farms (fxa; h4s3o pads umux2 on collatz64). Research restates "item 31 clean under rule M"; own T130 is testing that.

### progress 07:58
- research 83808aea5: BOARD-QUEUE item 29 is replaced by fisel3m.
  - Mux delays sized by rule M (umux0..3 6/8/7/4), seed 19, sdf b521630f, ratio ~1.12 over item 19.
  - The first version (sdf 4a92cdf3, own T126 CONFIRMED) is superseded; REPORT row marked.
- Own pipeline t126/item29m.sh (variant ipsel3m): builds now; GLS 3 corners, slope, z_data monitor and rules H/E after T130.
- formal A 03c81568d: MARGINS item 29 updated to fisel3m.

### progress 08:02
- T130 v2 (state A only) on item 28 (control; research M clean; own T117: 0 late select pins):
  - **umux0 304 of 1279 tokens with a data-LUT output change in state A, up to 167 ps**; umux1/umux2 0; oracle 13/13.
  - Either the monitor still mis-resolves something (z_ack alias for collatz umux0 assumed n14__0_ack), or the late changes come from the data inputs, not the select.
  - Not reported as a finding. A traced variant (first late events with the output net and the select / z_ack / data-input states) follows after T130.
- research a6b9fe8b1: rule M negative controls, 6 gate failures, M flags all, E none. Not replayed.

### progress 08:14
- T130 v2 item 31: umux0 975/1480 tokens with data-LUT output changes in state A, up to 501 ps (v1 gave the same numbers). umux1/umux2 0; oracle 13/13.
- The z_ack mapping is checked: umux0.z_ack = n9_ack = ufork3's top C-element = net n3970 in the bake.
- So the state-A changes appear real. The select pins were at most 100 ps late (T126g), so the late changes likely come from the DATA inputs.
- This disagrees with research's "item 31 clean under rule M; z_data leads z_req by >= 1.6 ns". Pending the trace (T130b) before reporting.
- research 9812b5288 / e1d5a0741 (formal C17-C19 journal, tools): no claim.

### progress 08:24
- **research bd57aa13b CORRECTION**: the select-join injection "gate failures" (selneg / selneg2, and research's collatz fcsel0 control ac048316) are X propagation.
  - The select latch is never initialized in simulation (bd_link resets its controller, not its data latch).
  - The +3000 select reaches the join after the first request, so the join latches X.
  - Formal C17 (join injections never fail) is right. Rule E has no genuine known-bad build. The mneg (rule M) wrong values look real per research.
- Own T118 replay (FAST_MIN stall after one select transition) matches that mechanism and was never checked for X.
  - T118's "negative control CONFIRMED" is withdrawn pending T131: an X trace of umux1's join select pins / either / z_req on the same injected build.
- T130 item 30 (v2, state A): umux0 1779/1804 tokens late, up to 769 ps (research: 352/458, <= 155 ps).
  - My monitor flags far more than research's mux_settle, and also flags item 28 (304/1279) where research says clean.
  - The monitor's measure is not yet validated; the T130b trace is pending.

### progress 08:29
- The disk allowance was full (342 MB free). The T131 vvp was truncated (syntax error).
  - Freed space by removing compiled run_baked.vvp / gate.vvp from finished work dirs and the T128 negative-control copies; now 3.2 GB free.
  - The two running GLS (T130b item 28 trace, T126j item 29 v2 FAST_MIN) were left alone.
  - T131 restarted.
- T126j item 29 v2: own sdf **b521630f = recipe**; FF clean (1956 flops).

### progress 08:32
- T130b trace (item 28): the late umux0 output changes (bits 12 / 14, 167 / 101 ps after z_req) follow the **y data input** n_falseResult_9_data, i.e. the pipe's stage-1 Q. Not the select.
- Finding T130:
  - items 28 / 31, which research calls rule M clean, show state-A output changes after z_req on 304/1279 (<= 167 ps) and 975/1480 (<= 501 ps) tokens;
  - item 30: 1779/1804 (<= 769 ps).
  - Capture unaffected (T129). REPORT REFUTED row added.

### progress 08:33
- research 8745e2d8a: the rule M known-bad build is traced; it gives defined wrong answers (batches 8/9), not X. So rule M has a genuine negative control (research's). Not replayed.

### progress 08:39
- formal A 38e835bf9: MARGINS for items 30-32.
  - item 32: ulink_n13 kernel race +3861 ps at the SDF / +987 worst in-band. Own static rule H (earliest sender) gives +568 / +785 / +1693.
  - item 30: no finite failure <= 0.45; falseResult_7 controllers +838 at the SDF. Own t127/fb.py: >= +629 / +900 / +1850 ps.
  - item 31: as C15 (own T127 addendum).
  - Consistent with own figures; no overstatement found.
  - item 29 v2 is NOT analysed by formal (its decoder has no DSP48E1 model). Formal coverage gap, noted.
- Formal's search finds no failure on items 30/31 up to 0.45. That agrees with own capture margins (T129); formal does not check the request-edge contract (T130).
- Watcher: duplicate watcher processes from earlier restarts had kept re-reporting old commits. All killed; exactly one runs now.

### progress 08:45
- T131 printed nothing: the stalled run is killed by its timeout and vvp's piped stdout is lost (T118 likewise printed no batch lines).
  - mon_x now $fflush-es and $finish-es itself at 5 us (research puts the first X near 1.65 us). Rerun.
- research c5cbaaf82: fxa complete (xorshift 18.9 ns, M rows as its family); collatz64 entry-link delay rejected (breaks hold). Exploratory.

### progress 08:50
- T131 own X trace of the T118 build:
  - umux1's join select pins are X until 1.6505 us;
  - either goes X at 1.6477 us and z_req at 1.6491 us (first token);
  - nothing changes after 1.655 us.
- T118's negative control is WITHDRAWN (X artifact); research's correction is CONFIRMED on own replay. Rule E has no known-bad build.

### progress 08:57
- T126j item 29 v2 (fisel3m, sdf b521630f = recipe): FAST_MIN / worst 17/17; 0 latch / steer violations; min latch setup 4442 / 6544 ps. SLOW_MAX and the remaining steps are running.
- research af54e68e1: collatz64 rule M control, local (M -7528, E clean, gate **no completion**).
  - Caveat from T131: a no-completion can be start-up X propagation, not a race. Only research's traced wrong-value controls (8745e2d8a) are shown to be genuine. Not replayed.
- research 9c69a2bc2: journal summary notes the E-control correction.

### progress 09:12
- T126j item 29 v2: SLOW_MAX 17/17, 0 violations, min latch setup 11565.
  - Own slope 24.69 / 34.87 ns/iter vs item 19 27.88 / 39.23: **ratio 1.129 / 1.125** (research ~1.12). CONFIRMED.
  - z_data monitor and rules H/E are running.
- research 1f945f33a queues **BOARD-QUEUE item 33**: xorshift item 27 + datapath proposal (fr4a), seed 27, sdf 7f0c0592, 18.9 ns, ratio ~1.03 over item 27.
  - Research claims its rule M rows (umux1 -113 / -192, umux0 -71) are pessimism: "mux data leads z_req by >= 1042 ps (FAST_MIN) on every token".
  - That is the same kind of claim T130 refuted for item 31.
  - Own pipeline t126/item33.sh: build now; then own z_data monitor (FAST_MIN and worst), 3-corner GLS, period, rules H/E.
  - Note: item33.sh's period line reads the wrong log path (run_per_xs writes /root/t67/xd_27.log); the period will be read from there by hand. The script is running, so it is not edited.

### progress 09:14
- T126j item 29 v2 done:
  - own rule E min +186 (204 rows);
  - static rule H min +128 / +179 / +552 (no negative row);
  - z_data monitor (state A): umux1 / umux2 0 late of 338 tokens.
  - umux0 / umux3 were unmapped (z_ack names); rerun t130/run29.sh with ZACKS umux0 = n17__0_ack, umux3 = bench_o_ack.
- T126k item 33: own sdf **7f0c0592 = recipe**; uforkdec0 1; FF clean. GLS starting.

### progress 09:27
- T130c item 29 v2 z_data (state A, FAST_MIN): umux0 16 of 338 tokens late, <= 40 ps; umux3 0 / 34.
- **Item 29 v2 complete:** CONFIRMED (ratio 1.129 / 1.125, gate 3 x 17/17, E +186, H +128). Rule M residual is small (40 ps on 5 % of umux0 tokens). REPORT row added.

### progress 09:42
- T126k item 33 z_data: only umux2 was mapped (0 late of 2570 / 2624 tokens at FAST_MIN / worst). umux0/1/3, the muxes research's M rows name, were unmapped.
- z_ack resolved by hand: umux0 n12__0_ack (uforkdec0 C-element), umux1 n12__1_ack (ulink_n8 uack), umux3 bench_o_ack. Rerun t130/run33.sh.
- research e6f81b328: META_INIT validation, a start-up initialization for the X problem. Their negative control holds; the join injection still hangs; tracing. Tooling.

### progress 10:01
- T130d item 33 FAST_MIN z_data (state A): umux0 0/2570, umux1 0/2570, umux3 0/33, plus umux2 0/2570 earlier.
  - Research's "rule M rows are pessimism on this route" holds dynamically at FAST_MIN. Worst is running.
- T126k item 33 mon1_fastmin: 0 latch / steer violations, min latch setup 5107. Further corners running.
- research 6491470fc (journal): the join hang is start-up X; META_INIT does not reach the unreset latch (not a fix). Consistent with T131.

### progress 10:07
- T130d item 33 worst z_data (state A): umux0 0/2624, umux1 0/2624, umux3 0/34; umux2 0 earlier.
  - Research's claim (rule M rows umux1 -113 / -192, umux0 -71 are static pessimism; data leads z_req on every token) is **CONFIRMED** dynamically at FAST_MIN and worst on own vectors.
- T126k item 33: gate FAST_MIN / worst 17/17 (oracle agreement lines checked), 0 latch / steer violations, min latch setup 5107 / 6913. SLOW_MAX, period and rules H/E are running.

### progress 10:15
- research e13b762d9 / 421df1aa9: META_INIT (defined start-up) validated.
  - The join injection now PASSES; the data-LUT injection still FAILS; the clean gate is unchanged.
  - Formal C17 is confirmed. Farm selneg3 queued.
  - Consistent with own T131 (join failure = start-up X). Not replayed.
- T126k item 33: SLOW_MAX GLS running.

### progress 10:36
- **Item 33 complete: CONFIRMED.**
  - Own period 18.710 ns (latency 404 = research's) vs item 27 19.319: ratio 1.033 (research ~1.03).
  - SLOW_MAX 17/17, min latch setup 13708.
  - Rule E min +691; rule H min +82 / +105 / +406 (no negative row).
  - z_data clean on all muxes at FAST_MIN and worst.
  - REPORT row added.

### progress 10:39
- T132: own lake build of SpecWF + Assembly + CertRun at formal 8b66ce09f: exit 0.
  - Axioms of correct_of_plan, netCorrectSeqWF_of_plan, plan_of_run and netCorrectSeqWF_of_run are standard only.
  - Formal A's EnvWF change is CONFIRMED for 3 of its 7 files; the 4 heavy dependents are not built (T123 addendum).

### progress 10:41
- research cee5146b7: the hold control (fcsel0 s24, +15000 on ulink_n14__1 stage 1's ctl -> select latch enable) re-run with META_INIT gives FAIL 1/13 with 12 wrong answers, every batch complete; rule H flags it (-14260).
  - Research's summary: rule H keeps a genuine known-bad build; rule E at loop-header joins has none; rule M has genuine ones.
- Not replayed: the own harness (gate.sh on wt-r90) has no META_INIT. Recorded as research's result, UNVERIFIED by the audit.

### progress 10:45
- The container restarted at about 10:43. The working tree, /root tools, worktrees and builds survived. The watcher and its wait were lost and are restarted (one process).

### progress 11:00
- research 147c956ab (selneg3 partial): with a defined start-up every select-join injection passes. Rule E at mux joins has no failing build.
  - Consistent with own T131.
  - The owner-decision row for the select-link rule is updated: the negative-control requirement is unmet for rule E at mux joins; rule M / rule H have genuine controls (research's).

### progress 11:21
- research 395fd7f71: selneg3 complete, 44/44 join-injection gates pass with META_INIT. Finalises "rule E at mux joins has no failing build" (owner-decision row already updated). Not replayed (no META_INIT in own harness).

### progress 14:04
- formal A 75e886d56 (session summary): no new claim. It cites audit T124b / T121 / T123 accurately.
  - "check.sh OK on 7 files" is reproduced by the audit for 3 of 7 (T132).
  - Formal's open items: the owner decision on SpecWF; the item 29 decoder DSP48E1 gap.
- No new research claims since 11:19 (lock commits only).

### progress 14:18
- research e795556b2: rule E at a STEER has a failing build.
  - Item 28's ucond_br7 condition +8000 ps; META_INIT gate: no batch in 50 min; E -5048.
  - With start-up X removed, a hang here plausibly means a lost token.
  - Other steers (farm steerneg, 2 of ~25 back) pass at +3000 / +8000.
  - Not replayed (no META_INIT in own harness). Owner-decision row updated: E has a control at steers, none at mux joins.

### progress 15:23
- research b1a013b71: rule E at loop steers has failing builds on xorshift (ucond_br9, E -7266), collatz64 (ucond_br6, E -6276) and collatz (ucond_br7, E -5048).
  - Each is condition +8000 with the META_INIT gate: no completion. ipow waits for the farm.
  - Owner-decision row updated. Not replayed (no META_INIT in own harness).

### progress 16:15
- research d284c335a: the steer race (item 28 ucond_br7 condition +8000) is traced as a true deadlock with no X, so rule E's steer control is genuine.
- Own replay T133 started:
  - +8000 on ucmpi2.uz_n36 -> ucond_br7.u LUT5/LUT6 A3 in a copy of own colsel3_20;
  - FAST_MIN WITHOUT META_INIT;
  - mon_x on ucond_br7_req, n_falseResult_9_u_req and the condition net;
  - self-stop at 80 us.
  - Question: does it stall, and does X appear?

### progress 16:24
- T133 own replay of the steer control (no META_INIT): 0/13 batches by 80 us.
  - X appears: the condition pin is X at the first token (1.66 us), and the steer's outputs go X.
  - Inconclusive. Research's "true deadlock, no X" needs a defined start-up, which the own harness lacks: UNVERIFIED. Finding T133; REPORT row updated.

### progress 16:25
- T133b: emulate a defined start-up at the injected steer pins only.
  - t133/mon_force.py forces ucond_br7.u LUT5/LUT6 A3 (w17106 / w17112) to 0, then to 1, from t = 0 until 10 us, then releases them.
  - The real condition reaches the pins at ~9.65 us.
  - If both values stall with no X on the steer outputs, the deadlock is genuine.

### progress 16:42
- T133b: with the steer's injected pins forced defined (0 and 1) until 10 us, the run completes 1/13 batches (batch 0 only) with no X on the steer outputs, then stalls.
  - The collatz rule E steer control is CONFIRMED under that emulation. REPORT row updated.

### progress 18:02
- research 8ace97c32: rule E steer control on ipow (no completion, E -3238). Rule E now has steer controls on all four families (research's; collatz replayed by own T133b). Owner-decision row updated.

### progress 18:13
- research 5e2a775a2: handoff; research journal current, research LOCK cleared (research session ended). Formal still active (lock commits). Watcher continues.

### progress 18:51
- research 27e9752dc:
  - steerneg read: E fails at loop steers on 4 families (14 builds); 12 loop-entry data steers pass.
  - Coverage gap: the collatz / collatz64 gate vectors have no n = 1, so the entry steers are never judged.
- **The own vectors share the gap**: collatz_13.hex / collatz64_14.hex start at n = 2. So the own GLS confirmations of collatz-family items never exercised the n = 1 entry path.
- T134 started: own vectors with n = 1 as the 2nd vector (collatz_14n1.hex, collatz64_15n1.hex; own oracles handle n = 1 -> 0); FAST_MIN GLS with t104 monitors on items 28, 31, 30 and 32.
- formal C bcc136fe5: farm c_margin_x33 (item 33). No result yet.

### progress 18:54
- research 258d706b0 (answer to formal C19): a 1-40 ps pulse into a C-element never sets it or makes it oscillate in research's gate model; with pure transport (resolver off) it oscillates on every sub-loop pulse, as formal's model does.
  - A model-semantics point for H_RUNT, not a board claim. Not replayed.

### progress 19:05
- T134 item 28 (colsel3_20) with n = 1, FAST_MIN: oracle 14/14 (the n = 1 vector OK); 0 latch / steer violations. Items 31 / 30 / 32 are running.
- research a878c1ef2: BOARD-QUEUE notes that the collatz / collatz64 items were gated without n = 1; re-gating (zt1) is under way.

### progress 19:10
- T134 item 31 (colsel3a_20) with n = 1, FAST_MIN: 14/14 (n = 1 OK); 0 latch / steer violations. Items 30 / 32 (collatz64) are running.

### progress 19:16
- **Owner 501eda80d (audit PROGRAM) / 33fd1941b (research PROGRAM), 2026-11-16: "the board decides; every check is a proxy".**
  - Static rules are tools, not gates.
  - The audit stops auditing rule rows and rule coverage, except as leads to simulation failures.
  - The audit now audits the board approximation:
    - the delay-uncertainty model vs the August ring data;
    - predicted vs measured on the August board builds (xorshift 47.66, collatz 91.96, collatz64 112.71 ns/iter; gcd 310 ns..6.34 us);
    - full-range passing fractions with honest and sufficient draws;
    - gaps in research/SIM-VS-BOARD.md.
  - A headline is overstated if it quotes a speed without its passing fraction, or a fraction without the model's error on board data.
- Pending owner decisions (items 28/30-32 late mux outputs; rule E at joins) are closed by the owner. REPORT owner-decision row added.
- T134 (n = 1 coverage) continues: it is full-input-range simulation, not a rule.

### progress 19:18
- research 14612c032: BOARD-QUEUE note that research's gate checked only the last run per batch; re-gating.
- Own oracle (t65/oracle_*.py check) is not affected:
  - it checks odata (last run) AND sig, the bench hardware's rotate-xor accumulation over every run in the batch;
  - sig is compared with the expected value for nruns results, so a wrong earlier run changes sig and fails.
  - (Read from t65/oracle_collatz.py sig()/check() and ps7_bench.v's sig register.)

### progress 19:27
- T134 item 30 (c64sel3_10) with n = 1: 15/15 (n = 1 OK); 0 violations. Item 32 is running.
- research d5c9c8a90: SIM-VS-BOARD.md and the draw:K delay model. Finding T135:
  - ring fit and kernel fits recomputed by own script: CONFIRMED (arithmetic);
  - the "0.76 %" residual is median |dev| (std 1.08 %, max 2.95 %);
  - ring vs kernel gap unexplained; predicted vs measured ns/iter still open;
  - 3 gaps in SIM-VS-BOARD noted;
  - BOARD-QUEUE speed headlines OVERSTATED by the owner's rule until passing fractions and model error are reported (REPORT row).

### progress 19:35
- T134 complete: n = 1 coverage at FAST_MIN on items 28 / 31 (14/14) and 30 / 32 (15/15), n = 1 OK, 0 latch / steer violations. Finding T134.

### progress 19:42
- research a72e1232a: farm draws1 queued (board candidates over 32 draws of draw:K, plus a late-steer control). To audit when results land: draw count, honesty of draws (seeds, independence), full input range, and the passing fraction against the model's error on board data.
- Pre-result note on draws1 (read from research/cluster/requests/draws1.sh):
  - The draw range for chains / rest is uniform [0.20, 0.31]. Its LOWER edge sits barely below the board's measured kernel x (gcd 0.209-0.216; ipow / collatz / collatz64 / isprime 0.215-0.229; the shortest collatz64 vector 0.200, quantized). Rings sit at 0.267-0.313.
  - Fast-side (hold-type) races are therefore sampled only to about 4 % below the board: a race that fails a little faster than the August board (colder, higher supply) would not show.
  - The control's +3000 half "fails only at FAST_MIN, which no draw reaches" by design.
  - SIM-VS-BOARD row 10 (voltage / temperature) says this is "covered only by the band ranges". The audit reads the range's lower edge as thin on that side.
  - To weigh when the passing fractions come back.

### progress 20:14
- research 4a66df702: zt1 re-gate with n = 1 and the fixed (all-runs) verdict.
  - fcsel3a 86/87, fcsel3m 93/93, fc64sel3 75/75, fc64sel3p 72/72 PASS. The one FAIL is a route with the known 5FF-D bitstream defect (FFMUX-FLAG), outside item 31's route set.
  - regate1 (xorshift) so far 162/162 PASS.
  - Consistent with own T134 (board seeds of 28 / 30 / 31 / 32 clean with n = 1).
- draws1 is still queued (farm task limit).

### progress 20:46
- research 88b0cab41: farm shrink2 queued (collatz item 31's sizes scaled, judged by draws); regate1 nearly done, all clean. No claim yet. draws1 still pending.

### progress 21:29
- research f7130a5dc (shrink1: item 33 sizes hold to x0.40 under 8 draws; shrink3 submitted). Read the raw farm results on claude/cluster (shrink1 1..13, draws1 25/32) and bench_gate.sh draw:K.
  - Counts reproduce. The x0.55 failures are the two FFMUX-FLAG routes, which fail the same 11/19 on every draw with latmin 259: a defect, not timing.
  - draw:K is seeded by K alone, so the same 8 model points are used on every route and factor. The x0.40 claim is 1 route x 8 draws, which bounds the failure rate only at <= 31 % (95 %).
  - The 8 draws stay above chains 0.2165 and rest 0.2252, below the board's kernel x of 0.209 at its fast end. They reach rest/chains 1.31 of the model's 1.55.
  - REPORT row OVERSTATED (T136).
- T136 launched: own build of the x0.40 sizes on seed 27, then own GLS at FAST_MIN / SLOW_MAX / worst, the model's four extreme corners, and 16 own draws, with own oracle and own monitors.
- Disk: deleted stale regenerable work-dir intermediates (routed.json / fasm_routed.json / tsv), freeing 4 GB.

### progress 21:44
- T136: own rebuild of x0.40 seed 27 matches research's route (SDF fc5bc8bd). Own FF scan: 1916 flops, MISSING MUX 0 (no 5FF-D defect).
  - FAST_MIN: own oracle 17/17, 0 latch/steer violations, min latch setup 3549 ps.
  - SLOW_MAX: 17/17, 0 violations, min setup 9310 ps.
  - The model corners and the 16 own draws are running. (The run.sh log line prints the oracle's per_round line; the agreement is read from /root/t90/xd40_27_*_oracle.txt.)
- research fe63a5699: lock only.

### progress 22:06
- T136 corners, x0.40 seed 27:
  - Own oracle 17/17 at FAST_MIN / SLOW_MAX / worst / advA.
  - At worst and advA, ucond_br2 / br5 change select while req = 1 (3 / 2 events). Their select is ucmpi0, sized 10 -> 4. Margin is 2.07 ns at item 33 sizes against 67-154 ps at x0.40.
  - The oracle-only draw verdict misses this.
  - Finding T136 section 4; REPORT row updated.
- research ee3e7cf2f / bfed77d80: shrink4 (x0.40 / x0.30 with only the incrementer kept full) and the shrink2/3 results. To read next.
- research bfed77d80 / ee3e7cf2f read:
  - shrink2: collatz item 31 sizes pass to x0.55.
  - shrink3: x0.40c passes 36/36 (median P ~18.6 ns).
  - shrink4's x0.40a / x0.30a keep only UADDI0 and shrink UCMPI0 to 4 / 3. The rationale: the compare's long carry is simulated.
  - Own T136 shows exactly UCMPI0 = 4 giving live select changes under req at ucond_br2 / br5 (worst and advA). An oracle-only draw verdict cannot see them.
  - Owner notified.

### progress 22:15
- T136:
  - advC (all fast, CARRY4 1.0): 8 steer select changes under req, oracle 17/17.
  - advB (CARRY4 0.20): clean.
  - The hazard tracks the unmeasured CARRY4 scale.
  - advD and the 16 own draws are next.
- research 05a391808: lock only.

### progress 22:24
- T136:
  - advD (chains 0.31, rest 0.31, cells 0.20): clean, 17/17. Of the model corners, only those with CARRY4 at 1.0 (worst / advA / advC) show the ucond_br2 / br5 runts.
  - Own draws dr1 / dr2: 0 steer violations so far. dr4 / dr15 have chains 0.207 and cells 0.39 / 0.90; the rest are running.
- research c44e64b58 / 5f57dd92d (zt1 done, BOARD-QUEUE): every clean route passes with n = 1; the entry-steer control (+8000 on ucmpi0 -> steer) passes the old vectors and fails or hangs with n = 1 on items 28 / 30 / 32.
  - Consistent with own T134 (n = 1 clean on the board seeds of 28 / 30 / 31 / 32) and T133b (the collatz steer control deadlocks under defined start-up).
  - The control figures are UNVERIFIED by own run. No new row.

### progress 22:53
- T136 own draws on x0.40 (oracle 17/17 on every finished draw).
  - Steer runts (select change under req at ucond_br2 / br5):

    | Draw | Runts | CARRY4 |
    |---|---|---|
    | dr1 | 10 | 0.94 |
    | dr2 | 0 | 0.80 |
    | dr3 | 2 | 0.67 |
    | dr4 | 0 | 0.39 |
    | dr5 | 0 | 0.94 |
    | dr6 | 4 | 0.86 |

  - 3 of 6 so far. Not monotone in CARRY4 alone, so the per-draw scatter seed matters too.
  - In research's own model the x0.40 build carries runts on a large fraction of draws, all invisible to the oracle verdict.
- research 79137f779: lock only.

### progress 23:30
- T136 own draws dr7-dr12: all clean (0 steer runts), oracle 17/17. Their CARRY4 is 0.30-0.66.
- Tally 3 / 12 draws with ucond_br2 / br5 runts; all have CARRY4 >= 0.67.
- research aa1853bd3: lock only.

### progress 23:38
- The container restarted at about 23:37 and stopped T136 draws dr15 / dr16 and the watcher; T137 had not started.
  - dr13 / dr14: clean, 17/17. Tally 3 / 14 with steer runts.
  - Resumed dr15 / dr16 with audit/t136/resume.sh and relaunched T137 (it waits on /root/t136.done) and the watcher.

### progress 23:49
- T136 done.
  - Own draws: oracle 16/16; steer runts on 4/16 (dr1 / 3 / 6 / 15, CARRY4 0.67-0.94).
  - Model corners: runts only at CARRY4 1.0.
- research 88c6d970b:
  - draws1: all board candidates pass every draw (raw results consistent); the +8000 control is still running.
  - shrink4: x0.40a FAILS 2/4 draws on clean route 14 (raw: 1402 hang, CARRY4 0.87; 1404 run mismatch from batch 13, CARRY4 0.37). Research's own model now fails at the size step T136 flagged.
  - shrink4 uses per-route draw seeds.
  - Finding T136 section 5; REPORT row updated.
- research dfb174760: farm shrink5 (x0.55a / x0.50a on 32 routes x 4 draws). No claim yet.
- T137 (own x0.40a / x0.40c) started.

### progress 23:59
- research 0a3494d35: draws1 done. The +8000 late-steer control fails 16/16 draws (raw: every draw no completion); +3000 passes 16/16. The model now has a shown bad build.
- research e4d656078: BOARD-QUEUE re-reported with draw pass fractions per item and the speed error from SIM-VS-BOARD (b4f2ce555: +8.1 to +9.9 % at 0.288 on collatz / collatz64 / ipow / gcd).
  - Arithmetic checked: aug_periter.py interpolates research's per-vector corner latencies; the +8-10 % is kernel x 0.222 against 0.288, as T135.
  - The REPORT row for items 19-33 is narrowed: OVERSTATED for the xorshift items 33 / 27 (no xorshift board comparison); UNVERIFIED for the rest until the corner numbers are reproduced.
  - Gaps listed: no confidence bound; no pass-model error on a board failure; an oracle-only verdict.
- T137: x0.40a built (sdf c869a0a1, ff clean); GLS running.
- T138 queued (after T137): own GLS of the August collatz bitstream at FAST_MIN / SLOW_MAX, own vectors, 100 MHz bench clock, own slope fit.

### progress 00:08
- T137: x0.40a seed 27 HANGS at FAST_MIN (own oracle: batch 12, op1 = 5, never returns), right after ucond_br8 changes select under req at 32.5 µs.
  - ucond_br8's select is ucmpi1, the loop compare, 9 -> 4.
  - First own simulation failure on a shrink candidate. Finding T137.
- research e1f9e38fd: "x0.40 is past the edge for some routes"; the candidate will come from shrink5 (x0.55a / x0.50a).
- 00:09 T137: stopped the hung x0.40a FAST_MIN vvp (no result for 250+ µs of simulated time) so the remaining corners run; the log is kept at /root/t65/xdx40a_27_fastmin.log.

### progress 00:36
- T137: x0.40a worst also HANGS at batch 12 after ucond_br2 runts and a ucond_br8 select change at 32.54 µs. Stopped the hung vvp. REPORT row now reads FAST_MIN and worst.
- research 4861ad9f6: lock only.

### progress 00:57
- T137: x0.40a advA also hangs at batch 12. x0.40a on seed 27 fails at FAST_MIN, worst and advA. The x0.40c control is running.
- research affc211d5 / 2e6b965b3:
  - shrink5 picks x0.55a (UCMPI0 6, UCMPI1 5, UADDI0 12): 128/128 draws on 32 routes, median 16.85 ns.
  - Board route seed 21; draws2 (32 more draws + a 3-corner gate) is queued. shrink6 is collatz x0.55s.
  - Audit points:
    - the draws never reach FAST_MIN, where x0.40a first hangs (T137);
    - 0/128 failures bounds the per-draw rate at 2.3 % (95 %);
    - the verdict is oracle-only (T136 runts).
  - T139 queued: own build of x0.55a s21, GLS FAST_MIN / worst / advA / SLOW_MAX with steer monitors.

### progress 01:24
- T137 done. The x0.40c control (compares kept) is clean at FAST_MIN / worst / advA (17/17, 0 steer violations, br2 / br5 margins >= 1485 ps). x0.40a hangs at all three. Finding T137.
- T138 started: August collatz bit md5 6f62bf4a50fa = research README.
- T139 started (x0.55a s21).
- research d6b6d4bf5: lock only.

### progress 01:33
- T139 x0.55a s21 (sdf 9145cd49, ff clean) FAST_MIN: own oracle 17/17, 0 steer violations, 0 latch violations.
  - Min rise margins: ucond_br2 485 / br5 1122 / br8 1215 ps.
  - For comparison: item 33 sizes about 2.06 / 1.95 / 2.73 ns; x0.40c control 1.60 / 1.93 ns.
  - Positive at the corner outside the draw band, but ucond_br2 keeps about a quarter of its margin.
- research 1fa361961: size sweep.
  - Draws fail x0.40a on 4/16 routes and x0.30a on 14/15; x0.55a 128/128 and x0.50a 124/124.
  - The draw model now shows size-side sensitivity, which answers the "no shown bad build" point for sizes.
  - Own T137 adds seed 27 as a failing x0.40a route (hang at FAST_MIN / worst / advA), consistent.

### progress 01:38
- The container restarted at about 01:36 and stopped T139 after FAST_MIN and T138 after FAST_MIN. Resumed with t139/resume.sh (worst / advA / slowmax) and t138/resume.sh (slowmax + fit). Watcher restarted.
- T138 FAST_MIN on the August collatz bitstream (bit 6f62bf4a50fa), own vectors collatz_13.hex at a 100 MHz bench clock:
  - own oracle 13/13;
  - own slope 65.15 ns/iter on 9 vectors >= 50 cycles;
  - research (b4f2ce555): 65.16.
  - Reproduced. SLOW_MAX is running.

### progress 02:03
- T139 x0.55a s21 = BOARD-QUEUE item 35 (eec25884b, route sdf 9145cd49 = own build).
  - FAST_MIN / worst / advA: own oracle 17/17, 0 steer and 0 latch violations.
  - ucond_br2 margin 485 / 326 / 264 ps.
  - Finding T139: CONFIRMED pending SLOW_MAX.
- T138 done.
  - August collatz: own FAST_MIN 65.15, SLOW_MAX 188.76 ns/iter (research 65.16 / 188.76).
  - Board 92.73 at x = 0.223; band 0.288 is +8.6 %. Research's speed error is reproduced on collatz.
  - Caveat: T139's hangdog (which watches every vvp) stopped T138's SLOW_MAX at 01:49 with 10/13 vectors done. The three longest SLOW_MAX vectors are missing; the slope is from 8 vectors.
  - A full SLOW_MAX rerun is queued after T139.

### progress 02:13
- T139 done. Item 35 SLOW_MAX: 17/17, 0 violations, margins 1603 / 3231 / 2917 ps. Item 35 is CONFIRMED clean at all four own corners. The binding margin is ucond_br2 at 264-485 ps on the fast side. Owner notified.
- The T138b full SLOW_MAX rerun starts now (it waited on t139.done).

### progress 02:31
- Correction to the T138 caveat: gate_clk.sh pipes vvp through grep, so BENCHRES lines reach the log only when the run ends. T139's hangdog therefore saw 0 results for 8 minutes on the slower collatz SLOW_MAX run and stopped it, without any hang. (The T137 hangs are real: their logs had 12 BENCHRES and the monitors kept printing for hundreds of µs with no batch 12.) The T138b rerun is not watched.
- research 69846249a: col17 (collatz vectors with 31-bit trajectory peaks) and farm shrink7 (collatz x0.55 / x0.70 by draws on them). No claim yet; this answers the full-range question for collatz's datapath.

### progress 02:38
- T138 done. The full SLOW_MAX rerun gives 13/13 and 188.78 ns/iter on 11 vectors. With FAST_MIN 65.15, the board sits at x = 0.223 and band 0.288 is +8.7 %. Research's collatz speed error is CONFIRMED. Finding T138.
- T140 started: as T138, on the August collatz64 and ipow bitstreams (own vectors, own fit fit2.py).

### progress 02:59
- Owner fcf87627a (research/PROGRAM.md only): interim answer on paths no vector can reach.
  - Keep the static size there, but first try preloading the loop state so the long carry is simulated.
  - Each item must state which long paths were reached by vectors, by preload, or by neither.
  - Audit program unchanged. Future items are to be checked against that last requirement.
- T140: collatz64 FAST_MIN own oracle 14/14; SLOW_MAX and ipow running.

### progress 03:04
- Owner 9c47b97d9: added the August .fasm / .sdf of the five bench builds, xorshift included (research/data/board-august; no .bit, no routed JSON).
  - The owner's README: nobody has checked that each one is the measured bitstream.
  - This makes a xorshift sim-vs-board comparison possible: the open gap (a) in the items 19-35 row.
  - Own tooling decodes from the .bit and needs the routed JSON for the prjxray SDF, so an own xorshift run needs a fasm -> netlist path. Awaiting research's comparison first, then an own check.

### progress 03:17
- T140 collatz64 (own vectors): FAST_MIN 82.93 / SLOW_MAX 237.46 ns/iter, oracle 14/14 at both, board at x = 0.226, band 0.288 +8.1 %. Research's 83.04 / 237.37 / +8.1 % is CONFIRMED. ipow running.

### progress 03:29
- T140 done. ipow (own vectors): FAST_MIN 41.99 / SLOW_MAX 122.22 ns/iter, board at x = 0.230, band 0.288 +7.7 % (research 42.20 / 122.53, +8.1 %). CONFIRMED.
- The model speed error is reproduced on collatz / collatz64 / ipow. gcd was not re-run. xorshift is still open (August fasm / sdf now available).

### progress 03:48
- research 88dc44038: lock only. Nothing to audit.
- 04:17 research cba702162: lock only.
- 04:47 research 35e63f4c1: the farm is slow; local collatz x0.55 col17 check in progress. No claim.

### progress 04:39
- research 66a0e9268: "collatz x0.55 FAILS on col17". REFUTED (T141).
  - The bench masks n to 16 bits; the 'wrong' answers are the correct step counts of the masked inputs; col17.exp ignores the mask.
  - The true collatz full-range maximum peak is n = 60975 (593,279,152).
  - Owner notified.
- T141 own run started: items 31 / 28 board routes and the August collatz build on own long-peak vectors incl. 60975, masked oracle.

### progress 05:11
- research 8ca0b86fc / 76fd5711b: c6418 and regate2, and a BOARD-QUEUE HOLD of items 28 / 31 / 30 / 32.
  - c6418 also ignores the bench mask (collatz64 high word zeroed): expected 267 / 282 / 285, correct bench answers 178 / 119 / 184.
  - The hold rests only on the col17 false failure. T141 addendum; REPORT row extended. Owner notified.

### progress 05:42
- research 4ff87f5ae / d03e02f47: CORRECTION; the hold is withdrawn and kernel_oracle.sh applies the bench masks. col18 / c6419 expected values verified by own computation.
- T141: items 31 / 28 at 9/9 at worst and FAST_MIN on own long-peak vectors incl. n = 60975 (0 steer violations). SLOW_MAX and the August build are running.
- T142: the bench masks xorshift rounds to 12 bits (gen_bench.py and research's own oracle). Research's ASK premise ('rounds may be 2^31', UADDI0 unjudgeable) does not hold on this bench: a rounds = 4095 vector reaches every carry the board can produce. Owner notified.

### progress 05:55
- T141: items 31 / 28 at 9/9 at SLOW_MAX too (all three corners) on the max-peak vectors. The August build is running.
- research 740fd41fb: item 31 and x0.55 pass col18 locally. Consistent; x0.55 is not reproduced by the audit.
- 06:11 research add7b1cda: lock only. T141 August runs still going.
- 06:42 T141: August collatz bitstream 9/9 at FAST_MIN on the max-peak vectors; SLOW_MAX running. research e8c26ff60: lock only.

### progress 06:51
- T141 done. The August collatz bitstream is 9/9 at FAST_MIN and SLOW_MAX on the max-peak vectors. Items 31 / 28 are 9/9 at three corners. Finding T141 closed.
- Open own checks:
  - T142 (an xorshift rounds = 4095 vector on items 35 / 33);
  - the xorshift sim-vs-board comparison (awaiting research's use of the owner's August fasm / sdf).
- 06:52 T142 own run started: items 35 / 33 on own xorshift vectors with rounds up to 4095 (the bench maximum), own masked oracle and monitors, at FAST_MIN / worst / advA / SLOW_MAX.
- 07:41 T142 FAST_MIN at 6/8 batches on both items (the rounds = 4095 batch done; no steer violations so far on item 35). research 4a7808777: lock only.
- 08:12 T142: FAST_MIN on the long-rounds vectors: items 35 / 33 at 8/8, 0 steer violations; item 35 ucond_br2 margin 412 ps. research 63f5a8bc1: lock only.
- 08:41 research 393c6d7a8: lock only. T142 worst / advA running.

### progress 09:12
- T142: item 35 on the long-rounds vectors is 8/8 at worst and advA, 0 violations, but the ucond_br2 margin falls to 209 / 140 ps (264-326 on the short vectors). Thin; recorded as the board watch point.
- research d75433269: farm full; local collatz x0.55 fallback. No claim.

### progress 09:25
- formal C 14e831cae (FOR-RESEARCH C33): loop-steer settle margins, "321-614 ps at the model's slow-carry corner"; item 35's binding steer is given as ucmpi1 -> ucond_br7 at 321 ps.
  - Its table leaves ucmpi0 -> ucond_br2 blank at the slow-carry corners and gives 363 ps at FAST_MIN.
  - Own monitors (T139 / T142, scatter on) give item 35's ucond_br2 at:
    - FAST_MIN: 485 ps (xorshift_17), 412 ps (long rounds);
    - worst (rest 0.288, cells 1.0): 326 / 209 ps;
    - advA: 264 / 140 ps.
  - Both slow-carry figures are below formal's quoted minimum of 321 ps.
  - Formal's "agrees with T139 (363 vs 264-485)" lumps different corners.
  - T143 launched: item 35 at formal's own corner (chains 0.20, rest 0.20, CARRY4 1.0), on xorshift_17 and long rounds, plus a no-scatter run. Verdict after T143.

### progress 09:38
- T143 advC (formal's corner) on xorshift_17: ucond_br2 400 / br6 404 / br7 932 ps, 17/17. Same order as formal's 321 at that corner.
- But advA (264 ps) and long rounds (140 ps) are lower inside the same model. Formal C33 OVERSTATED as item 35's margin (interim). Finding T143; REPORT row.
- formal 231232939 (C34): item 35 sizes on routes 1-4 give 166-341 ps; noted in T143.
- 09:52 formal 5b3ed31b8 / b701781ea (C35): reference steer margins for collatz64 x0.55 and items 31 / 32 (1.5-9 ns). Informational, no conflict with own results; not re-run.
- 09:56 formal 8768b1fd1 accepts T143: C33-C35 are single-corner / short-vector upper bounds; an 8-corner redo is running. formal 60d33203d: item 33 steer margins 1.48-2.77 ns, consistent with own (item 33 ucond_br2 2.06 ns, br5 1.95 ns at FAST_MIN).
- 10:11 research 4a06084a9: local collatz x0.55 on col18, 5/5 draws on 3 routes; farm shrink9 to decide. No board claim yet. T142 SLOW_MAX / T143 long rounds still running.

### progress 10:42
- T142: item 33 worst 8/8 (long rounds).
  - Item 35 SLOW_MAX: 6/8 right, with vectors 6-7 not reached because of the harness time limit (PSSUMMARY TIMEOUT at 705 µs). Not a wrong answer. T142b rerun of those two running.
- T143 no-scatter at formal's corner: item 35 ucond_br2 213 ps, below formal's binding 321 ps (and blank in formal's table). Strengthens T143.
- 11:13 research 92a435248: farm silent; local ipow x0.55. No claim. T142b and T143 long-rounds advC still running.

### progress 11:25
- T142 done. T142b: item 35 SLOW_MAX vectors 6-7 at 2/2, so item 35 is 8/8 at all four corners on rounds up to the bench maximum 4095. Item 33 is 8/8 at FAST_MIN / worst. UADDI0's reachable carries are simulated and judgeable (CONFIRMED).
- T143 done. Formal's corner on long rounds: ucond_br2 315 ps (with scatter). The binding figure is 140 ps (advA, long rounds). OVERSTATED, accepted by formal.
- 11:53 research 9a38ab8b9: local ipow x0.55 route 19 fails, attributed to an F7-select bitstream defect (not timing). UNVERIFIED: a new defect class not covered by the own 5FF scan. To check if ipow x0.55 becomes a board candidate.
  - Checked: ipow has no bench mask (gen_bench.py: 'gcd, ipow, isprime: no mask'), so the six large-e failures are on real inputs, not a mask artefact like col17. The F7-defect attribution is UNVERIFIED (no board candidate yet).
- 12:31 research 6daa8df0a: local ipow x0.55 route 3 passes 2/2 draws at 26.41 ns (item 29 ~36.2). A lead, not a board claim; 2 draws only.
- 14:30 research 377d1b356: local ipow x0.55 6/6 draws on 3 clean routes, 25.9-27.6 ns (item 29 ~36.2). Still a lead, not a board item. To audit when a route is named (own build, oracle on ipow_17 incl. e up to 0x7fffffff, steer monitors, FAST_MIN / worst / advA / SLOW_MAX).
- 16:16 research 7dc488937: local collatz x0.55 col18 9/9 draws on 5 routes. A lead; not yet a board item.

### progress 17:15
- Owner 0dacc4e0e (research PROGRAM): settle the board's band position on the August bitstreams. Research (0.22-0.29) and formal A (0.75-0.9) disagree, and formal C36 puts item 35's ucond_br2 at 15 ps with live runts at CARRY 1.0.
- Audit evidence (finding T145):
  - The owner's board-august files are byte-identical to research/board/aug/builds.
  - Own T138 / T140 on these exact bitstreams give x = 0.223 / 0.226 / 0.230 (collatz / collatz64 / ipow), which supports research.
  - Formal A's 0.75 is from rebuilds (formal's own caveat).
  - The archived xorshift bitstream matches no board log, so it cannot pin anything.
- T144 running: own item 35 at formal C36's corners on xor19, with and without scatter.
- T145 queued: CARRY-band sensitivity of ns/iter on the August bitstreams.
- Owner notified.
- 17:24 formal ed7f91b49 (C37): collatz x0.55 routes 20 / 3 on col18, 64/64 draws each, loop-steer margins >= 583 ps at all 8 corners, no runts. Covers 8 corners and in-domain vectors (col18 includes n = 60975). Not yet reproduced (no board item).

### progress 17:43
- T144 done: item 35 on xor19 at formal C36's corners.
  - Without scatter: ucond_br2 60 ps, ucond_br6 70 ps at 0.20 / 0.31 / CARRY 1.0, no runts; 213 ps at 0.20 / 0.20 / 1.0.
  - Formal's direction is confirmed (near-zero margin at the slow CARRY end). The magnitude is not (formal 15 / 17 ps with runts).
  - Finding T144; REPORT row.
- T145 (CARRY sensitivity on the August bitstreams) starting.

### progress 18:03
- T145 first attempt invalid: relative vector path, so batches = 0 (0/13 is a harness error, not a result). Fixed to an absolute path and restarted.
- formal b586c3691 (C40): ipow x0.55 routes 3 / 5 / 8 at 96/96 draws, loop-steer margins >= 789 ps at 8 corners. formal ba19cb6d5: scale_net.py (two-band placement) for the owner's fit. Neither reproduced yet (no board item).
- 18:08 T145 second attempt also invalid: the disk filled up (549 MB free) and truncated run_baked.vvp (syntax error). Deleted stale work-dir intermediates older than 60 min (7.8 GB free) and restarted T145. formal 670b14c2a (C40): item 29 (ipow board route) in formal's simx, 32/32 draws, steer margins >= 3.05 ns. Consistent with own T126 (item 29 clean).

### progress 18:42
- T145 collatz: ns/iter 90.12 at CARRY / F7 / FF 0.20 and at 1.0 (+0.0 %), oracle 13/13 both. The August collatz data cannot pin the CARRY band. collatz64 / ipow running.

### progress 19:07
- T145 done. CARRY / F7 / FF 0.20 -> 1.0 changes ns/iter by 0.0 % (collatz), 0.0 % (collatz64), +0.2 % (ipow); oracle right in all six runs.
  - The August kernels pin LUT / routing at x = 0.22-0.23 but do not pin CARRY / F7 at all.
  - Item 35's race stays in an unmeasured band.
  - Finding T145; REPORT row. Owner notified.

### progress 19:53
- research c97ea9e01 (cites T145):
  - regate3: items 31 / 28 on col18 and 30 / 32 on c6419, 365/366 PASS (the one FAIL is the known NOT EQUIVALENT fcsel3a s10). Consistent with own T141.
  - shrink9: collatz x0.55 fails 2 draws on route 30 at CARRY 0.91 / 0.75, passes at 0.59 / 0.55, so it is CARRY-band dependent as T145 / C36 imply. x0.70 is 128/128.
  - shrink8: ipow x0.55 route 12 hangs 3/4, incl. at CARRY 0.20 (not CARRY). x0.70 is 104/104 on 26 clean routes.
  - Research picks x0.70 for collatz / ipow.
  - Audit note for the next items: research says draws_table.py counts NOT EQUIVALENT routes as clean (it excludes only FFMUX-FLAG). Pass fractions must state which routes are counted.
- formal C41 / A13 (cited by research): UCMPI0 = 10 keeps >= 387 ps at CARRY 1.0 on 8 routes at no speed cost. A candidate fix for item 35's race. To check when it becomes an item.
- 19:56 research c17cbbb79 / 9d7ab49b4 / 637fe5514: farm shrink10 (collatz64 x0.70 / x0.55 on c6419), cand3 / cand4 / slowc1 resubmitted. No claims.
- 20:00 research f808695e9 (WIP gcd x0.70 sizes, unreviewed); formal c8a6572d8 (steercorners.sh tool). No claims.
- 20:03 owner 759d353b4: research/PROGRAM.md subagent limits only; audit unchanged. research 877820b87 dynamatic_ref: ipow / gcd 'Dynamatic ns/iter estimates (no Dynamatic build here); gcd is 3-4x behind'. UNVERIFIED (estimates, no build); flag if quoted as a headline. research 90907cef4 / 59db3a632: unreviewed subagent WIP and journal.
- 20:10 research 065a87410 bandfit: collatz August build at LUT x 0.222 / CARRY y 0.2 = 92.68 vs board 92.76 ns/iter.
  - Consistent with own T138 (x 0.223, linear interpolation 92.59).
  - Own T145 band run with setting-M scatter gave 90.12 at x 0.223: scatter shifts the fitted x slightly upward. Not a contradiction.
  - Per T145, y is not pinned by this data. research 2e65b466e / 5f88ed2e8: unreviewed WIP.

### progress 20:33
- research 0e5fad0c2: BOARD-QUEUE item 36, CARRY4 / MUXF7 ring experiment (the measurement T145 called for).
  - Pre-run check T146: own FF scan clean on s1 / s2; predicted.tsv internally consistent (64/64 rows, linear in x and y); C32 / F16 rings move 4.3 / 5.1 ns across the CARRY / F7 band, so it discriminates.
  - Arc coefficients UNVERIFIED. No objection to running it first.
- 20:36 owner d35499132 (research/PROGRAM.md only): 'general first'.
  - One compiler switch (e.g. BDC_AUTO=1), byte-identical output when unset, chooses everything the per-kernel recipes chose, with sizes from one rule.
  - Audit program unchanged. To check when claimed:
    - (a) byte-identical output with the switch unset, by own diff of builds;
    - (b) auto results on untuned kernels, by own GLS and oracle;
    - (c) no instance names or per-kernel knobs inside the auto path.
- 20:39 research c2b79f79c bandfit: collatz CARRY / F7 0.2 vs 1.0 identical, the same as own T145. formal 2fc77dae0 (A STATUS): kappa is within-die scatter, not a band position (a correction to formal's own wording). research adf7d4236: BDC_AUTO subagents launched. No new claims.
- 20:44 owner a3b699817 (research/PROGRAM.md only): the research bot moves to the cluster (session ids cluster-research*); cloud research sessions hand over. Audit unaffected; research's claims are still audited from clean checkouts here.
- 20:57 formal 22b4a2446: farm c_c41x32, research's cand3b (item 35 with UCMPI0 = 10, the C41 fix) in simx on routes 1-32 at CARRY 1.0. Queued; no claim yet. When it becomes an item, check its board route with own GLS at advA / advC (CARRY 1.0) on xor19 + long rounds, as in T144.
- 21:04 formal e10968124 (C46): cand4 (collatz x0.70 s27, ipow x0.70 s31), 48/48 draws incl. slow-carry, steer margins >= 622 / 2199 ps at 8 corners. Formal-side support for the x0.70 candidates. Own check when they become board items.
- 21:10 formal d205ea9c0 (A17 on the August collatz): at CARRY 1.0, steer margins rise 25-49 % moving from research's coordinates to formal's. A formal-internal comparison of coordinate conventions; no headline. Not reproduced.
- 21:15 formal 9a1f9b551 (B): preload vectors c32hi / c64hi drive the kernel boundary directly (formal's simx, no bench mask). The README says so. Expected values checked unmasked (e.g. 0x15555555 -> 31 = 0x1f). Caution: they are in research's gate format, but 6/7 (c32hi) and 6/6 (c64hi) exceed the bench's domain. Through the bench they would false-fail exactly as col17 did (T141). Watch for that.
- 21:44 formal 09484bab0: farm b_u0xor (x55a10 with UADDI0 12 vs 0 on 12 seeds). Queued; no claim. Note: T142 found the bench masks rounds to 12 bits, so UADDI0's reachable carries are 12-bit; a 'preloaded counter' near 2^31 tests inputs the bench cannot deliver.
- 21:58 research 3dc3088b8 / c9242e7f9 / 5bfe12059: the cloud research session handed over to the cluster bot (lock cluster-research-29458663-1); the BDC_AUTO change is saved as a patch, not applied; farm gcddraw1 (gcd R5s75 by draws on 32 routes) queued. No claims.

### progress 22:05
- research 26c095065: BDC_AUTO=1 landed. T147: own identity check over 144 cases (9 kernels + 3 pre-pass MLIRs x top / notop x 6 knob sets incl. BDC_AUTO=0 / 2 / true).
  - 128 outputs are byte-identical; 16 fail identically on both sides (pre-existing EmitErrors).
  - Byte-identical when off: CONFIRMED. No instance named in the rules: CONFIRMED.
  - Caveat: the MLIR rewrites apply only on md5 match with the three formal-proven files, so none on other kernels.
  - No AUTO build exists yet.
- 22:12 research 85b1b3b90: auto_size.sh, the flow's own sizing loop for BDC_AUTO=1 (estimates -> CA_SIZERULE -> re-route -> ratchet until clean); preload1 re-judged. Tooling; no AUTO result claimed yet.
- 22:17 owner bec64b884: frontend output for the untuned kernels (nested, branchloop, memsum). research 4ce0399eb: new cluster session lock. No claims.
- 22:19 owner 4c65db3b3 / 411a48df5 (research/PROGRAM.md only): a compiler benchmark suite (20-30 kernels by shape, plus Dynamatic's integer integration tests); the frontend runs on the cluster. Audit to check, when results are claimed: each suite kernel's expected values and input range against the bench's domain masks (gen_bench.py DOMAIN_RESTRICTIONS; cf. the col17 error, T141), and that the suite is not chosen to flatter the flow.
- 22:24 research bf9204114 / 3def8ecfb: compile_slot.sh (N compile slots) and build_bench.sh building any kernel with a frontend fixture. Flow tooling; no claims.
- 22:26 research 41fd9a868 (cluster session 2):
  - Cites T147.
  - Notes formal's caveat that C36-C47 used default arcs about 20 % fast and are being redone on RC_TREE=1. This may explain the T144 magnitude gap (formal 15 / 17 ps vs own 60 / 213 ps); recheck T144 when formal's redo lands.
  - Notes memsum's array can never be filled (memref with no external port, answer always 0). Audit: the suite must not count memsum as passing until it has a port.
  - AUTO sizing loops running on six kernels. No claims yet.
- 22:47 research c82936191 / bb7b783ab: suite tools v1 and a cheaper AUTO sizing loop; AUTO loop restarted. No claims.

### progress 22:58
- formal 7ba9b89fa (C48 / C49): C36 corrected on RC-tree arcs. Item 35's ucond_br2 is 204 ps with 0 runts at CARRY 1.0, now consistent with own T144 (60-264 ps, 0 runts). REPORT row and T144 updated.
- C49: collatz x0.55 route 8 fails (wrong answers) at slow carry; UCMPI0 8 clears it. Not a board item.

### progress 23:02
- research 8d3e64ccc: Dynamatic's tests through bdc, '12 emit'. T148 own count over 122 fixtures: exactly the same 12 Dynamatic tests emit (plus 8 project kernels), identical with BDC_AUTO=1. CONFIRMED.
- research 242c3f71b / 07f2ae7be / d7ec7ac03: fixtures added, 31 float fixtures dropped, and the frontend reaches the group tests.
- 23:14 research 24094e8ea / 55a78ec0f: suite README (the one command, what pass means; no table yet) and suite_table.py with hand_ref.tsv (the hand recipes' best beside the automatic column). No results yet. When the table lands, check hand_ref.tsv's numbers against their cited sources and the audit's own figures (e.g. item 35 16.85, item 33 18.91).
- 23:25 research 2da42f403: AUTO rule with C-element joins (collatz loop test 22 -> 5); determinism checks. Work in progress; no result claimed.
- 23:45 research 4f9800a49 / 3cee64412: farm suite1 (four kernels x 8 seeds) waiting; gcd / isprime get smaller vector budgets (gcd8, one-vector period runs). Audit note: when the suite reports gcd / isprime with reduced vectors, check that the pass column says the input coverage was reduced.

### progress 00:04
- research 6fc89b81c: draws_table.py now counts a wrapper timeout (timeout 100m killed the sim before a verdict) as UNDECIDED, apart from fails and never as a pass. The denominator excludes it and the output prints '+ N undecided'.
  - Re-tally: ipow x0.55 81/81 (+3 undecided). Formal C50 ran those 3 draws: PASS in about 380 s.
  - Acceptable as stated. Audit watch item: any headline pass fraction must carry its undecided count.
  - Unaffected: own T137 hangs were genuine (batch 12 never returned while the monitors ran for 250+ µs), not wrapper timeouts.
- research 6182827b9: AUTO loop convergence notes. No claim.
- 00:15 owner 081281596 (research/PROGRAM.md only): quota pacing for research. Audit unaffected.
- 00:17 research cbad99cc3 / aa8f4bc8a / 3b8381e0d: the suite table's Dynamatic column = cycles simulated on Dynamatic's on-merges circuit (answers checked against C) x a period ESTIMATED from Dynamatic's timing model (no Dynamatic place-and-route). Audit watch: any 'x times Dynamatic' headline must say Dynamatic's side is an estimate (no route, no board) while ours is GLS at a band. Otherwise OVERSTATED by the owner's rule.
- 00:24 research a74851fb5 bandfit: x 0.213-0.227 over five kernels, y not placed (0 ps/iter). Consistent with own T138 / T140 / T145; xorshift caveat stated by research. T145 updated. research 745cb181a / 6fa7bfb57 (fasm_equiv folding rules) and 259c79a5d (pnrfix patch for the constant-sink defect, not installed): tooling, no claims.
- 00:35 research 45b44f74b: suiteb paused. Bench ABI to 10 words and a memory host slot; 'memsum 4 seeds PASS' with the new host slot (patches pending a regression check, not applied). Audit: memsum is no longer the always-0 case once the port lands; check its expected values when claimed.

### progress 00:53
- research 365a5f295: first BDC_AUTO=1 routes, seed 1 only.

  | Kernel | P | Draws | Hand-tuned best |
  |---|---|---|---|
  | collatz | 18.06 ns | 4/4 | item 31, 21.5 |
  | collatz64 | 30.01 ns | running | item 32, 31.4 |
  | xorshift | 21.08 ns | running | x55a10, 16.76 |

  - Research itself calls it "a sample, not a result"; the farm suite1 (seeds 1-8) is queued.
  - Audit points for when it is claimed:
    - (a) The AUTO sizing loop did not converge: collatz "1 constraint short", collatz64 "NOT CLEAN" after 4 routes. The draws judge instead, so pass fractions need the CARRY-band caveat (T145).
    - (b) The Dynamatic "measured" figures (xorshift 12.73, collatz 14.05, collatz64 17.84) are Dynamatic's routed static-timing period x simulated cycles, not board measurements (research/data/suite/dynamatic/README.md says "routed periods"). Headlines must not call them board-measured.
    - (c) The final AUTO sizes are not committed, so no own rebuild is possible yet. Own reproduction (build, GLS with own oracle incl. n = 60975, steer monitors at advA / advC) when a route and its sizes are committed.
- 01:15 research e287ce605 / 2e5b0e013: rejudge.sh (rebuild an AUTO route from kept sizes); auto_size.sh starts at emit.py's estimates x 0.3 (AUTO_START_SCALE, one number for every kernel); farm suite2 queued. Audit: one global start scale is a single tuned constant, not per-kernel, so it is acceptable under 'general first'. Check it stays one number.
- 01:29 research 601010f1b / 08aebf9fc: fasm_equiv's one-sided constant-LUT fold (745cb181a) created false differences; now it folds only where the other side has the constant. ipow x0.55 s12 is 4/4 draws (C50 closed); x55a10 corners pass. Audit note: equivalence verdicts between 745cb181a and 601010f1b may carry false NOT EQUIVALENT; no audit verdict relied on them (own FF scans are independent).
- 01:36 formal 03b8046ec (B6): suite1's NOT EQUIVALENT routes (xorshift s3 / s7, ipow s4, collatz64 s5) are the packer GND-LUT pattern (value 0 both sides); formal's draws pass on them. Consistent with research's fasm_equiv fold fix. Not reproduced.

### progress 01:39
- research suite landed (4fc96e310 ... dcc0e8b00, kernels/SUITE.md, 22 kernels).
- T149:
  - Own oracle from each kernel's C reproduces vec.exp on all 14 new scalar kernels (0 differing).
  - The suite oracle refuses bench-masked kernels, so the col17 lesson is built in.
  - The table marks deadlocks and refusals and quotes no ns.
  - CONFIRMED (expected values).

### progress 01:50
- research 220e62a6a / e31ad2c38: fifteen/README now leads with the automatic column (seed 1 only, 'preliminary'): xorshift 21.08, collatz 18.06, collatz64 30.01 ns, 4/4 draws each, with an automatic / Dynamatic ratio.
  - REPORT row: OVERSTATED (minor).
    - no model error beside the speeds;
    - Dynamatic's 'measured' is routed STA x cycles, not board, so the ratio mixes GLS-at-band with STA;
    - 4/4 bounds failure only at <= 53 %;
    - the sizing loop had not converged.
- research 3de7167c3 / 2770e3f2d / 8283f7ef6 and others: the bench ABI landed (operand words, host memory port, v2 vectors, oracle_mem.sh, GATE_MEMEXP), memsum joins the suite, plus RAMB18 clock-to-out handling and a memport monitor with its own negative control. Tooling; to audit with memory-kernel results.
- 02:10 research 15b64efe3: rejudge validated (suite1 xorshift s3 4/4), collatz64 AUTO s1 4/4, memsum, eventgraph fallback. Still per-route samples; awaiting suite1 / suite2 tables. Own reproduction of an AUTO route once its kept sizes are committed.

### progress 02:17
- research fce801c3d / 56c8dea81: the first draw failure of the automatic path, xorshift AUTO seed 8, draw 10804, 18/19.
  - The zero-trip call's two runs disagreed; the loop-entry compare UCMPI0 was sized 5.
  - This is the same ucmpi0 -> loop-entry steer race as own T137 / T143 / T144 and formal C41.
  - Research's diagnosis: CA_SIZERULE sized at one shared band, while the draws vary chains and the rest independently.
  - Fix: size at both worst vertices (chains 0.20, rest 0.20 and 0.31, CARRY SLOW_MAX), per-line max. This matches T143's point that slow 'rest' is the worst corner for this race.
  - Honest report; the fix is not yet re-checked on seed 8 (research says so).
  - suite1 so far: 12 routes judged, 11 at 4/4 and s8 at 3/4; 9 routes were 'NOT EQUIVALENT' under the old checker and await rejudge.
  - Pass fractions will need the undecided / rejudged split stated.
- 02:27 research 3e93738b1 / 62187e62d: auto_size.sh gets a raise-only finish phase (up to 3 more routes when none is clean by MAXIT), which addresses the 'not converged' point. Farm suite4 is queued: gcd / isprime 4 draws, the others 8. No claims.
- 02:38 research 312abcc32 / 153515619: suite2 partial (all judged routes 4/4); suite4 (4 kernels x 8 seeds) and suite5 (gcd / isprime x 4 seeds) split. No table yet.
- 02:55 research f7fa9e7fa ... 3ef81c9d3: corner_audit CA_JOINAWARE=1 (rule A' with join credit) is on by default in auto_size.sh (flow v4); draws 12/12 xorshift, 7/7 collatz; steerE started. A static sizing tool, judged by draws (owner 501eda80d). No headline. Note: a looser static rule means smaller sizes, so the next AUTO table's pass fractions must come from flow v4 routes, with the CARRY-band caveat (T145).
- 03:24 research 9b503a6aa: farm rejudge1 queued, covering the 11 suite1 / suite2 routes never drawn (old checker) and xorshift s8 with 8 draws. Good: the routes the old checker excluded get drawn rather than dropped.

### progress 03:35
- research b7d5d2c59: BOARD-QUEUE item 37, xorshift x55a10 s21 (item 35 with UCMPI0 6 -> 10), route sdf 42b4fb4c, 16.49 ns on this route (median 16.76 over 28 routes), 32/32 draws + 3 corners; replaces item 35.
- T150 launched: own build, own GLS on xor19 and long rounds at FAST_MIN / SLOW_MAX / worst / advA (+-scatter) / advC (no scatter), with steer monitors.

### progress 04:04
- T150 (item 37, x55a10 s21):
  - Own build = sdf 42b4fb4c; ff clean.
  - xor19 at FAST_MIN / advA no-scatter / advC no-scatter: 19/19, 0 runts, all loop-steer margins >= 1.08 ns.
  - ucond_br2 at advA no-scatter is 1272 ps, against item 35's 60 ps (T144). The entry-compare fix is confirmed.
  - Remaining corners running.
- research 2eccf05e0: the automatic-column headline (suite2, flow v2), 'geometric mean ratio to Dynamatic 1.03'.
  - OVERSTATED: ipow's 0.44 is against a Dynamatic ESTIMATE, and without it the mean is 1.37 (own arithmetic); no model error; flow v2 is the one-band rule research has replaced; Dynamatic 'measured' is not the board.
  - REPORT row. Owner notified.
- 04:15 research f4e5e2ccf / af98298dd: the automatic headline is corrected per audit (1.37 over measured Dynamatic figures, 1.03 with estimates apart, model error and flow v2 status stated). REPORT row marked corrected. T150 worst: 19/19, 0 runts, margins >= 1234 ps.
- 04:26 T150: item 37 xor19 advA (scatter) 19/19 (min margin 1130 ps) and SLOW_MAX 19/19 (min 3553 ps), 0 runts; the long-rounds runs are next. research 58eaea666 / ac6adac3a: auto_size phase 2 with one element of headroom; rejudge1 9/12 back, all pass.

### progress 04:48
- research db544ea9f: bdc/emit.py 'token floor' (every marked-graph cycle of an iterating loop holds a token), on by default. Own identity check (t147/ident2.sh) across the commit:
  - 9 original kernels + 3 pre-pass MLIRs x 6 knob sets: 128/128 outputs byte-identical (16 pre-existing EmitErrors identical). No board item or original kernel changes.
  - Suite kernels: default output CHANGED on nest3, quadrec, nested (the ones that deadlocked, T149) and lfsrfind; the other 10 identical.
  - A default-on compiler fix, not part of BDC_AUTO, so the AUTO-off identity rule is unaffected. Whether the changed kernels now pass is for research to show (simcheck / routed).
- T150 long-rounds runs still going.
- 04:54 research 81a286535 / 277e16c7c / 733987e1a / 4ddb3223a: rule E --steer-self (BD_SKEW_STEER_SELF=1) is on by default in auto_size (flow v5); xorshift AUTO UCMPI1 17 -> 8, seed 1 P 16.62 vs 21.08 ns, 4/4 draws; farm suite6 / suite7 (flow v5, 8 draws) queued for the headline. Audit: when suite6 lands, check its loop-steer margins at the slow-CARRY corners on its board route (a looser steer rule shrinks the loop-test compare, the class behind T137 / T144).
- 05:07 research 8f4c7d9b2: flow v4 xorshift seed 8 passes 8/8 draws, including the draw that failed under v1 (10804). The two-vertex rule fixes the case. T150 long-rounds runs still going.
- 05:18 research 45db9e386: suite4 (flow v3) partial, 112/112 draws, sizing loops end clean. Awaiting the full table.

### progress 05:22
- T150 done (the long-rounds runs finished before the container restart): item 37 is 8/8 on long rounds at advA with and without scatter, 0 runts, margins >= 1257 ps.
- Item 37 CONFIRMED: own build = sdf 42b4fb4c, right at all corners on xor19 and long rounds; smallest loop-steer margin 1082 ps (item 35: 60-140 ps at the slow-CARRY corner). Finding T150. Owner notified.
- 05:55 research 876a23f88: rejudge1 done. Flow v1 fails draws on 2 of ~26 routes: xorshift s8 7/8 (zero-trip, as before) and ipow s4 2/4 (hang at the first call, odata x, bench FSM x: the start-up X class, cf. own T131). Diagnosis with META_INIT 0 / 1 in progress. v3-v5: 0 failures so far. Honest report. Audit: the headline table must count v1's 2 failing routes if v1 routes are included.
- 06:29 research 1b10f5dec: the nextpnr const-sinks patch is INSTALLED on the cluster toolchain (fingerprint 6e5d224472232d5d); GND sinks that routeVcc missed are now routed. Audit notes:
  - routes built after this may differ for the same seed; claims must state the toolchain.
  - Item 37 (sdf 42b4fb4c) was built with nextpnr 9c732bc6303458df; its recipe checks the SDF md5, so a rebuild on a different toolchain would be caught.
  - Own builds here use the audit's own toolchain (/root/audit-tc), unaffected.
- 06:31 research ef5a82fbe: BOARD-QUEUE note that the nextpnr patch gives 'same routes; defect routes' bits now right'. UNVERIFIED (the audit toolchain is unpatched); item 37's SDF md5 check still guards the board build. research 7cbfe337e / 76cb275e6: flow v6 (it 1 = recalibration, pinning from it 2); a v5 seed-2 regression explained. No headline yet.

### progress 07:00
- research 1b0dea08b / ff1da918a: the automatic-column headline from suite4 (flow v3, complete), 27 routes, 216/216 draws. collatz 18.98 / collatz64 23.71 / ipow 24.10 / xorshift 20.11 ns.
  - Now compliant: measured vs estimated Dynamatic apart (1.42 / 1.08); model error stated; v1 failures and 11/27 non-clean loops stated; 216/216 bounds the per-draw failure at <= 1.4 % (95 %).
- T151 launched: own rebuild of AUTO collatz seed 3 (farm task 11, sdf 73928b6b) from the farm's sizes_final.vh at 312abcc32, then own GLS on long-trajectory vectors at 5 corners with steer monitors.
- 07:07 T151: own rebuild of AUTO collatz seed 3 from the farm's sizes_final.vh at 312abcc32 gives sdf 73928b6b, the farm's route exactly; ff clean (1924 flops, 0 missing mux). The AUTO flow + committed sizes is reproducible. GLS running. research 9be73c411: ratchet-mode logging.
- 07:35 T151 AUTO collatz s3 on own long-trajectory vectors: FAST_MIN / advA no-scatter / advC no-scatter / worst all 9/9, 0 runts, 0 latch violations, min steer margin 1641-1996 ps. SLOW_MAX running.

### progress 07:43
- T151 done: AUTO collatz s3 (suite4, flow v3) rebuilt from the farm's sizes = sdf 73928b6b exactly; 9/9 at FAST_MIN / advA / advC / worst / SLOW_MAX on own max-peak vectors, 0 runts, min steer margin 1641 ps. CONFIRMED for this route. Finding T151; REPORT note.
- 08:22 research e3005e03a ... c7808ea6d: the suite grows to 36 kernels (Dynamatic's 11 integer tests with vectors, dot2, gather); 3 pass a seed-1 smoke; gather fails on bd_mem's setup (reported). Dynamatic's C copied byte for byte with sha256 (research/data/suite/dynsrc). Expected values are computed from the C at run time, with no committed .exp to check statically; spot-check own oracle when a suite table quotes them.
- 08:35 research d6e567a8c: flow v6 seed 2 8/8; a flagged route is fixed by the patched nextpnr; memory lines sized. No headline.
- 08:58 research 4f4f83856: cites T151; the isprime s2 nextpnr error predates the patch; suite6 (flow v5 / v6 headline) started. No claim.

### progress 09:17
- research 1ea82d75e: BOARD-QUEUE item 38, the first AUTOMATIC board item. ipow BDC_AUTO=1, flow v3 sizes (research/data/suite/board/ipow_v3_s2_sizes.vh), seed 2, sdf 81bbe268, 22.71 ns, 32/32 draws + 3 corners (hand items ~36 ns).
- T152 launched: own rebuild at the item's commit with its own command (this also tests that the default-on token floor leaves ipow byte-identical), own GLS on own ipow vectors at 5 corners with steer monitors.
- research 94f105487: xorshift suite4 s8 sizes kept as a board candidate.
- 09:20 T152 first attempt: build_bench at 1ea82d75e refuses the audit's unpatched nextpnr (toolchain gate: const-sinks patch MISSING), so the 0/17 lines were no build, not a result. Checked instead: AUTO emit of ipow is byte-identical between 312abcc32 and 1ea82d75e (only the header path differs), so the token floor does not change ipow. Rebuilding item 38 at 312abcc32 (the farm's flow-v3 commit, same nextpnr as the audit's) with the item's sizes.
- 09:27 T152: own rebuild of item 38 at 312abcc32 = sdf 81bbe268 exactly; ff clean (1956 flops). GLS running. research 2daa2e7ef: bdc joins source-token results with the call's bounded control results (srcjoin); may change default emit for some kernels (test_int16, unused_arg). Identity check on the original kernels queued after T152.
- 09:37 T152 item 38: FAST_MIN 17/17 (min steer 988 ps ucond_br4), advA no-scatter 17/17 (584 ps ucond_br4), 0 runts. research dfe71d787: the sizing loop does not yet scale to gcd / isprime (suite7).
- 09:54 T152 item 38: advC no-scatter 17/17 (900 ps), worst 17/17 (483 ps, ucond_br4), 0 runts. SLOW_MAX running.

### progress 09:56
- T152 done: item 38 (the first automatic board item, ipow BDC_AUTO=1 s2).
  - Own rebuild = sdf 81bbe268; 17/17 at FAST_MIN / advA / advC / worst / SLOW_MAX on the full exponent range, 0 runts.
  - Binding steer ucond_br4 483 ps (worst) / 584 ps (advA).
  - CONFIRMED. Finding T152. Owner notified.

### progress 10:04
- research 8494308c5: BOARD-QUEUE item 39, automatic collatz (flow v3, seed 6), sdf c56def07, 18.99 ns (hand item 31 21.5), 32/32 draws + 3 corners. T153 launched (own rebuild at 312abcc32 with the item's sizes + own GLS on max-peak vectors at 5 corners, as T151).
- Own identity check across research 2daa2e7ef (srcjoin): 9 original kernels + 3 pre-pass MLIRs x 6 knob sets, 128/128 byte-identical (16 pre-existing EmitErrors identical). All 14 suite kernels unchanged. Only test_int16 and unused_arg change, the two kernels the commit targets. The default output of every board kernel is unaffected.

## Session 2026-11-18 16:55 UTC (session_01HC49FuawsESQ8ttkU3hNn3)

Lock (10:04Z) stale; the morning session stopped when the quota ran out (10:16Z). Owner 16:48Z: full allowance until
23:00 UTC, up to 4 subagents until then. Fresh container: no toolchain, no worktrees, T153 (item 39) never ran its GLS.
Heads: research 7197d85c2 (new: BOARD-QUEUE items 40 / 41 automatic collatz64 / xorshift; stores; ringplace negative),
formal 479dae200 (locks only since 921ed2979). Plan: restore toolchain (cache d6ab12db, nextpnr 9c732bc6, the farm's
flow-v3 toolchain); T153 item 39; T154 items 40 / 41 (own rebuild at 312abcc32 + own GLS); suite expected values for the
Dynamatic tests; the automatic table from clean.
- 17:00 toolchain restored from cache d6ab12db (nextpnr 9c732bc6, toolchain.sh ok). T153 (item 39) relaunched; T154 (items 40 / 41, t154/run.sh) builds started. Subagents: (A) suite expected values for the 13 suitew kernels, own compile of the C; (B) static audit of the automatic path for per-kernel settings + recompute suite4 table + items 39-41 sizes provenance.
- 17:01 T153: own rebuild of item 39 at 312abcc32 with its sizes = sdf c56def07 exactly; own FF scan clean (1924 flops, 0 missing mux). GLS running.
- 17:02 T156 (subagent B, checked by reading auto.py myself): suite4 arithmetic CONFIRMED from the raw farm results (origin/claude/cluster 8535a2941); items 38-41 sizes = farm sizes_final.vh byte for byte. OVERSTATED: the 'automatic' rewrites are a per-kernel md5 whitelist with literal matchers (xorshift, collatz, collatz64); OVERSTATED minor: 4 of 32 suite4 tasks silently absent (3 container failures, collatz64 s8 timed out after a CLEAN loop). REPORT rows.
- 17:03 T155 stores identity CONFIRMED (176/176 prior emits byte-identical, 40 new). T157 (subagent A) suitew expected values CONFIRMED on 14 kernels (own C, sanitizers); if_loop_1/2 sha256 mismatch is CRLF only. T154: item 40 own rebuild = sdf 9585dde4 exactly, ff clean (1892 flops).
- 17:14 T158 (subagent C): token-floor fixes CONFIRMED in pre-route sim with own oracle, own stress vectors and a negative control. GLS T153 (item 39) and T154 item 41 running.
- 17:21 T153 item 39: FAST_MIN 9/9 (min steer 1644 ps ucond_br6), advA no-scatter 9/9 (1683 ps), 0 runts, 0 latch violations. advC / worst / SLOW_MAX running.
- 17:32 T154 item 41: own rebuild = sdf 3497ca67 exactly, ff clean (1916 flops); xor19 FAST_MIN 19/19 (min steer 1536 ps), advA no-scatter (the slow-carry corner of formal B7's entry-compare race) 19/19, min steer 1687 ps over all steers, 0 runts. Remaining corners running. Subagent D started: automatic flow without the whitelisted rewrites (collatz s6, xorshift s8).
- 18:01 T153 done: item 39 CONFIRMED (9/9 at 5 corners, min steer 1644 ps, 0 runts). T154 item 41: advC 19/19 (1917 ps), worst 19/19 (1891 ps); SLOW_MAX running; item 40 GLS started.
- 18:15 T154 item 41 done: 19/19 at 5 corners, min steer 1536 ps, 0 runts. CONFIRMED (draws UNVERIFIED). Item 40 GLS running.
- 18:49 T154 item 40 done: 14/14 at 5 corners, min steer 1587 ps, 0 runts. CONFIRMED (draws UNVERIFIED). All three new board items (39-41) reproduce and pass own GLS.
- 18:50 owner 5a95d2a08: after 23:00 UTC at most 2 subagents. Subagent E started: own build + axiom audit of formal's 4 heavy modules (AssemblyPS, PlanPS, PlanRPS, CertN1; T123 addendum gap). Subagent D (no-rewrite AUTO) still running.
- 20:50 T159 (subagent E): formal's 4 heavy modules build with own Lean, standard axioms, planted-sorry control caught; theorems are conditional reductions (as stated). Formal active again (A: per-kernel rewrite proofs via autoproof_x, 52 Lean files since b35a40df4) -- next to audit.
- 20:51 research f7573b807 answers T156 (owner bd1c28aad / cffa0d44b: the automatic path must not carry a list of kernels): rewrites off by default; T160 own check: head + BDC_AUTO_REWRITES=1 = farm netlist on all 4 board kernels, default differs on the 3 rewritten ones. New research headline eaef0dec7 (flow v6, 20 kernels, 1.40 / 2.02) to audit next (subagent F).
- 20:52 formal A 712eacebd MARGINS rows for items 38-41: 'loop-steer settle >= 1.28 ns, no runts, as built' -- consistent with own T153 / T154 (min steer >= 1536 ps at 5 corners). Subagents running: D (no-rewrite AUTO), F (flow v6 headline eaef0dec7 recompute), G (formal A rewrite proofs A19-A21).
- 20:56 T161 (subagent F; I re-read README:1-2 / 35-38 and the status.txt timeout counts 14 / 19 / 18): flow v6 headline eaef0dec7 OVERSTATED -- arithmetic reproduces, but rewrites on ('nothing set per kernel' false), 13 timed-out kernels omitted, 2.02 includes isprime's self-declared non-ratio (1.45 without), 7/10 ratios are estimates. REPORT row; owner notified.
- 21:06 T162 (subagent G): formal A's rewrite proofs (A19-A21) CONFIRMED: build, standard axioms, faithful transcription (re-import identical), independent interpreter vs gcc, mutations break; conditional-on-termination caveat recorded.
- 23:27 container restart (~23:2x) stopped subagent D; its logs survived. T163: no-rewrite automatic collatz s6 24.64 ns vs 18.99 with the per-kernel rewrite (+30 %); xorshift s8 21.99 vs 20.11 but NOT EQUIVALENT route. Not resumed (research's norw1 farm covers the full column). PROGRAM re-read at 23:2x: from 23:00 at most 2 subagents.
- 23:30 T164: own identity check 7197d85c2 -> research 6a7d31fb4: every prior emit byte-identical except the intended token-floor pass-through on matrix / stencil_2d (default flow); board kernels unchanged. Research 64bf1172b adopts T161 in its PROGRAM (headline counts every kernel attempted).

### progress 01:31 (2026-11-19)
- Watcher timed out with no board-queue / headline change. research e060d7980 loosens fasm_equiv (dead undriven cells benign; cmpchain s1/s4, test_flatten_array s1 called false alarms): subagent H checks soundness independently. research 8d8b475f3 CA_FAST=1 default in the sizing loop ('identical proposals on 10 kernels'): not yet checked.
- 01:37 T165 (subagent H): fasm_equiv dead-cell rule sound by construction and on 6 local routes; cmpchain / test_flatten_array routes not committed, rebuild blocked by the audit toolchain's missing const-sinks patch. Checking whether a patched toolchain can be restored.
- 01:38 building a patched toolchain (research head's patches, key 02809f4230dfd3a7; no cache branch exists) in /root/audit-tc2 from yosys/prjxray of /root/audit-tc, nextpnr from source, so routes at research head can be rebuilt (cmpchain s1 for T165; future board items).
- 01:42 **Process error (mine):** research's cloud/setup-toolchain.sh ends by publishing a cache when it built anything (setup-toolchain.sh:197-200); my run pushed branch toolchain-cache/02809f4230dfd3a7 (480603a8) to origin. That is outside claude/audit, against PROGRAM. My attempt to delete it was refused by the session's permission check, so it is left for the owner to decide (it is a fingerprint-checked toolchain tarball, same layout as the two existing cache branches; nothing else was touched). Future runs: TC setup only with the publish step disabled (copy the script under audit/tools and drop lines 197-200). Toolchain itself: /root/audit-tc2, all 10 patch fingerprints ok incl. const-sinks; nextpnr sha256 7c3bfb9c684a2551 (research's cluster binary is 6e5d224472232d5d: same patches, different build, so route identity must be shown by sdf md5).
- 01:43 T166 started: own rebuild of suite9 cmpchain s1 (farm sdf a796dad1) at eaef0dec7 with the farm's sizes_final.vh and the patched toolchain; then decode + old / new fasm_equiv + own deadness walk.
- 01:52 T166 done: cmpchain s1 rebuilt = farm a796dad1 with own patched toolchain; old checker NOT EQUIVALENT (farm-identical sections), new EQUIVALENT, own deadness walk agrees: the dead-cell excuse is CONFIRMED on this route. (First decode attempts lacked --ps7 / TC and gave 1100+ spurious differences even on item 41; corrected.)
- 03:49 research 7d8a5cb94 / f8384150b: items 38-41 show no handshake pulse < 1 ns (13 runs, opt-in GATE_RUNTS); consistent with own T152-T154 (0 steer runts, 0 latch violations at 5 corners each); not separately reproduced (different monitor). No new board items.
- 04:40 research 214f76862: headline rewritten for T156 / T161 (no kernel list, rewrites off, 62 kernels each with a row, rule-CLEAN routes only in P / ratio, isprime out of the means, dot2 156 refused). collatz median 22.54 ns on clean no-rewrite routes, consistent with own T163 (24.64 on s6). Subagent I recomputing the table from raw farm data.
- 04:45 T167 (subagent I): corrected headline 214f76862 reproduces from raw farm data (62 rows, 1.69 / 1.16 / 1.50, 31 of 62 pass), rewrites off in all counted no-list runs; minor gaps: collatz64 omits norw1 seed 8 (checked: results/norw1/24 PASS 8/8, 33.47 ns, NOT CLEAN), hidden earlier build failures, cmpchain NOT EQ unmentioned, stale nest3 reason. T156 / T161 answered in substance.
- 05:35 research fbd9188a8: items 38-41 re-judged under its strict gate (x / RAMB18 / runts fail): all PASS. Consistent with own T152-T154; no new items. formal A STATUS: no change to the gcd theorem on 2026-11-18.
- 07:05 research 4a1fedd38 headline '38 of 62': collatz64 row now 3 + 4 / 7, 32/32 NOT CLEAN draws (T167 gap 1 addressed), though its NOT CLEAN range still ends at 32.12 rather than norw1 s8's 33.47 (median 30.15 vs own 30.99): a different 4th route or a stale range, to check next pass. Self-reported: test_divui WRONG ANSWER on 2 rule-CLEAN routes (0/8 draws; the automatic flow undersizes the divider) -- a clean sizing loop is not a correctness guarantee; disclosed in the table. nest3 reason updated (suite10b).
- 09:03 own check of the collatz64 row at 4a1fedd38: raw norw1 / norw1r2 = 3 clean + 5 NOT CLEAN routes; README counts 4 NOT CLEAN (adds s1, still omits s8 33.47 ns). T167 row updated.
- 11:00 quiet: research 1daa7efd4 makes BD_PEERS_CELL (rule A per cell) default-on in the sizing rule (affects future automatic routes, not board items 38-41, whose sizes are fixed files); farm resumes; formal B14 / B16 simulation notes. No board items.
- 12:23 container restarted again (watcher lost). New: research BDC_RING_FUSE=1/2 (opt-in; =2 faster on 7 of 10 routes, xorshift -1.8..-2.6 ns); formal A 1abc98b1d / 426f0029b claim Lean proofs that BDC_RING_FUSE=2 computes the C function on xorshift, collatz, ipow, countloop, isprime, sqrtsub (autoproof, multi-result model). Not yet adopted into the automatic default or a board item; to audit (build, axioms, statement vs bdc's emitted cells) when it is. Next: same proof-audit pattern as T162.
- 14:20 quiet. Lock had lapsed past 90 min (12:23Z) while waiting: refreshed now, no other session took it. Formal B18: a ringfuse ipow s7 route fails 1/8 research draws (control-merge arbiter pulse bursts) -- ringfuse stays opt-in, not in any headline or board item.
- 17:08 research 0d17b1892: ring fusion default-on (flow v8, 'faster on 19 of 29 paired seeds, median -1.27 ns'); headline 94fb37931 '56 of 62'. T168: board items' commands with BDC_RING_FUSE=0 still emit the farm netlists (all 4). Subagent J: formal A's ring-fusion proofs (now the default's correctness argument).
- 17:14 T169 (subagent K; test_divui and ipow s7 results re-read by me): '56 of 62' reproduces exactly and T167 gaps are fixed, but test_divui's two wrong rule-CLEAN routes are now hidden behind PASS (the 'only two NOT CLEAN routes were wrong' line becomes false), the v8 ring-fusion speed claim omits ipow s7's failed draw, the 0.99 mean rests on multi-cycle Dynamatic estimates (1.20 without memory kernels). OVERSTATED; owner notified.
- 17:23 T170 (subagent J; NEGCTL diff and Lean md5 re-checked by me): formal A's ring-fusion proofs build with standard axioms and are faithful to bdc's fusion plan (own simulation of the emitted Verilog agrees with gcc), but the proof pipeline reads the plan, not the Verilog: bdc's own negative control corrupts the packed cell and leaves the Lean file byte-identical. Owner notified.
- 17:44 research 79ed8192b '59 of 62': if_loop_1 now PASS, its suite9 wrong answer superseded and invisible (prose still points to it). T169 row updated. formal B18: all 29 ringfuse routes checked (simulation).
- 19:41 quiet: research headline wording (owner: 15 ns a yardstick for xorshift), farm reruns; formal B MuxNDecode steer case (Lean, check.sh OK, to audit if research relies on it), C memory routes pass. No board items; PROGRAM unchanged.
- 21:39 T171: formal A's mr_verilog_check (answer to T170) reports 'no multi-result cell', rc 0, on bdc's NEGCTL-corrupted xorshift: nested-brace parse failure, no Verilog-vs-model count check. OVERSTATED. Correct builds OK (4/4 own run). research b2b9afc85 says it took T169's four disclosure points: to re-read next.
- 21:39 research b2b9afc85 answers T169 fully (all four points disclosed in the headline text; read by me against the T169 row). T169 marked answered.
- 23:36 quiet: research opt-in placement reuse (BD_PLACE_FROM / AUTO_PLACE_KEEP), rule H reads the memory capture latch (599c89e6b); formal C memory routes SAME 32/32 (simulation), B19 decode-race slacks. mr_verilog_check unchanged since T171. No board items.
- 01:35 formal 09aa3e30b answers T171: re-run here: correct builds OK; NEGCTL now exits non-zero but via a TypeError crash (rc 1), not the documented MISMATCH exit 2 -- fails closed; T171 row updated (partly answered). Also: research suite13 (flow v9 candidate) filed; BDC_FE_EXITCOND fixtures; formal B19 suite12 v8 non-array routes match and pass (simulation).
- 03:32 quiet: research region lever negative, farm exit1 (!= loop test, BDC_FE_EXITCOND, 35 kernels x 4 seeds); formal A iterative_sqrt ring fusion proved 'under the width assumption' (same T170 caveat class: plan, not Verilog), formal C memory routes. No board items.
- 04:51 container restarted (watcher lost). research: AUTO_TRIM=1 (opt-in post-route trimming of delay lines by LUT INIT; xorshift 18.09 -> 15.18 ns on one route; research itself reports a hang at trim step 2 the rule did not see and corrected its README claim, f5b32d12d). Opt-in, one route: no audit claim yet; if trimming reaches the default or a board item, check routes trimmed by INIT alone with own GLS at slow corners (the hang shows the rule can miss it).
- 06:48 research 9efdf12d7 self-reports: rtl_bench.sh printed an EMPTY verdict on every RTL run from f8384150b (11-18 21:33, bench_gate's two-line runt-monitor call) to the fix (11-20 01:32); fix checked by research with altered expected values (FAIL 7/8). Any pre-route 'RTL PASS' research quoted from rtl_bench in that window is unsupported; routed gates (bench_gate itself), board items 38-41 and own audits (T158 used simcheck + own oracle) are unaffected. To check if a claim in that window is relied on. Also: AUTO_TRIM / AUTO_OVERBUILD tooling (opt-in); formal C on exit1 memory routes.
- 08:46 research: suite13t filed (flow v9 candidate + AUTO_TRIM=1); two trimmed routes handed to formal (lfsrfind s1, countloop s2); formal B22: trimmed FASMs byte-identical to research's, B21 adversarial arcs 192/192 draws (simulation). Trimming is heading for the default: when it lands (v9 headline or a board item), audit a trimmed route with own GLS at slow corners (cf. research's own step-2 hang).
- 09:16 research 386712f62: headline stricter (a kernel passes only on a rule-CLEAN route, formal C68): 34 of 62 (was 59), 25 UNFINISHED; branchloop ratio withdrawn (P measured its inner loop). Conservative direction; not recomputed. Formal B21 (FOR-RESEARCH, sim): on exit1 routes a latch-fed steer race is lost when its two ~1.3 ns paths are off by +-10 % in opposite directions (varshift s1; brhash / quadrec 12 %, twoloops 15 %), against the August rings' measured median error 8.5 % and research's 3 % guard -- correlated opposite errors are not in the draw model. Board items 38-41: own min steer margins >= 1536 ps (T152-T154), so a +-10 % opposite error matters only on paths > ~7.5 ns; not re-checked per path. Lead kept for when an exit1 / trimmed route reaches the board queue.
- 09:46 research 9e1f41222 (SIM-VS-BOARD): formal B21's correlated-error race replayed per arc in research's own GLS: race lost (271 runts of 19 ps), answers still right through the resolver; 5be1192f4: a clean route counts as passing only if its draws had no pulse < 1 ns. Both conservative; consistent with the B21 lead noted above. No board items.
- 09:57 research 319bac9da BOARD-QUEUE item 2 (H_RUNT) reframed: lost races put 19-60 ps pulses into C-elements; research's GLS resolver absorbs them, formal's simx hangs; the board's capture threshold decides which simulator is the board's; 'every route counted as passing has none'. For items 38-41 consistent with own T152-T154 (0 steer runts, 0 latch violations at 5 corners). Formal A STATUS: gcd theorem unchanged 2026-11-20.
- 11:54 formal B27: board item 37 steer screen -- no latch-fed race (B21's kind), ucond_br6 bound pessimistic, adversary OK to 0.15 (simulation); consistent with own T150 (item 37 min steer 1082 ps, 0 runts). research: race_find.py (every latch-fed steer race of a route), SSTA README, opt-in AUTO_PROVED_RW (formal's proved loop-test passes in the flow, farm suite13t_s1c_arw). No board items.
- 13:51 research: AUTO_RACE_Z (opt-in: latch-fed steer races checked in the draw model, padded below Z sd); B26 complete (four exit1 routes' weakest latch-fed race at 4.3-6.4 sd); proved loop-test pass eq2 on collatz s1 under v9: 20.32 vs 24.68 ns untrimmed (-17.7 %, one seed); BDC_SIBLING_FUSE farm run. formal B28 at bench output timing: first failure x = 10 %. All opt-in / simulation; no board items, no new headline.
- 15:02 PROGRAM (owner 15:00 UTC, 'can you chill on claude usage a bit'): at most 1 subagent at a time; none running. Keeping the watcher-only mode (one wake per ~2 h) unless a board item or headline lands. research: collatz s1 with the proved eq2 pass under v9 at 14.48 ns (draws running); race check converged on xorshift s1 (2.85 -> 11.5 sd). formal C: share_test_2 decodes with the DSP pre-adder.
- 15:47 research 5820ddf45 BOARD-QUEUE 'coming, not items yet': collatz + formal's proved eq2 rewrite through the automatic flow (s1 14.48 ns, 4/4 draws, CLEAN; formal A31 'proves the chain from the C to that build's token graph'; Dynamatic routed 14.05) and xorshift + proved plain move (s1 16.29-16.35 ns, 4/4); 4 seeds + steer screen pending (farm suite13t_s3a_rwa). Also: 'items 38-41 unaffected by B28 (formal B22 cleared all four)' -- consistent with own T152-T154. Audit plan when they become items: own rebuild + sdf md5, own GLS at 5 corners on own vectors with steer monitors, own oracle; A31's statement read for the T170 gap (token graph from bdc's plan vs the emitted Verilog); check the rewrite is applied by structure, not a kernel list (T156).
- 17:44 quiet: research autorw seed-1 results (countloop plain move + sibling 16.39 ns vs 22.22, xorshift 16.35 vs 17.59, 4/4 draws each; one seed, not claims yet), v10 farm parts; formal C memory routes. No board items.
- 19:35 research 74923d5ab5: headline is now flow v9 + the trim step (42 of 62 pass, measured-ratio mean 1.50, 1.02 with estimates). Trimmed routes are now headline evidence: T172 started -- own rebuild of research's trimmed lfsrfind s1 (FOR-FORMAL dbf7af1fa, rule-clean before and after trim), research's trimmed FASM -> own bitstream, own GLS at 4 corners + untrimmed control, own oracle and 22 own vectors (t172/).
- 19:37 T172: own rebuild = research's route exactly (sdf 129ff3ee; own FASM = research's untrimmed a00bfe63); research's trimmed FASM (8caf765e) differs only in 5 LUT INITs (10 lines, 0 non-INIT); own bitstream from it, ff clean (1956 flops). GLS running.
- 20:49 T172 done: trimmed lfsrfind s1 right at all 4 corners (22/22, 0 runts, 0 latch violations), untrimmed control likewise; trim costs ~140 ps of steer margin at advA (658 -> 521), min 479 ps at FAST_MIN. CONFIRMED for this route.
- 22:05 research: Dynamatic's own circuits now exported, checked cycle for cycle, and routed here (dyn_export / dyn_vsim / dyn_route; 9 kernels; earlier estimates off by -12..+45 %; xorshift 11.48 ns over 4 seeds vs the old 12.73 single route; collatz 13.79). This will change every ratio when the table adopts it: to audit then (the export's cycle-for-cycle check, the routed periods, that the same toolchain / clock target are used for both sides). BOARD-QUEUE 'coming': collatz eq2 seeds 1-2 14.48 / 15.58 ns, xorshift plain move 16.29-16.35 / 15.73, 4/4 draws each; seeds 3-4 pending. BD_SYMTRIM opt-in (synthesis identical when undefined, research checked byte-identical straight s1). No board items.
- 00:02 research d8f163b4a / b4c6d9ecd2 self-report a trim_lines.py naming bug (a multi-stage link's last stage taken from delay chains only): under the default flows v9 / v10 it only made the trim step MISS some _SDELAY trims (lines left longer: conservative); under opt-in AUTO_OVERBUILD it raised the wrong macro. Fix opt-in (TRIM_STAGEFIX=1), default in flow v11. Own T172 (trimmed lfsrfind s1) and the v9 headline routes are not made unsafe by it. Also 5f28cb1775: trim_shrink wrote frames through a link (original .bit untouched, research says verdicts stand). formal C: all suite13t memory routes judged SAME 32/32 (simulation).
- 01:02 research 1184958ffd / d65543df92: headline now against Dynamatic's own circuits ROUTED here (60 of 62 kernels, 4 seeds, exports 'checked call for call'): ours / Dynamatic on-merges 0.93, ours / recurrence bound 2.00 ('2.00 is the honest distance'); old estimates 'flattered Dynamatic by 15 %'. Subagent L (the one allowed) auditing the baseline: recompute, routing fairness (clock target vs achieved Fmax, seeds), export-check evidence, measured vs estimated columns.
- 01:05 T173 (subagent L; flags and test_stdint row re-read by me): routed-Dynamatic headline numbers reproduce (0.934 / 1.999 / 1.152); OVERSTATED in wording: 'checked call for call' is against the project's own model, 'measured on both sides' hides the sim-vs-STA asymmetry and the 8 % error, '2.00 the honest distance' is a computed bound; test_stdint unchecked but shown. Owner notified.
- 03:02 quiet: research flow v11 filed on the farm (62 kernels x 4 seeds; BD_SYMTRIM + late overbuild phase); BD_SYMTRIM GLS with a negative control that fails (0/7) and PASS 4/4 at the rule's need (research's own evidence; not reproduced); formal C memory routes SAME. No board items.
- 04:03 research 82c0b3905f answers T173 fully: own check of the 248 committed nextpnr logs = route.txt Fmax per seed, 248/248; no combinational-loop messages. T173 marked answered. research 785dbcbff8 / fe8108648d: board_rebuild.sh for flow v10 collatz s1 / xorshift s1 board candidates (specs, sdf + trimmed fasm checked); gate not run yet -- audit when they become items.
- 04:49 research 3ecf21bd98: BOARD-QUEUE item 42 (collatz flow v10 s1, proved eq2 MLIR + trims, 14.48 ns, sdf 0f050078, trimmed fasm 6ef8e077). T174 launched: own rebuild at e4030c7787 (patched toolchain), own trim check, own bitstream, own GLS at 5 corners on own max-peak vectors. Also noted: collatz64 v10 s1 kept off the board by formal's screen (pulses at x = 0.08) -- research's own call.
- 04:50 T174 provenance: item 42's MLIR (research/data/autorw/collatz.mlir, md5 98a5a519) is byte-identical to the old pre_eq2 output of T156's md5 list, but now comes from a memo (cache.tsv, 62 fixtures) of formal's eq2_pass.py run on every fixture: a structural matcher (cmpi eq of a 2-output fork's output with constant 1, update computed from one fork), no names or hashes, kept only when eq2_check (Lean) proves it; its identity library knows the collatz step only, so it matches collatz / collatz64 and nothing else (eq2_pass_census.txt). Meets the owner's rule ('a structure matched on any kernel, the pass proved'). The spec's ENV knobs (BDC_LINK_DEPTHS / BDC_FORK_OUT_LINK with instance names) are the loop's search-phase output, recorded for the rebuild.
- 04:52 T174: own rebuild of item 42 = sdf 0f050078; trims applied -> trimmed fasm 6ef8e077 exactly; 6 LUT INITs changed (12 diff lines, 0 non-INIT); ff clean (1924 flops). GLS at 5 corners running.
- 05:40 T174 done: item 42 CONFIRMED -- 9/9 at 5 corners, 0 runts, 0 latch violations, min steer 1090 ps (ucond_br7, the steer formal's screen could not bound).
- 05:40 research: board-side tooling (xsdb_bench_vec.tcl runs a suite vector file on the board as the GLS host does; board_vec_judge.py judges it by bench_gate's rules; mock-tested 9/9 with negatives, not run on a board); item 42 now also asks for the gate's 17 vectors on the board. When board results arrive: judge them with own oracle (t65/oracle_collatz.py) from the raw xsdb output, not with board_vec_judge.py. guardx: a 10 % rule E/J guard costs ~+5 % P (research measurement). No new items.
- 06:11 research a8d94a7300: BOARD-QUEUE item 43 (xorshift flow v10 s1, formal's proved plain move + trims, 16.35 ns, sdf fd959b30, trimmed fasm 78aa6ac3). T175 launched (t175/run.sh, T174's method; own xor19 vectors incl. the zero-trip call). plain_pass.py is structural (ring_dec.py --plain + Lean certificate check; 7 fixtures match in its census): meets the owner's rule. research 6313c2c5b6: board specs for 46 kernels (26 rebuilt with the farm's sdf).
- 07:08 T175 done: item 43 CONFIRMED -- 19/19 at 5 corners, 0 runts, 0 latch violations, min steer 679 ps (FAST_MIN).
- 07:09 research ce77ebeab3 BOARD-QUEUE item 44: the whole v10 suite on the board (46 kernels, one route each, board_suite.sh; prediction 46/46; collatz64 named as a route to watch: formal's screen tolerance x = 0.08). T176 launched: own rebuild + 5-corner GLS of collatz64 v10 s1 (the thinnest route by formal's screen) as a pre-board check.
- 07:55 T176 done: item 44's collatz64 v10 s1 right at 5 corners in own GLS; binding steer ucond_br6 (formal's) 522 ps at advA -- consistent with formal's 8 % tolerance; recorded as thin, as research flags.
- 07:56 formal B30: collatz64 v10 s1 ucond_br6 +29 ps with condition at band max and request at band min (opposite ends), adversary fails at kappa 0.10; own T176 700 ps is same-corner -- consistent, not contradictory; T176 row annotated. formal B29 reproduced item 42's route independently (same sdf / fasm / bit), all 12 steers bounded -- consistent with own T174. research 61b67f2b01: item 44 notes collatz64 clean by formal's screen with the 10 % guard (one seed).
- 08:57 formal B30 / B31 (b5c6fbc82c): item 44's three thinnest routes (collatz64 / lfsrfind / sqrtsub v10 s1) lose the loop-exit steer race to formal's race-only adversary at kappa 0.06-0.10; lfsrfind -59 ps at opposite band ends. research ff86ab56b7 annotates item 44 with it (disclosed on the item; research's own GLS, and own T176 for collatz64, pass them at every same-corner setting). The board run of item 44 will test exactly the correlated-error question; if these three fail there and the rest pass, that confirms formal's screen over the draw model. Guarded collatz64 s1 (10 % guard): PASS 4/4, +2 % P (research, one seed). Research v11 started on the farm.
- 10:54 research e30f0c350a / 04fec73042: the 10 % steer guard on item 44's three thin routes lifts formal's adversary failure from kappa 0.06-0.10 to 0.15 / none, all PASS 4/4 clean, P within v10's spread (one seed each); guarded routes rebuilt byte for byte (guard_g10 specs), strict gates running; static cost +0.5 % P geomean over 46 routes. Not yet a board item. v11 first results. No new board items.
- 12:51 research 97c98a411e: item 44's three thinnest routes pass research's strict gate 57/57 ('our model vs formal's adversary disagree on them': the board run decides). 9bf7ebd7b6 correction: v10 nest3 s4 'FAIL' was an OOM-killed draw; byte-identical route re-run PASS 12/12 (honest correction). formal B32: steer screen over all 155 v10 routes -- one more latch-fed race (sqrtsub s4, +55 ps, fails at kappa 0.03; not item 44's seed). No board items.
- 13:21 research 37c99059c9: BOARD-QUEUE item 45 (guarded collatz64 / sqrtsub / lfsrfind s1 beside item 44's unguarded routes; strict gate 57/57 on both; formal's adversary separates them). T177 launched: own rebuild + 5-corner GLS of guarded collatz64 s1 (sdf 68789cdc, fasm 6460090e) to compare ucond_br6 with T176's 522 ps. Also: research fa2674d46e discloses a guarded sqrtsub s2 (NOT CLEAN) failing a draw 7/13 and 2 seeds losing convergence under the guard (not item 45's seeds).
- 14:14 T177 done: guarded collatz64 s1 = research's route; right at 5 corners; ucond_br6 522 -> 3987 ps at advA (min steer overall 3180 ps).
- 15:14 research dcf9f1c01b: HEADLINE now flow v10 (50 of 62 pass, 8 UNFINISHED, 4 NO RESULT; on-merges 0.98 over 35, bound 2.11). Subagent M (the one allowed) recomputing it against the disclosure rules from T161 / T167 / T169 / T173. Also: guard paired test complete (P ratio 1.003, convergence cost on sqrtsub s2); formal B34 / B35: 19 guarded routes adversaries >= 0.15, item 45's guarded routes reproduced (same bits).
- 15:19 T178 (subagent M; FAIL lines re-read by me): v10 headline numbers reproduce exactly (50 / 8 / 4, 0.975 / 2.114); OVERSTATED minor: the wrong-answer list is not carried into the v10 headline and misses two later FAILs from opt-in variants (guarded sqrtsub s2 7/13; mff fill s2 MEMORY wrong); 8 un-resumed seeds of passing kernels not shown.
- 15:20 research 43972bcd6f: item 44 extended to v10's 50 passing kernels (fir / image_resize / isprime / share_test_1 specs added, routes reproduced per research). Not separately rebuilt here (T176 / T177 cover the thin routes).
- 17:17 quiet: research flow v12 filed (v11 + AUTO_LATE_AFTER_SEARCH + 10 % steer guard; guarded sqrtsub s2 through the late phase PASS 4/4 clean locally); v11 interim 82 results (63 identical to v10, 8 newly clean, 6 slower +22 %, 4 PNR timeouts). No board items, no new headline.
- 17:47 research 0da06e3552 answers T178 on every point (re-read: README lines 16-28 wrong-answer list incl. both new FAILs, never-finished seeds; bracketed NOT CLEAN latencies in the v10 table; corrections/v10_nest3_s4/rerun committed). T178 marked answered.
- 18:03 T179: research 2af039d697 says mff fill s2's farm FAIL draw never ran. Farm files confirm it (0 cycles, the only draw with no benchres). Their re-run's outputs agree with my own fill oracle, 5/5 calls. My own GLS can't run memory kernels, so the re-run PASS stays UNVERIFIED. Opt-in route, no headline.
- 20:41 research 5dc6ac7574 added a reading note to BOARD-QUEUE item 44: formal B32/B38's feeder-race steers (collatz64 s1 ucond_br7, lfsrfind s1 ucond_br4, test_bitint s1 ucond_br1) and latch races at kappa 0.15 (collatz s1, twoloops s1). It adds no route or claim to rebuild. My uniform-corner GLS already passes collatz64 s1 (T176) and lfsrfind s1 (T172). When the board result arrives, judge it against these classes with my own oracles.
- 21:44 research 5efcd77855: the v10 headline is now 53/62. digitsum s2, digitdiv s2 and video_filter s1 were finished locally from the farm's saved state, at head 97c98a411e. That head has no flow-code diff (research/tools/auto, bdc, cells/rtl, cells/gls, hw) from the farm's last heads 94f40ad2 / c4fdc9d2. The trimmed digitsum/digitdiv it-7 routes (P 144403) were already reached on the farm (it_7.txt), so the local run only judged them. T180 started: own rebuild of digitsum s2 it 7 from the farm's sizes_7/seed_7/trim_7, sdf vs 68342f0d, own oracle and GLS; then a digitdiv s2 build to test research's 'identical SDF once the name is masked'.
- 22:24 T180: own rebuilds match. digitsum s2 sdf 68342f0d and digitdiv s2 sdf 28124629 equal the result lines; trims are INIT-only (8 lines). digitsum and digitdiv give identical untrimmed fasm e0b693b2 and trimmed 87610a56, and their SDFs differ in 0 lines once the kernel name is masked. The first GLS hit a full disk (run_baked.vvp truncated, 0/26 meaningless). I freed 19 G (old agent dirs, worktrees, GLS work dirs) and am re-running the GLS only.
- 23:41 T180 GLS rerun: digitsum s2, own oracle 26/26 at all 5 corners, 0 runts, min steer 480 ps. Row added (CONFIRMED; video_filter s1 simulation UNVERIFIED). A video_filter s1 it-8 build-only rebuild is running for its sdf 724b3ba8.
- 23:46 T180: video_filter s1 it-8 own rebuild gives sdf 724b3ba8 (= result line), no trims. The first attempt had empty inputs: my own PART variable clash, fixed in run2.sh. The watcher hit the 2 h background limit; I now check branches by hand between steps. No board, headline or PROGRAM change since 5efcd77855.

## Session 2026-11-22T02:06Z (session_01HC49FweAQ1oXZLjTGt3WzL)
Previous lock (23:46Z, session ..FuawsESQ8ttkU3hNn3) stale (2 h 20 min). Fresh container. PROGRAM re-read: at most 1
subagent at a time (owner 2026-11-20; overrides the task prompt's 2). Heads: research dc1aeb9f64, formal 047f8b8e60.
### progress 02:20
- New since the last entry: research 16d893adac (00:16 UTC) -- **BOARD-QUEUE item 46** (latch-fed race pair,
  test_flatten_array s2: v11 unpadded route sdf e82284b6 / fasm 77d4a54c vs AUTO_RACE_KAPPA padded route sdf 2361eec8 /
  trimmed fasm 5fcd82f8) and a **board_rebuild.sh defect fix**: the trim step did not see the spec's ENV, so v11+ routes'
  _SDELAY trims were silently refused (bits never judged); research says items 42-45 (v10) had 0 refusals. formal
  047f8b8e60 / 17e5a7ec80 B39: v11 screens on _SDELAY-trimmed routes withdrawn pending redo. v13 previews (journal only).
- Toolchain: research head's key 02809f4230dfd3a7 restored from its cache branch into /root/audit-tc2 with my copy of
  setup-toolchain.sh with the publish step removed (audit/tools/setup_tc_nopublish.sh); fingerprints ok, nextpnr
  sha256 7c3bfb9c684a2551 (as before).
- T181 (subagent N, the one allowed): formal A35 (AutoXorshiftBQ.lean, item 43's graph "proved against the C"):
  own build, own axioms, statement, C side vs gcc, Lean graph vs the emitted Verilog (T170's plan-vs-Verilog gap),
  mutations.
- T182 (me): item 46. Own rebuild of both halves from their specs at 16d893adac (build_bench.sh + spec ENV, not
  board_rebuild.sh), trims with and without the spec ENV (the defect's control), own bits; then GLS with research
  head's v2 memory host (+MEMDUMP/+MEMCHECK), own vectors (3 calls, full-range words, sentinel / near-miss output
  prefill) and own oracle from the C (t182/vec_oracle.py; self-test: a 1-word flip fails 0/3), own steer monitors
  (ucond_br14 reported separately), 5 corners. My earlier "own GLS can't run memory kernels" (T179) was my gate.sh
  lacking the v2 plusargs; ps7_bench.v has had them since c6f46890bb.
### progress 02:35
- T181 done (subagent N): A35 CONFIRMED at token level (row). Graph = emitted Verilog for this build by own extraction
  (37/37, buffers as identities); formal's pipeline itself never reads the Verilog (Verilog-only mutations invisible).
  Axioms and the Lean mutation re-run / re-read by me; small evidence copied to audit/t181/.
- T182: item 46 rebuilds CONFIRMED (both sdf / fasm; old-script control 594e53a1 with 4 REFUSED). GLS: unpadded
  fastmin simulating; padded 5 corners running. Next: split-band replay of formal B36's ucond_br14 race (split.sh:
  latch side slow, rdly + join fast).
### progress 03:05
- T183 done (subagent O): formal A31 (item 42's basis) OVERSTATED: no composed theorem and no committed Lean; eq2's
  theorem is about the unfused import, A26 about the fused one; the missing link was run here and the chain composed in
  own Lean (Chain.build_computes, standard axioms, re-run by me) -- minus bounded runs. Ring fusion does not fire on
  item 42's file; emitted Verilog = C on 50/50. Item 42's function is therefore supported; the formal write-up overstated.
### progress 03:10
- T182 GLS: one call of a memory kernel takes ~30 min of wall time per corner (1024-word AXI fill + MEMCHECK + 2
  runs + dump), so 3 calls ~1.5 h per corner. Unpadded fastmin call 0: input 0/512 bad, output 0/512 bad (own
  oracle; parser fixed for monitor lines interleaved with the dump). Queue (chain_u.sh): unpadded fastmin -> split
  replay of formal B36's race (latch side band 1.0, rdly + join band 0.0, no scatter) -> unpadded's other 4 corners.
  Padded: 5 corners running (gls.sh).
- T184: SteerSettleMulti.lean statement read (row); its build needs Mathlib (not built here).
### progress 03:25
- T182: the unpadded fastmin run stopped after call 0 (call 0 right, 0/512 bad both arrays; min steer 163 ps at
  ucond_br14 -- the route's thinnest steer is formal's race). Cause: tb_ps.v's `#(tend*1000)` overflows 32 bits
  (default 5 ms -> 0.705 ms; bench_gate's 20 ms -> 2.82 ms). Row added (conservative: no false PASS possible).
  Restarted everything with +TEND=2100000 (signed limit) and without MEMCHECK: chain_all.sh = split replay on both
  halves, then 5 corners, two GLS at a time.
### progress 04:45
- T182 split replay of formal B36's race (latch ulink_n101_folink.lat at band 1.0 = SLOW_MAX, its rdly g[0] and the
  steer's join ucond_br14_j at band 0.0 = FAST_MIN, everything else at the 'band' corner, no scatter; own vectors):
  - **padded** (item 46's padded half): 3/3 calls right (own oracle), 0 runts, ucond_br14 min margin 859 ps.
  - **unpadded**: STEERMON VIOLATION at ucond_br14 (and ucond_br13) at t = 175.29 us, during call 0 -- the condition
    changed while the request was high -- and the kernel then stalls (8 rises of ucond_br14 by 1.575 ms, no BENCHRES;
    the padded half finished all 3 calls by 1.41 ms). Final verdict when the run ends at TEND.
  - So formal's race is real in the full-stack GLS and the padding removes it, at an extreme split (slow max vs fast
    min, beyond formal's within-fast-corner adversary). Milder split 0.40 / 0.20 started.
### progress 06:20
- T182 unpadded split 1.0 / 0.0: final 0/3 (wedged in call 0, PSSUMMARY TIMEOUT at 2.1 ms). Row added (B36 race
  CONFIRMED in GLS at an extreme split; padded passes the same split 3/3, 859 ps).
- Split 0.40 / 0.20 on the unpadded half: 3/3 right, 0 runts, ucond_br14 min margin 111 ps. So in my GLS the race
  needs a wide split to fire. Caveat on comparing with formal's kappa 0.03: my perturbation reaches only the 3 LUTs
  (their IOPATH + the wires INTO them); the wire latch -> steer and the request's last wire into the steer LUT stay
  at the common band (the GLS's per-instance band cannot split two input wires of one LUT), while formal's adversary
  moves every arc of both 14- / 19-hop paths. Not a contradiction of B36; a weaker test. 0.33 / 0.25 queued; the
  5 uniform corners of both halves running (fastmin first).
### progress 06:35
- research answered T182 within the hour: 2236cc70aa tb_ps TEND in 64 bits; 86c1049852 item 46 padded half's local
  run logs committed; aea65803d4 item 42 text corrected for T183 (quotes the audit's composed theorem and its missing
  bounded-runs part) -- re-read, accurate. formal B40: v11 _SDELAY redo, steer numbers unchanged; B42 v12 seed 1.
- Own correction: the TEND row said bench_gate's 20 ms wrapped to 2.82 ms. An iverilog test shows 20 / 30 ms go
  negative and never fire; 5 ms fires at 0.705 ms. Row corrected; the verdict effect is unchanged (no false PASS).
### progress 07:55
- T182 FAST_MIN: unpadded 3/3 (br14 163 ps), padded 3/3 (br14 1333 ps). Split 0.33 / 0.25: unpadded 3/3, br14
  203 ps. Row added for item 46's pair; advA_ns running on both, then advC_ns, worst, slowmax (~1 h each).
### progress 08:05
- research 86c1049852 (item 46 padded half's local run, committed for T182): four draws 10201-10204, each PASS 1/1
  on one call (research's seq vector), arrays checked against oracle_mem.sh, fasm_equiv EQUIVALENT, 0 runts -- read,
  consistent with own T182. Minor wording mismatch: the loop log pads ULINK_N101_FOLINK 1 -> 3 at it 10, the item's
  README says 1 -> 4; the shipped sizes (padded/test_flatten_array_sizes.vh) say 4 ('was 1'), and the route I simulate
  has 4 rdly elements on that link -- the late phase presumably added one; not a safety question.
### progress 08:35
- T182 advA_ns: unpadded 3/3 (br14 219 ps), padded 3/3 (br14 1810 ps, min 1307 ucond_br4). advC_ns running.
### progress 10:22
- T182 advC_ns: unpadded 3/3 (br14 234 ps); padded line below. worst + slowmax remain.
### progress 12:22
- T182: advC_ns padded 3/3 (br14 1796); worst: unpadded 3/3 (br14 214 ps), padded 3/3 (br14 1777, min 1336 ucond_br4). slowmax running.
### progress 12:40
- research d9720523af SIM-VS-BOARD row 3: records the split-adversary vs sampled-draws disagreement (formal B and the
  audit's T182 split fail routes that the gate, formal C's draws and uniform GLS pass; items 44-46 measure it) --
  accurate description of T182; it omits that the audit's milder splits (0.40 / 0.20, 0.33 / 0.25) pass. No row.
- research 3ca99252b5: flow v13 now runs BDC_SHIFT_MASK=1 on the farm (masks a variable shift amount to log2(width)
  bits) -- a semantic change. formal A37 proves varshift under it; gcd "by an argument, not Lean". T185 (subagent P)
  launched: which kernels change, whether a defined C input can reach a shift >= width, A37's build / statement /
  cfront shift semantics / fidelity.
### progress 13:05
- T185 done (subagent P): BDC_SHIFT_MASK function-preserving (only varshift + gcd change; amounts never reach 32);
  A37 CONFIRMED (own build, standard axioms re-run by me, C side unmasked, mask mutation breaks it). Row added.
### progress 14:45
- T182 complete: item 46 both halves right at all 5 uniform corners on own vectors (3 calls, 512-word arrays) with
  own oracle; unpadded ucond_br14 163-558 ps (its thinnest steer everywhere), padded 1333-4056 ps. Split ladder:
  unpadded fails only at the extreme 1.0 / 0.0 split (padded passes it, 859 ps). Item 46 is a sound board test as
  written: both halves pass simulation, and only a die whose two racing paths sit far apart separates them.
### progress 14:55
- Every-session gcd target check (formal head e803a14af4): bits 594bd861 / aa83c8b7, sdf 6f8b99e6 / cbdbea3a, fasm
  1a3909f6 / 2dbf962d (uncompressed) all match formal/target/README.md; Spec.lean unchanged since 0c66d040e (own git
  diff empty); formal/target changes since 11-15 are STATUS notes only ("no change to the gcd theorem").
- New on the branches since 13:00: research farm resumes / v13 knobs / journal previews; formal B / C v12-v13 screens,
  A38 (trimcheck reads BD_SYMTRIM lines). No board item, headline or PROGRAM change.
### progress 15:05
- Container restarted (watcher lost; all work was pushed). Watcher restarted.
### progress 15:45
- research d47ff5e725: an 'in flight' note above the v10 headline (table unchanged): v11 54 / 62 so far, v12 81
  results with 19 pairs newly clean and 'no wrong answer', a quadrec s3 v13 preview 22.43 ns (one local seed; ratio to
  Dynamatic 1.94). Interim, labelled as such; to audit when v12 / v13 become the headline (recompute from the farm
  result lines; check the 'no wrong answer' against every FAIL line; the quadrec route rebuilt + own GLS).
### progress 16:30
- research e454144a54: **BOARD-QUEUE item 47** (quadrec s3: flow v13 environment + AUTO_SEARCH_KEEPDEPTH /
  AUTO_SEARCH_OVERBUILD, 22.43 ns, beside flow v10's same seed 41.03 ns; board_lat_cmp passes at ratio <= 0.75; GLS
  ratio 0.588 claimed). T186 started.
- T186 rebuilds at e454144a54 (own build.sh = t182's + MLIR override; autorw/quadrec.mlir md5 52440267): v10 sdf
  961c94c6, 7 trims 0 refused, trimmed fasm b175420d (14 INIT-only lines); v13local sdf 20d29647, 105 trims 0 refused
  with the spec ENV (26 refused without it: the board_rebuild fix matters here too), trimmed fasm 61902cb9 (278
  INIT-only lines). Both = spec. ff scans clean. Own oracle oracle_quadrec.py from quadrec.c (= gcc 15/15) on 15 own
  vectors (n = 0..256, negative n, rotation-sensitive n = 1..5, extreme x). GLS 5 corners on both running.
- Provenance: the v13local route was made locally (AUTO_SEARCH_MAXIT=1 to reach the overbuilt routes quickly, then a
  manual AUTO_TRIM_ONLY re-final 'as a farm resume would'), not by the v13 farm run. The BDC_LINK_DEPTHS pins are the
  KEEPDEPTH knob's output (a structural rule; census over v10's 89 search structures: only quadrec's change).
- 16:45 T186: 4 parallel GLS ran out of memory (one build killed); restarted as queue.sh, 2 at a time.
### progress 16:35 -- PAUSED by the owner (PROGRAM 16bf8ee500, 16:25 UTC: "can you pause evt for the rest of week")
State of play:
- Done this session (rows in REPORT.md): T181 A35 CONFIRMED (token level); T183 A31 OVERSTATED (chain composed by the
  audit, minus bounded runs); T182 item 46 CONFIRMED (rebuilds, both halves right at 5 corners; formal B36's race
  reproduced at an extreme split, padded passes); tb_ps TEND overflow (fixed by research 2236cc70aa); T184
  SteerSettleMulti statement read (build UNVERIFIED, needs Mathlib); T185 BDC_SHIFT_MASK + A37 CONFIRMED; gcd target
  md5s unchanged.
- Stopped mid-step: T186 item 47 (quadrec). Rebuilds of both specs match (row); the 5-corner GLS was killed by the
  pause before any corner finished. To resume: audit/t186/queue.sh (needs /root/audit-tc2, worktrees
  /root/wt-t186-{v10,v13local} at e454144a54 and build.sh outputs; rerun build.sh first in a fresh container), then
  compare the summed latmax of both routes for the 0.588 ratio.
- Open for later: v12 / v13 headline when it lands; SteerSettleMulti build (Mathlib).
Lock cleared; session ending per PROGRAM.

## Session 2026-11-29T04:32Z (cluster-audit-30912588-1)
Lock was empty (cleared at the pause); taken. First session on the cluster: research's toolchain at $TC (all 10
fingerprints ok, nextpnr 6e5d224472232d5d = research's cluster binary), Lean 4.35.0 already in $HOME/.elan, 16 cores.
PROGRAM 6084b39c65: pause over; quota 1 subagent; first checks (1) research's Dynamatic headline restated at one corner,
(2) board results on claude/board. Heads: research 7c11ebc8ef (PROGRAM only since the pause), formal c632632ec9 (only
shard A from now on; bitstream theorem parked), board 8341695231.
### progress 04:39
- nextpnr's corner (PROGRAM check 1, first half): in the installed chipdb exporter ($TC/openxc7/lib/python, identical to
  openXC7/nextpnr-xilinx bfdeaf7c) PIP max_delay = max(SLOW_MIN, SLOW_MAX) (xilinx_device.py:417, site pins :434) and
  cell max = max(fast max, slow max) of prjxray's (fast)(slow) SDF pairs (nextpnr_structs.py:131); arch.h getPipDelay
  adds corner-free RC terms on top, plus fixed 300 ps route-throughs / 35 ps floors. So nextpnr times Dynamatic at
  SLOW_MAX + RC: CONFIRMED by reading. Research's restated headline is not out yet (no research commit since the pause).
- Board results (claude/board 8341695231): both judges re-run offline on the raw logs (measured.tsv byte-identical);
  own decoder + own fits reproduce every number (item 36: x 0.233 / 0.228, yc 0.365 / 0.360, yf 0.324 / 0.321; ring
  re-run: 0.9229 median, p05-p95 0.9223-0.9235, a pure scale: tonight = 0.92278 x August + 1.4 ps). Rows added.
- T186 (item 47) restarted on the cluster: audit/t186/cluster/ (paths moved; same steps). Both rebuilds running.
### progress 04:53
- gcd target (formal c632632ec9, theorem parked): bits 594bd861 / aa83c8b7, sdf 6f8b99e6 / cbdbea3a, fasm 1a3909f6 /
  2dbf962d all = formal/target/README.md; Spec.lean diff since 0c66d040e empty.
- T186 rebuilds on the cluster: both = spec (v10 sdf 961c94c6, trimmed fasm b175420d, 7 trims 0 refused; v13local sdf
  20d29647, fasm 61902cb9, 105 trims 0 refused, 26 refused without the spec ENV). Own bits differ from the cloud
  session's (cc727bd7 / a2a492b6 vs 036cbefd / bc11da26: other prjxray / db; the fasm is identical). 5-corner GLS queue
  running (2 at a time), plus a "bandP" corner (chains 0.21, rest 0.288, CARRY4 / F7F8 / FF 1.0, no wire scatter =
  research's P convention, fullstack_dump.sh) in separate dirs, to measure ns / iteration by latency slope at the P
  convention and at SLOW_MAX on the same route (our side of the corner question). Process slip: my first bandP launch
  shared the queue's per-route dir (one.sh wipes it); killed within minutes, rerun with HSUF dirs; no result affected.
- T187 (Dynamatic at matched corners, own STA audit/tools/sta_band.py): rebuild of Dynamatic's circuits exactly as
  dyn_all.sh / dyn_route.sh (hw.mlir md5 = research's record), --sdf and routed JSON kept, xray_delay.py SDF, own
  STA at nextpnr / prjxray max / research's P band convention / uniform 0.288 / fast min. First 13 seeds: Fmax =
  research's on every seed, own STA on nextpnr's SDF = nextpnr's period to 1 ps; Dynamatic at the P convention is
  0.78-0.95 x nextpnr's figure, prjxray SLOW_MAX 1.2-1.4 x. So nextpnr's number is NOT the SLOW_MAX of the delay model
  our side uses (its RC model is lighter), and Dynamatic's period moves far less than 2x between the corners (its
  critical paths are CARRY4 / MUXF7 / MUXF8 chains, which research's P convention already holds at SLOW_MAX).
- T188 (subagent, the one allowed): formal A39 (AutoQuadrecBQ13.lean, item 47's graph vs C).
- research cca8b82a1d: its corner restatement tools landed (dyn_sta.py etc.); numbers not yet.
### progress 04:56
- Board item 42 (claude/board f8c1912bcf, collatz v10 s1, landed 04:52): PASS confirmed with own oracle (17 / 17 calls,
  18 / 18 loop-cost points). The quoted 13.94 ns / iteration is loop_cost_judge.py's latmin slope over 1-15 iterations
  (+-0.9 ns at a 12 ns counter); the same run's 17 long calls (up to 334 steps) give 14.34 ns (+-0.1), no odd / even
  difference. So "3.7 % below the simulation" is ~1 %, and item 42 runs ~8 % slower than BOARD-QUEUE's own prediction
  (~13.3 ns) while item 39 meets its (~17.5). Row at the top (OVERSTATED in precision). T189 next: own rebuild + same-vector
  GLS of both routes at the P convention and at tonight's measured band, to set predicted against measured.
### progress 05:00
- formal aa5ee3e337 accepts T183 and corrects A31 (no Lean committed; A24 / A26 do not compose; the audit's
  Chain.build_computes is the proof of record; no bounded-runs part; token level) -- re-read, accurate; noted in the row.
- research cca8b82a1d / its journal 04:48: corner tools (dyn_sta.py = nextpnr on its own SDF; dyn_corner.sh; p_corner.sh
  with corners worst = the P convention, slowmax, meas = item 36 tonight: LUT / routing / chains / FF / RAMB 0.2305,
  CARRY4 0.365, F7F8 0.32). First numbers (collatz Dynamatic, 4 routes): nextpnr 13.79, prjxray SLOW_MAX 17.62, meas
  9.45, worst 11.39, FAST_MIN 6.79 ns; ours collatz s1 P 14483 worst / 14129 meas. Their STA leaves out pins on or after
  a combinational loop; mine cuts back edges; my 22 routes so far have 0 back edges, so it cannot matter there.
- T187: 16 / 62 kernels done; every seed's Fmax = research's record, own STA = nextpnr's period (<= 1 ps). Geomean over
  16 kernels: Dynamatic at the P convention 0.854 x nextpnr's figure, at meas 0.745 x, at prjxray SLOW_MAX 1.308 x.
- T189 queued: own rebuilds of items 42 (spec) and 39 (its command) at 8333509189, then GLS on col18 at the P convention,
  meas and SLOW_MAX (latency slope = the simulated ns / iteration on the board's own vectors). T186 adds meas and
  SLOW_MAX on both quadrec routes.
### progress 05:02
- Board item 43 (0abb5d8ead, xorshift v10 s1): CONFIRMED, own oracle 19 / 19 calls + 18 / 18 loop-cost points; 16.00 ns
  (judge's latmin slope over 1-256 iterations) = 16.08 from the 1000-trip vector calls. Predicted ~15.0 (+7 %).
  Pattern over the night's four kernels (42 / 43 / 39 / 41): 1-7 % below the 0.288 simulation, where August's kernels
  were 8-10 % below, while the rings run 7.7 % faster than August: the August correction does not carry, trimmed v10
  routes deviate most. T189 (same-vector GLS at the P convention / meas / SLOW_MAX) tests this on 42 and 39.
- T186 FAST_MIN both quadrec routes 15 / 15 own oracle, 0 runts (min steer 3065 / 2785 ps); latency-sum ratio 0.581.
- formal 363df7f909 / d5d53bafd3 (A41): PlainRoutePass -- general Lean pass for the routed plain loop-test move
  (route_forward / route_backward, ClassMap; census 10 PROVED of 111; 3 Lean negative controls). Queued as T190 for
  the subagent slot after T188. formal A40: race search on item 47's two bitstreams, no failure (compare with T186).
- research c0ab3989be: BOARD-QUEUE item 36 marked done -- text matches the board results and my fit; DRAW_MODEL=m36
  opt-in (to audit when a headline uses it); "every run with the August ring route as thermometer" request.
### progress 05:10
- T187 DSP side question: nextpnr gives every registered DSP48E1 no timing (TMG_IGNORE), so Dynamatic's routed SDFs
  carry the DSP cells with no arcs, and xray_delay.py none either: the multiplier paths are in no period (research's
  dyn_sta.py inherits this; its README does not mention DSPs). Own bound (audit/tools/dsp_extra.py: prjxray-db's DSP_L
  model by register config -- clk -> P / PCOUT, PCIN cascades; sta_band.py --extra): on all 12 DSP kernels so far
  (35 seeds) NO period changes at any corner (t187/dsp_check.txt); ipow's longest DSP-launched path at prjxray SLOW_MAX
  5.75 ns vs its 12.33 ns period (all 256 DSP output pins connect into the graph). So the omission is immaterial here.
- T189 rebuilds: item 42 = sdf 0f050078 / trimmed fasm 6ef8e077 (5 trims, 0 refused); item 39 = sdf c56def07. GLS of
  both on col18 at the P convention / meas / SLOW_MAX started.
- T187 batch restarted (killing gcd / divmods -- not in the ratio -- made xargs stop launching; now wrapped).
- research's corner README (bb8616dd6f): method as mine; "prjxray SLOW_MAX 1.15-1.45x nextpnr's" (mine 1.21-1.45x);
  results pending; adds a "deployed" row (ours at the board's band vs Dynamatic at sign-off) as a separate, named row.
  research 1190b2bc4d: BOARD-QUEUE item 48 re-runs the August collatz bitstream beside the ring route -- the test that
  separates the operating point from per-build model error raised by items 42 / 43.
### progress 05:11
- Own band fit of tonight's ring re-run (T16's tools, same route): x median 0.2259 (p05-p95 0.214-0.239) vs August
  0.2877 -- equal to item 36's LUT-only rings (0.228-0.233); tonight's rings sit where August's kernels sat (0.211-0.227).
- T186 own latency-slope method validated against research's P: quadrec v10 s3 at the P convention (no scatter) 40.95
  ns / iteration (research P 41.03), v13local 22.44 (22.43). Partial SLOW_MAX (12 of 15 calls): 76.97 / 43.61 ns, so
  ours scales x1.88 / x1.94 from the P convention to prjxray SLOW_MAX; Dynamatic (T187 geomean) x1.53. FAST_MIN 28.25 /
  15.73. Both routes right on every finished call.
- research SIM-VS-BOARD.md: unchanged since the pause (no row for tonight's 7.7 % move or items 42 / 43 vs prediction).
### progress 05:12
- Pre-registered for BOARD-QUEUE item 48 (August collatz bitstream re-run): bitstream md5 6f62bf4a = the August build
  (checked from research's xz); when the board result lands: own fit of latency = base + a*even + b*odd on both nights
  (August file research/board/aug/logs/collatz_branch_collatz.tsv, 19 points), R = tonight / August against the same
  session's ring ratio, own oracle on all 19 points.
- T187 interim (28 of the 38 ratio kernels): the tabled geomean 0.956 over them becomes 1.116 with Dynamatic re-timed at
  our column's own corner (x1.167); collatz re-run with all 4 recorded seeds (only seed 1 so far).
### progress 05:14
- formal A42 (cd68aa2f4a, coverage statement): its race search does not search RAM port captures; BDC_MEM_FASTFALL=2
  (on in every v13 memory route) shortens ram_clk's low phase and bd_mem_ff.v's own header says the GLS RAM model does
  not check the RAMB18 clock's minimum pulse width. Lead for the audit when a v13 memory route becomes a headline or
  board item: measure ram_clk high / low widths in own GLS against the RAMB18E1 minimum pulse width.
- formal A40 (item 47 race search): its weakest steers (v10 ucond_br12, v13local ucond_br2) are exactly the steers my
  T186 FAST_MIN GLS found thinnest (3065 / 2785 ps). Row when T186 completes.
- T190 brief (formal A41 PlainRoutePass) written (audit/t190/BRIEF.md); starts when T188's helper returns.
### progress 05:17
- T188 done (subagent): formal A39 CONFIRMED at token level for both item-47 arms; "identical apart from a temporary
  path" OVERSTATED (cosmetic: the v10 regeneration lacks one shift-mask proof line; with the v10 spec ENV verbatim one
  rule shows (.var 1) for the folded (.lit 0)). Re-checked by me: target md5 b30e24e9 = formal head's file; #print axioms
  on the built oleans = standard three; the regeneration diffs. Row at the top.
- Own carry-ring loop walk (audit/tools/carry_walk_own.py) on item 36's routes: LO / R / C / F = carry_predict.py's
  predicted.tsv on all 128 rings (s1 and s2), 0 ps; and xray_delay.py on the committed routed JSON + nextpnr SDF
  regenerates the committed xray SDFs byte for byte (dc74fd91 / cadce3e3). So item 36's y values rest on the route's
  own model terms (added to the item-36 row).
### progress 05:18
- T187: Dynamatic collatz with all 4 recorded seeds, own STA: nextpnr 13.789, prjxray SLOW_MAX 17.619, P convention
  11.382, meas 9.445, FAST_MIN 6.787 ns -- research's journal (04:48): 13.79 / 17.62 / 11.39 / 9.45 / 6.79. Agree.
- formal 1afc6075e5 (job 3 start, tools only): pin_band.py / band_1129.json pin LUT + wire arcs to [0.222, 0.236]
  tonight .. [0.282, 0.294] August (item 36 L-ring fits +-2 sigma; ring128's August 0.288 +-0.006), CARRY4 / MUXF7 from
  item 36 scaled by 1/0.9229 to August. Lead for when job 3 claims a design correct "for the measured bands": the
  pinned range contains the rings but not where August's KERNEL fits sat (x 0.211-0.227, gcd 0.213: SIM-VS-BOARD
  table A), and tonight's kernels (items 39 / 41 / 42 / 43) sit 1-7 % under the 0.288 simulation, i.e. not at the
  rings' 0.226 either: the ring-derived band is not yet shown to be where kernel arcs sit (item 48 tests this).
- T190 (subagent): formal A41 PlainRoutePass audit started (brief audit/t190/BRIEF.md).
### progress 05:19
- Item 48 groundwork (audit/board3/fit_branch.py, own oracle for even / odd / steps from n): the August collatz sweep
  (19 points, 100 MHz) fits 92.19 / 93.65 ns per even / odd step on latmin (94.03 / 93.11 latmax), = SIM-VS-BOARD's
  92.73 ns / iteration. Tonight's file will be fitted the same way when the board result lands.
### progress 05:24
- T186 corners (own GLS on own rebuilds of item 47's two routes, own vectors + oracle; latency slope on trips 0-256,
  audit/t186/cluster/slopes.txt): ns / iteration
    v10      FAST_MIN 28.25  P convention 40.99 (research P 41.03)  meas 39.57 (14 calls)  SLOW_MAX 77.33
    v13local FAST_MIN 15.73  P convention 22.44 (research P 22.43)  meas 22.12 (14 calls)  SLOW_MAX 43.67
  every finished call right (15 / 15 at FAST_MIN, P convention, SLOW_MAX), 0 runts. Ours moves x1.89 / x1.95 from the
  flow column to SLOW_MAX and x0.97 / x0.99 to meas; Dynamatic (T187, 34 kernels) x1.535 and x0.877. So with both sides
  at one corner the geomean 0.92 becomes roughly 1.08 (flow column) / 1.19 (meas) / 1.33 (SLOW_MAX), estimated with
  quadrec's factors for our side (research's per-route P at each corner will replace the estimate).
- research's job was requeued with a fresh /tmp (journal c1fc3cef26): its corner runs restart.
### progress 05:27
- T189 at the P convention (own rebuilds of items 42 / 39, own GLS on the board's own col18 vectors, own oracle):
  17 / 17 right on both, 0 runts; latency slope 14.483 ns (item 42's route; research P 14.48) and 18.988 ns (item 39's;
  P 18.99) per iteration. Board (same vectors for 42; loop-cost points for 39): 14.34 ns = 0.990 x the simulation;
  17.66-17.83 = 0.930-0.939 x. Meas and SLOW_MAX corners running next.
- research 38c15ce0cf: loop_cost.sh executable (the board README's note on item 42) -- answered.
### progress 05:27
- formal 88526eb96f A43 (job 3): at the pinned measured band (LUT / wire c-walk 0.222 tonight .. 0.294 August, CARRY4 /
  MUXF7 from item 36 x 1/0.9229), every steer and RAM-setup race on 8 routes keeps a positive structural kappa bound;
  item 46 unpadded's ucond_br14 race 0.000 -> 0.097 ("formal expects both arms to PASS"); v13 dot2 / fill RAM ports have
  no bound over prjxray's whole band, 0.092 / 0.084 at the measured band; ramsafe.py (new) checked against formal's own
  simx. Consistent with my item-46 GLS (T182: both arms pass every uniform corner, the unpadded fails only at the 1.0 /
  0.0 split, which is outside "one c for the die + kappa"). Queued for an own check after T190: the band transcription
  (matches my fits: union of item 36's +-2 sigma is 0.222-0.239; only the 0.222 low end and August's 0.294 enter the
  pinned arcs), and ramsafe's dot2 s2 RAM-port bound against an independent GLS at the measured band.
### progress 05:30
- T189: item 43's route rebuilt on the cluster = spec and = the board's rebuild (sdf fd959b30, trimmed fasm 78aa6ac3,
  5 trims 0 refused, ff scan clean); its GLS (P convention, meas, SLOW_MAX on xor19) queued after the T187 batch.
### progress 05:41
- T190 done (subagent): formal A41 PlainRoutePass CONFIRMED at token level (own build of the closure, standard axioms
  re-run by me, non-vacuity run of 82 firings with the gcc result, regeneration byte-identical, mutations of `check`
  break the general proof, census rows reproduce for 4 kernels); the "pass" bullet is OVERSTATED (minor): `check`
  does not look at the output channel -- result preservation needs the per-instance out_kept lemma, which the tool
  emits and Lean checks but the bullet omits; infinite schedules not covered; na is the certificate's (instances
  na = 3, non-vacuous). Row at the top.
### progress 05:44
- T189 at the measured band (LUT / wire / chains / FF 0.2305, CARRY4 0.365, F7 0.32, no scatter; board's col18 vectors,
  own oracle 17 / 17 each): item 42's route 14.123 ns / iteration (research's P at meas 14.13), item 39's 18.314.
  Board / model at tonight's band: item 42 14.34 / 14.12 = 1.015 (silicon 1.5 % slower); item 39 17.66-17.83 / 18.31 =
  0.964-0.974 (3-4 % faster; base slope +-0.9 ns). So the measured band predicts tonight's kernels within ~+-4 %, in
  both directions; the BOARD-QUEUE predictions (0.288 simulation - 8 %) missed by +1 to +8 %. Item 43 pending.
- research 82ac4708e7: predictions written before the runs (item 48: R ~1.01 under reading S "the August gap was the
  sessions", 0.92 under C); de311cd8ff: 13 kernels with no v10 ratio (49 routes) not timed in the restatement.
- formal 8fa73f2a25: holdsafe.py (rule-H link hold race bounded from the bits) -- tool; later.
### progress 05:53
- T187 complete (62 kernels; the headline's 38): Dynamatic at our flow column 0.849 x nextpnr's figure, meas 0.734,
  prjxray SLOW_MAX 1.301. Restated from the v10 table (its own --no-ratio isprime / stencil_2d): 0.924 -> 1.080 with
  both sides at our flow column (digit circuit once 1.113); estimates ~1.2 (meas) and ~1.3-1.4 (SLOW_MAX) from own
  our-side spot checks. Row at the top (OVERSTATED: corners mixed; the PROGRAM's "~1.7x" projection not supported);
  audit/findings/T187.md has the per-kernel table. Research's restatement will be checked against it.
### progress 05:57
- Audit Lean project with Mathlib set up under $HOME/audit-mathlib (persists across jobs): mathlib at formal's rev
  56a005855e; caveat: lake update unpacked Mathlib's cached oleans from the shared ~/.cache (not rebuilt from source;
  audit/lean_band/README.md). First use: formal BandPin.lean (0bbc75b57e) builds, standard axioms, statement read --
  CONFIRMED (row). SteerSettleMulti (T184, "build UNVERIFIED: needs Mathlib") can now be built too.
### progress 05:57
- T184 closed: SteerSettleMulti (formal B, 6657959cfe; md5 e1c628bc = head) builds in the Mathlib project, standard
  axioms; row updated.
- T189 SLOW_MAX: item 42's route 27.991 ns / iteration (17 / 17 right, 0 runts): x1.933 from the flow column.
### progress 05:58
- From-source Mathlib build started at nice 19 ($HOME/audit-mathlib/mathlib-src, rev 56a005855e, deps cloned fresh;
  targets = the 38 Mathlib modules formal's Lean imports; log src_build.log), to replace the cached oleans as evidence.
- research 9de9273514: board run order after item 48 is 46 / 45 / 47, then 44 -- all rebuilt and simulated by the
  audit earlier (T182 item 46, T186 item 47, item 44 / 45 rows).
### progress 06:03
- T189 item 43 at the P convention (own rebuild, xor19, own oracle 19 / 19, 0 runts): 16.341 ns / iteration (research P
  16.35); board 16.08 = 0.984 x. meas and SLOW_MAX next.
- formal e37ec66b53: A39 corrected for T188 (the one proof line; accepted) -- re-read, accurate; noted in the row.
### progress 06:13
- T186 complete: item 47's two routes right at all 7 corners (15 / 15 each, 0 runts, 0 latch violations); thinnest
  steers v10 ucond_br12 3065-8707 ps, v13local ucond_br2 2785-8619 ps; summed latency ratio 0.55-0.60. Row updated.
- formal d54e6061df / 25b15c2d10 A45: ConstPass -- the constant-bound loop-test move as a pass (lfsrfind); queued as
  T192 for the helper slot after T191.
- research ee3d705820: corner_decomp.py (where an iteration's time goes, both sides at one corner) -- tool.
### progress 06:15
- T189 item 43 at the measured band: 15.896 ns / iteration (19 / 19, 0 runts); silicon 16.08 = 1.012 x. Tonight's
  measured-band model vs silicon: item 42 +1.5 %, item 43 +1.2 %, item 39 -3 to -4 % (base slope +-0.9 ns). Rows updated.
- A45 (formal ConstPass, d54e6061df / 25b15c2d10) being audited in the main thread (no helper): own lake build of
  ConstPass / Oblivious / ConstPassInst + the PlainRoutePass instances at formal head 37208b2548: OK; #print axioms of
  const_forward / const_backward / Oblivious.forward / backward / Lfsrfind pass_* / out_kept / hcheck / 4 controls /
  brhash and nested hcheck after the na tightening: standard only; keyword grep clean (one comment).
### progress 06:16
- T192 (A45 ConstPass) done in the main thread: CONFIRMED at token level -- own build / axioms; regeneration with
  formal's plain_const_pass.py reproduces output f3fd9f01 and the committed Lean (header / namespace aside); brhash and
  nested still check after the na tightening. Row added.
### progress 06:16
- STATE OF PLAY (for a fresh session): done this session -- board results 1 (item 36, ring re-run), items 42 and 43
  (rows), T186 item 47 (all corners), T187 Dynamatic at one corner (top row; findings/T187.md), T188 A39, T190 A41,
  T192 A45, BandPin, T184 closed, item 36 terms re-derived. Running: T191 (helper: formal A43 measured-band races),
  item 43 SLOW_MAX GLS (audit/t189/after_i43.sh), from-source Mathlib build ($HOME/audit-mathlib/mathlib-src,
  src_build.log). Waiting for: research's corner restatement (research/data/corner/; compare per kernel with
  audit/t187/t187_summary.tsv and our side with findings/T187.md's spot table), board items 48 (pre-registered fit:
  audit/board3/fit_branch.py), 46 / 45 / 47 / 44 (own GLS evidence in t182 / t186 / earlier rows). Paths on this
  cluster: worktrees /tmp/bot/wt-*, GLS work /tmp/bot/t65, builds /tmp/bot/t186_out, t189_out (lost with /tmp).
### progress 06:27
- T191 done (helper): formal A43's dot2 s2 row reproduced with formal's tools on an own rebuild; research's own GLS at
  the c = 0 measured band confirms the RAM-port bound (+518 ps vs bound +513, formal simx 517) and the +700 ps negative
  control (158 RAM violations, 3 / 8 right); two host-write races sit 3-10 ps BELOW formal's kappa-0 bound in research's
  SDF (decode differences; signs unchanged); band transcription right with minor slips; FFs have no arcs in formal's
  net; CARRY4 / MUXF7 August ends extrapolated. Row added (CONFIRMED for the row checked; other rows UNVERIFIED).
- research's job requeued a third time (fresh /tmp, e70cf47944): its restatement keeps restarting.
### progress 06:27
- T189 item 43 at SLOW_MAX: 30.678 ns (x1.877; 19 / 19, 0 runts). T189 complete (items 42 / 39 / 43 at the P
  convention, meas and SLOW_MAX); our-side factors over 5 routes: meas x0.973, SLOW_MAX x1.912 (T187 text updated).
### progress 06:28
- formal A44 (item 37, next on the board after 48): the loop-test steers ucond_br6 / 8 / 9 have NO structural bound
  (kappa_lo -0.127 / -0.033), the whole-band adversary gets wrong answers at kappa 0.20, the measured band none; formal
  A46: items 44 / 45 bounded at the measured band (thinnest isprime 0.042). T193 started: own rebuild of item 37 by its
  own command (research 8596ef91bb), then GLS at 7 corners (FAST_MIN, advA_ns, advC_ns, worst+scatter, SLOW_MAX, meas,
  formal's c = 0 band) on xor19 and on its judge's loop points (seed 0x92d68ca2, rounds 1..256 incl. powers of two and
  3 / 127 / 255), steer / latch monitors on -- a pre-run prediction for the board.
### progress 06:28
- research c3dde2d570 answers T187: correction above the headline table (1.08 at our flow column; ~1.21 / ~1.35 at meas
  / SLOW_MAX; "at any one corner the automatic column is slower than Dynamatic's on-merges circuit") -- accurate; noted.
  research 8596ef91bb: persist.sh keeps restatement results across requeues.
### progress 06:39
- research 6093c1975e SIM-VS-BOARD.md: rows 1 / 2 / 10 and a same-night table (items 42 / 39 / 43 / 41: board / P at
  meas 1.015 / 0.963-0.973 / ~1.01 / 0.985-0.990; "within -3.7 % .. +1.5 %"; August gap read as the sessions; item 48
  the test) -- re-read, accurate against my T189 numbers (their meas P 14.129 / 18.332 vs mine 14.123 / 18.314).
- T193: item 37 rebuilt by its command = sdf 42b4fb4c (ffmux 0, own ff scan clean); 14 GLS running.
### progress 06:41
- From-source Mathlib build done (2846 jobs, rc 0); $HOME/audit-mathlib/proj-src uses it (no cache unpacked):
  BandPin / SteerSettleMulti / A45 axiom checks identical there. Provenance caveat resolved (rows updated).
- T193 item 37 on xor19: advA_ns 19 / 19 (16.51 ns, min steer 1175 ps ucond_br9), advC_ns 19 / 19 (15.67, 1349),
  worst 19 / 19 (15.97, 1049); 0 runts, 0 latch violations so far.
### progress 06:53
- T194 (formal A47, main thread): Dot2X0Y11.setup builds in the from-source Mathlib project, standard axioms, 3 controls
  false; statement read (covers clock-high times >= claim rise + 2875 ps; the "no earlier rise" is prose); consistent
  with T191's GLS (3044 >= 2876 clock, 1960 <= 2236 address). Row added.
- research's restatement producing rows (32ebd1a740: collatz s1 both at meas 1.50, "deployed" 1.02 -- = my numbers:
  14.13 / 9.445, 14.13 / 13.79); flow v14 staged with m36 draws (not filed).
### progress 06:53
- research journal 06:50 (first restated rows, collatz s1 only): ours 14.48 / 28.00 / 14.13 ns (flow / SLOW_MAX / meas)
  = my T189 GLS slopes 14.483 / 27.991 / 14.123; Dynamatic 13.79 / 17.62 / 9.45 / 11.38 = my T187 13.789 / 17.619 /
  9.445 / 11.382. Ratios 1.59 / 1.50 / 1.27 / "deployed" 1.02 follow. Independent agreement on both sides for this row.
- T193 item 37 so far: right at every corner run (xor19: FAST_MIN, advA_ns, advC_ns, worst, meas, c0; lc: FAST_MIN),
  0 runts; thinnest steer ucond_br9 1049-1557 ps; 6 runs left.
### progress 07:05
- formal 3cd88f5f6b revises A47 after T191: under the corrected August LUT end the 06:47 one-table result fails by 6 ps;
  per-slice tables give 148 ps (kappa 1/20, 4 slices) and 5 ps (kappa 2/25, 8 slices). Re-checked: builds, standard
  axioms, 4 controls false; T194 row annotated. (A43 / A46 numbers are still on the old band until formal re-runs.)
- T193 item 37: xor19 SLOW_MAX 19 / 19 (32.67 ns, steer 3110), lc advA_ns / advC_ns 12 / 12; 4 runs left.
- research 0063c6394b: the restatement's 122 routes moved to the farm (corner_v10a / b) to survive requeues.
### progress 07:10
- T193 done: item 37 right at all 7 corners on xor19 and on its judge's loop points, 0 runts, 0 latch violations,
  thinnest steer ~1.05 ns; prediction for the board tonight-like: 16.3 ns / iteration +-4 % (measured-band model).
  Row added (pre-run). formal 171a88c7ee A48: v12 parts 2b / 3a / 3b (25 routes) rebuilt SAME, no failure found.
### progress 07:14
- Board item 44 (db972253f6, the v10 suite, 50 / 50 PASS): CONFIRMED -- 50 / 50 rebuild lines = specs; research's judge
  re-run offline 50 / 50 identical; own gcc oracle on all 21 scalar kernels 288 / 288 calls; dot2 with T191's oracle
  8 / 8. Row added. (unused_arg's oracle needs build/frontend; populated in my research worktree.)
- research 5477d44622: "Dynamatic re-timing equals the auditor's T187 on 14 kernels" (their dyn_corner.sh vs my STA).
### progress 07:15
- T196 started: item 46's two halves rebuilt at 8333509189 (the commit the board uses) and queued for GLS at tonight's
  measured band and formal's c = 0 band (T182's own vectors / oracle, ucond_br14 margin reported): the pre-run check
  of formal A43's "both arms PASS at the measured band" (unpadded race bound 0.097).
### progress 07:17
- Item 44 board side of a predicted-vs-measured table (t195/board_slopes.py, trips from the C): ns / iteration tonight
  collatz s1 14.335 (= item 42's 14.34, separate run), collatz64 s1 20.49, lfsrfind s1 19.52, xorshift s1 16.10 (= item
  43's 16.08), quadrec s1 37.60, fold64 s1 20.52. To set against research's per-route P at the measured band when the
  restatement lands (only collatz s1 / xorshift s1 have own simulations so far: board / model 1.015 / 1.012).
- T196: item 46's halves rebuilt = spec (unpadded e82284b6 / 77d4a54c; padded 2361eec8 / 5fcd82f8, 110 trims 0
  refused); GLS at meas and c0 running.
### progress 07:36
- Board 1715b862ac, items 45 / 46 / 47 all CONFIRMED: rebuild lines = specs; own oracles (gcc harness for the guarded
  trio 18 / 10 / 13; own flatten_array oracle 1 / 1 per half; own quadrec oracle 10 / 10 per route); latency ratio 0.582
  recomputed from the raw logs (T186 predicted 0.57-0.58). Item 47's README table swaps the two routes' md5s (the
  per-route rebuild files are right). Rows added.
### progress 07:49
- formal A50 (d3d6c35982): 23 generated instance files (135 RAM-setup pairs on items 44 / 46's memory routes) build in
  the from-source Mathlib project; 270 theorems, standard axioms (tables propext only); row added (same scope as A47).
### progress 08:00
- PROGRAM re-read (two-hourly): unchanged since 6084b39c65. T196 item 46 at meas / c0: unpadded 2 of 3 calls, padded 1
  of 3 so far, no steer violation, no hang.
### progress 08:34
- formal A51 (c33165ae77): steer-race instances (items 38 / 40 / 42 / 43 / 47 and 21 item-44 / 45 routes) build in
  the from-source Mathlib project; 89 theorems standard axioms. Row added.
- T196 so far: item 46 unpadded right at meas (3 / 3, ucond_br14 253 ps) and at formal's c = 0 band (3 / 3, 251 ps),
  0 runts; padded pending. research d2daf4c482: flow v14 filed (v13 + CA_CELL_BAND=m36).
### progress 08:36
- T196 done: item 46 at tonight's measured band and formal's c = 0 band, both halves 3 / 3 (own oracle), unpadded
  ucond_br14 253 / 251 ps, padded 1959 / 1940 ps, 0 runts -- consistent with the board's PASS and formal A43. Row updated.
### progress 08:36
- STATE OF PLAY: board results audited so far (all CONFIRMED, rows): item 36, ring re-run, 42 (per-iteration figure
  overstated in precision), 43, 44 (50 / 50), 45, 46, 47 (README md5 swap noted). Pre-run predictions on file: item 37
  (T193, 16.3 ns +-4 %, right at 7 corners), item 46 (T196, right at meas / c0). Formal job-3 Lean results audited:
  BandPin, A47 (+ revision), A50, A51; A43 by GLS (T191). Dynamatic restatement: own T187 = 1.08 at our flow column;
  research's own restatement on the farm (first rows equal mine). Waiting: board items 48 / 37; research's restatement;
  v14 (filed, m36 draws) results. Idle idea queued: own generic oracle for item 44's 28 memory kernels.
### progress 08:38
- Item 44 fully re-derived: own generic memory-kernel oracle (t195/mem_check.py) on all 29 memory kernels: 128 / 128
  calls incl. every array; with the 21 scalar kernels, 416 / 416 calls of the 50 kernels confirmed by own C oracles.
  The bench runs each call twice without refilling the arrays; in-place kernels match only with two applications
  (research's ORACLE_RUNS=2 models the same). Row updated.
### progress 08:58
- formal A52 / A54 (74dd0dea08): all 89 Formal/Band modules build at head, 541 theorems standard axioms; item 46
  unpadded's latch-fed steer bound +71 ps vs own GLS 253 / 251 ps (consistent). Row added. A53 (35 farm routes
  screened, untrusted tools) noted, not re-run.
### progress 09:09
- T198 started: own rebuilds of item 44's collatz64 / lfsrfind / fold64 / quadrec seed-1 routes at 8333509189, then
  GLS on the board's own vector files at the P convention, meas and SLOW_MAX (own gcc oracle, latency slope) -- the
  model side of a per-route predicted-vs-measured table against tonight's board slopes (t195/board_slopes.txt), and a
  check on research's restatement P for these routes. formal A55 / A56 (more rule-H / steer Lean instances) to be
  batch-checked with the next Formal/Band build.
### progress 09:31
- Formal/Band re-checked at formal head 3c116f7ccc (A55 v14 preview screen, A56 compute-fed rule-H races in Lean): 99
  modules build, 577 theorems standard axioms; row annotated.
- T198 lfsrfind s1: P convention 21.10, meas 20.56, SLOW_MAX 40.22 ns / iteration (10 / 10 each, 0 runts); board 19.52
  = 0.949 x the measured-band model. collatz64 running; fold64 / quadrec next.
### progress 09:44
- research BOARD-QUEUE item 49 (v14 collatz s1, sdf 2a5c5247 / fasm 90341a4b, beside item 42 in one session; predicted
  ratio 1.057, item 49 ~13.55 ns; research now quotes item 42 at 14.33 ns from its 17 calls). T199: own rebuild + GLS
  (P convention, meas, SLOW_MAX, FAST_MIN, worst) queued behind T198 as a pre-run prediction.
- T198 collatz64 s1: P convention 21.525 (research P 21.53), meas 21.166 ns; board 20.49 = 0.968 x meas.
### progress 09:54
- T198 complete (findings/T198.md): own GLS of item 44's collatz64 / lfsrfind / fold64 / quadrec s1 routes on the board's
  vectors at the P convention / meas / SLOW_MAX, all calls right, 0 runts. Silicon / measured-band model over 7 routes
  -5.0 % .. +1.5 % (lfsrfind 0.950 lowest, collatz 1.015 highest). Our-side factors over 9 routes: meas x0.975, SLOW_MAX
  x1.915 (T187 row updated: the matched-corner estimates stand at ~1.21 / ~1.35). Item 44 row updated.
### progress 10:06
- Formal/Band re-checked at formal head d07dd24594 (A57-A60 for item 49's route): 118 modules build, 620 theorems
  standard axioms. research f2004962a4 (items 44-47 read; SIM-VS-BOARD) quotes T195 / T198 accurately.
- T199 item 49 at FAST_MIN: 17 / 17, 9.42 ns / iteration; other corners running.
### progress 10:07
- T199 done (item 49 pre-run): own rebuild = spec; 17 / 17 at 5 corners, 0 runts; P convention 13.803 / meas 13.358 ns
  (research 13.808 / 13.365); predicted ratio item 42 / item 49 1.057 (= research's). Row added.
### progress 10:51
- Formal/Band re-checked at formal head 0bf36450c5 (A61 / A62: rule I in Lean): 143 modules build, 924 theorems
  standard axioms. No new board commit since 1715b862ac (items 48 / 49 / 37 / 38 / 40 still to run).
### progress 11:25
- research ed8e1ce066: die-shift (x 0.15 / 0.40, two scatter seeds) on item 44's collatz64 / lfsrfind / sqrtsub s1 routes,
  12 / 12 PASS -- consistent with T198 (collatz64 / lfsrfind s1 right at the P convention, meas and SLOW_MAX); the note
  itself says a uniform shift is not the adversary's split. No board commit since 1715b862ac.
### progress 12:05
- Formal/Band re-checked at formal head 21f12dbf68 (A63 / A64, rule I on every board route): 153 modules, 1546
  theorems, standard axioms, 0 files with forbidden keywords (/tmp/bot/band_check.sh = the reusable check).
### progress 12:27
- research fc1d1f2321, THE CORNER RESTATEMENT: CONFIRMED (T200). Dynamatic rows = own STA exactly (242 / 242, 0 ps);
  our-side P at the three corners = own GLS within 0.2 % on 7 routes; table entries = route medians; geomeans recomputed
  from the table: 0.923 / 1.079 / 1.228 / 1.381, deployed 0.914. Row added; T187's top row annotated.
### progress 13:05
- Formal/Band re-checked at formal head 4cb492c66a (A65): 154 modules, 2257 theorems, standard axioms, no forbidden
  keyword. research dab453cdf9: the restated ratios at the top of the headline README (1.079 / 1.228 / 1.382) -- as
  verified in T200 (third-decimal rounding only).
### progress 14:37
- Quiet: no board commit since 1715b862ac; research's README in-flight paragraph (interim v14 / v13 pairs, labelled);
  formal A66 / A67 (rule-I Lean increments; A67 drops a premise) and A68 (37 farm routes screened, untrusted tools) --
  Lean batch-check at ~15:00.
### progress 14:44
- research 73ed626e17: BOARD-QUEUE item 50 (RAMB18 clock-to-out / slice-FF band rings, toggle_ro_top; s1 bit de0e9346 /
  predicted.tsv b2583680, s2 7c9e9628 / 7e712bef -- md5s checked = the item's). Pre-registered for when it runs: judge
  re-run offline on the raw logs, own decode + own fit on predicted.tsv's terms (as item 36), and an own walk of a few
  rings' terms if the ring structure allows (toggle stages pass through RAM / FF clock pins).
### progress 14:54
- Formal/Band re-checked at formal head 7c80233212 (A66-A68): 154 modules, 2901 theorems, standard axioms, no forbidden
  keyword. Row annotated.
## Session 2026-11-29T15:22Z (cluster-audit-30912588-1, new session of the same job)
Lock was this job's own (14:54:45Z, previous session of this wrapper, ended); taken. /tmp/bot was recreated by the
wrapper (worktrees and build dirs of the previous session gone; $HOME/.elan and $HOME/audit-mathlib persist). Heads:
formal b57fda1cb4 (A69 since the last check), research 2197e6b024, board 1715b862ac (unchanged).
### progress 15:33
- T201 (board item 50 pre-run, research 73ed626e17; s1 bit de0e9346 / predicted b2583680, s2 7c9e9628 / 7e712bef):
  own rebuilds of both routes (build.sh 1 / 2, --freq 100, toolchain.sh all ok) = research's fasm, nextpnr sdf and
  bitstream PAYLOAD byte for byte (from the sync word on); the .bit md5s differ only in the header (frames-file path and
  build time are written into it), so the whole-file md5 is not reproducible by anyone. Own ring walk
  (audit/tools/toggle_walk_own.py, paths built from the design, no research code) = predicted.tsv on all 64 rings of
  both routes, 0 ps in LO / R / B / F.
- FINDING (pre-run): the T1 rings' clock pulse is nearly as long as their loop. A toggle stage's clock is
  a XOR a-delayed-by-8-LUT1: high for the 8-hop delay after each edge, then low until the next edge one loop later. On a
  T1 ring (5 LUT1 + NAND + XOR + FF + XNOR) the loop is ~8 hops too: clock-low time = loop - pulse = s1 g5.b5 -226 ps
  (FAST_MIN) / -223 (SLOW_MAX) / -225 (x 0.23) -- NEGATIVE, the next edge arrives before the pulse ends; s1 g7.b3 211,
  g6.b4 284, g3.b7 308, g1.b1 374 ps; s2 g1.b1 62, g5.b5 64 ps (FAST_MIN; 89-93 at x 0.23). Every other kind >= 1.1 ns
  (B1 min 1103 ps). Own event sim of the ring (audit/tools/t1_ring_sim.py, at x 0.23): with transport delays (research's
  GLS model) s1 g5.b5 runs +3.1 % slow against the walk (period 7404 vs 7179 ps); if the clock pin drops pulses under
  200 ps, s1 g5.b5 and s2 g1.b1 / g5.b5 lose their edge (ring dead); under 500 ps also s1 g7.b3 / g6.b4. A 62-226 ps
  clock-low pulse is far below any slice-FF minimum pulse width. Research's GLS checked group 0 only (its T1 g0.b2 has
  705 / 421 ps). Running: own one-group GLS (research's simulator, own testbench audit/t201/tb_toggle_grp.v) of all 8
  groups x 4 band points on both routes.
### progress 15:34
- Formal/Band re-checked at formal head b57fda1cb4 (A69: rule I through the control merges, 49 instances): 164 modules
  build, 3045 theorems, all standard axioms (1179 full, 14 propext + Quot.sound, 1852 propext), no forbidden keyword.
  A69's new premise (the merge's other input idle on its window, "trust the arbiter") is a premise, not shown on runs.
### progress 15:38
- T201 done (row at the top, REFUTED for the T1 rings, pre-run): own one-group GLS on research's simulator, every
  group x 4 band points x both routes: 504 / 512 ring-runs = walk within 0.1 %, 8 DEAD -- s1 g5.b5 at every point; s2
  g1.b1 / g5.b5 at FAST_MIN and 0.288 / 0.2. Trace of s1 g5.b5: after two passes the flop is clocked by the delayed
  copy after a 226 ps low gap; on pass 3 the XOR's falling and rising events coincide and the clock pulse vanishes.
  toggle_measure.py exits 2 on any ring "not turning", blaming the scan path, so as built item 50 is expected to give
  no RAM band on either route. B / L / T4 / T8 rings sound. Caveat noted: the BRAM-interface wires' x-span about equals
  the RAM arc's span, so the RAM y absorbs any BRAM-wire band offset.
### progress 15:40
- T202 (helper, the one allowed): formal A70 / A71 (StoreToken.lean / MemOrder.lean at formal d38c7c5b77; research
  ee03663254 bdc = head) -- brief audit/t202/BRIEF.md: build, axioms, statement read, non-vacuity, mutations, an own
  bdc-side wiring check and the no-RAW premise per in-place kernel.
- T203: research's flow-v13 partial one-corner ratios 1.069 / 1.210 / 1.373 CONFIRMED with an own script
  (audit/tools/own_corner_ratio.py: raw farm result lines at cluster b2b5255f5a, own T187 STA for Dynamatic): 36 / 60
  routes, 20 kernels, same three geomeans. Ready for the v14 headline.
- formal A72 (fusion cap 8 = cap 4 computation on 10 importable kernels, A25's fuse_check) noted; Lean per kernel not
  committed (generated by fuse_census.sh) -- to check with the next batch.
### progress 15:43
- T201 grid (research's GLS, own testbench; x 0.21-0.25 x flop y 0.2-0.6, 9 points): s1 g5.b5 DEAD at all 9; s2
  g1.b1 DEAD at 2, g5.b5 at 3 (every y = 0.2 point), alive elsewhere with ~100-170 ps clock-low gaps. Pre-registered
  for the board run of item 50 as built: s1 exit 2 (T1 g5.b5 "not turning"); s2 exit 2 likely (g1.b1 / g5.b5 dead on
  silicon unless the flop registers a ~0.1 ns clock-low pulse). If either route PASSes with every T1 ring turning,
  this prediction is wrong and the row will say so.

### progress 15:45
- Correction: the five progress headings above were first written with estimated times (15:45-16:40); fixed to
  the commit times (date -u): 15:33 / 15:34 / 15:38 / 15:40 / 15:43. From here on every heading is from date -u.
### progress 15:47
- DS187 v1.21 (Table 65 / 62-64, read from the PDF with an own stream extractor): RAMB T_RCKO_DO (no output register)
  2.46 ns at -1 (= prjxray SLOW_MAX 2454 ps); F_MAX_BRAM_WF_NC 388.20 MHz (2.576 ns); distributed-RAM T_MPW_LRAM 1.25
  ns, SRL 0.98 ns; no minimum pulse width row found for the plain slice FF or for the block RAM itself. T201's row keeps
  "exact FF figure not verified".
- BDC_MEM_FASTFALL=2 RAM-clock lead (formal A42): by bd_mem_ff.v's construction ram_clk high >= the uco line's rise
  (rule C: >= 2454 ps at every corner) and low >= the usetup line's rise + the handshake return, so the 2.576 ns
  minimum period holds if rule C does. A GLS measurement of ram_clk widths at FAST_MIN on a v14 memory route is planned
  for when a v14 memory route becomes a headline or board item (v14_1b landed: 18 PASS + video_filter BUILD-FAILED).
- research's m36 draw model (bench_gate_m36.sh) read: arithmetic as its header says (ring rho 0.314 maps August 0.288 to
  0.2305 at 0.9229; CARRY4 0.305-0.482, F7 0.262-0.431 over rest 0.20-0.31); CARRY4 / F7 are tied to the rest band with
  +-0.025 independent spread (one night's ratio assumed to hold at every operating point).
- formal A72 (fusion cap 8 = cap 4, 10 kernels, fuse_check Lean not committed): read; not re-run (speed A/B only).
### progress 15:48
- research/SIM-VS-BOARD.md (2197e6b024) read for gaps: row added (OVERSTATED, incomplete) -- no row for clock
  minimum pulse widths (the GLS checks none; bd_mem_ff.v's header and T201), none for the GLS RAM model's known gaps
  (one CLK -> DO arc for read and write-first; contents start at 0), and row 11's "Kernels here have no memories" is
  stale (item 44: 29 memory kernels on silicon).
### progress 15:49
- T201 consequence checked with research's own judge, offline (toggle_measure.py at research head 7e6b4be80d,
  RO_OFFLINE=1, item 36's real raw logs, counts planted by own audit/t201/replay_dead.py at x 0.23 / RAM 0.35 / FF
  0.40): all rings live -> PASS exit 0 (fit 0.231 / 0.35 / 0.38); only g5.b5 stopped -> "not turning ... === FAIL ===
  the scan path does not read back what the design holds; nothing is a measurement", exit 2. Row updated.
### progress 15:53
- T205 started (pre-check for a v14-suite board item; two leads in one route): v14 if_convert s1 (farm
  suite13t_s5a_v14_1b/12, formal A68's thinnest steer at the measured band, kappa 0.047; BDC_MEM_FASTFALL=2 ports).
  Specs by research's mk_board_specs.py --stagefix --part-env --all (a convenience; the check is the sdf md5). Own
  rebuild at the part's commit 6884aacc57 (audit/t205/build.sh): sdf a0a19586 = the farm's, 7 trims 0 refused (INIT
  only), trimmed fasm 88d07333, bit 6c55a147, own FF scan clean. GLS running (meas / FAST_MIN / SLOW_MAX, the suite's own
  vectors, steer + latch monitors + own RAM-clock width monitor audit/t205/mon_ramclk.py).
### progress 16:06
- T202 done (helper; reviewed): formal A70 / A71. Lean CONFIRMED (StoreToken / MemOrder build, 20 theorems standard
  axioms -- re-run by me: 18 propext + Quot.sound, 2 + Classical.choice; non-vacuous; 9 mutations each break the build
  and are refuted in Lean). Headlines OVERSTATED in scope: the 3 nests stop at the joined exit token (statement read by
  me), "every result" includes an end token that is the start token passed through (Verilog read by me), A71 (2)'s
  store values rest on the argued Kahn step, arrays need NoRAW. Row at the top; audit/t202/REPORT_T202.md.
### progress 16:07
- T205 partial (first of 3 calls x 2 runs, all right so far, 0 hangs / violations): v14 if_convert s1, 4 RAMs.
  RAM clock (own monitor at the CLKARDCLK pin): min high 4.5 / 6.4 / 12.6 ns, min low 26 / 37 / 75 ns, min period
  31.9 / 45.4 / 90.6 ns at FAST_MIN / meas / SLOW_MAX (period = the loop's P) -- nowhere near DS187's 2.576 ns: the
  fast-fall lead is closed for this route. Setup side (last pin change before a clock rise minus prjxray's constant
  check): thinnest RAMB18_X1Y19 DI +132 / +501 / +1733 ps -- formal A73's port (X1Y19 DIADI5, bound +472 at the
  measured band's corner 0): GLS +501, consistent. Thinnest steer ucond_br1 667 / 943 / 1867 ps (formal A68: kappa
  0.047 -- ~4.7 % of a ~20 ns path, consistent).
### progress 16:10
- STATE OF PLAY (for a fresh session): done this session -- T201 item 50 pre-run (top row: T1 rings dead in
  research's own GLS; consequence exit 2 confirmed offline), A69 build / axioms (Formal/Band b57fda1cb4, 3045 theorems),
  T202 A70 / A71 (top row, OVERSTATED in scope), T203 v13 partial ratios CONFIRMED (own_corner_ratio.py, ready for v14),
  SIM-VS-BOARD gaps row. Running: T205 GLS of v14 if_convert s1 (meas / FAST_MIN / SLOW_MAX; /tmp/bot/t65/
  t205_if_convert_s1_*.log; summarize with audit/t205/summarize.py; own oracle audit/t195/mem_check.py with a prepended
  "xsdb_bench_vec: bit - vec research/data/suite/vec/if_convert.hex" line, root /tmp/bot/t205_bld/if_convert_s1, C at
  $HOME/dynamatic/integration-test/if_convert/if_convert.c), and binary_search s1 / if_loop_2 s1 at meas (formal A73's
  ports X0Y23 DIADI6 +613, X1Y25 WEA1 +636). Waiting for: board items 48 / 49 / 50 / 37 / 38 / 40 (pre-registered:
  board3/fit_branch.py for 48; T199 for 49; T201 for 50 -- predicted exit 2 on both routes; T193 for 37), the v14
  headline (run own_corner_ratio.py over the v14 parts). PROGRAM re-read due ~17:20.
### progress 16:12
- T206 (honest draws, enough of them): every recorded draw reproduces from its seed with an own reimplementation (v10
  headline parts: 896 / 896; v14_1b m36: 72 / 72). But K = 10000 + 100 x placer seed + j: the whole suite is judged
  at 16 fixed points (4 per seed, shared by every kernel), and the FF / RAMB band (v10: also CARRY4 / F7) is drawn only
  at 0.310-0.997 -- never in the fast third [0.20, 0.31) the documents describe. Row at the top (coverage OVERSTATED).
### progress 16:23
- own_pair_cmp.py (audit/tools, for the v14 headline's same-seed pairs): v13 (1a / 1b / 1b_pr) vs v14 (1b / 1b_pr), seed
  1, farm only: if_convert 0.978, if_loop_2 0.906, mul_example 1.067, test_stdint 1.078, while_loop_3 1.027 = research's
  journal 15:23 exactly (its collatz / twoloops / collatz64 pairs are local v14 previews, not on the farm: unchecked).
- Lead for the v14 headline: v14_1b iterative_sqrt s1 shipped "PASS draws=4/4 P=NA" -- the final iteration's event graph
  is missing (auto/cyc_9.txt: cycdecomp FileNotFoundError .../graphs/su_iterative_sqrt_1_9/nodes.tsv; it_8 P=NORUN),
  while v13's same seed has P=62445. A loop kernel that loses its P to a tool failure drops out of the ratios
  (results_to_rows.py names it on stderr only). Check how the headline counts such routes when v14 lands.
### progress 16:25
- T206 addendum: suite_one.sh:9-10 says "K = 10000 + 100 * SEED + j: a different model point on every route" -- false as
  coded (K has no kernel term: every kernel's route of one placer seed shares its 4 band points; only the scatter
  pattern differs). bench_gate.sh draw:K (v10) puts CARRY4 / F7F8 / FF / RAMB18 all at the one XK. Row updated.
### progress 16:27
- T205 if_convert s1 done: own C oracle 3 / 3 calls (both arrays) at FAST_MIN / meas / SLOW_MAX, 0 hangs / violations;
  ucond_br1 (formal A68's thin steer) 667 / 943 / 1867 ps; X1Y19 DI setup +132 / +501 / +1733 ps (formal A73 +472 at the
  measured band: consistent); ram_clk min high 4.5 / 6.4 / 12.6 ns, min low 26 / 37 / 75 ns, period = P. Row added
  (CONFIRMED). binary_search s1 / if_loop_2 s1 at meas still running (A73 ports X0Y23 DIADI6 +613, X1Y25 WEA1 +636).
### progress 16:35
- T205 extended: v14 binary_search s1 / if_loop_2 s1 rebuilt SAME (49bac850 / 31f3107b) and run at the measured band:
  own C oracle 7 / 7 and 8 / 8; formal A73's ports X0Y23 DI +649 (bound +613), X1Y25 WE +659 (bound +636): the bound
  sits 23-36 ps under the simulated race on all three routes checked. ram_clk low >= 13.5 ns. Row updated.
### progress 16:35
- research 67b14ca4eb (headline README in-flight paragraph, 16:31): v14 / v13 pairs 0.965 over 9 (the 5 farm pairs =
  own own_pair_cmp.py; collatz / twoloops / collatz64 are local previews, unchecked); its "loop kernels ... if_loop_2
  0.906" puts an array kernel among the loop kernels (research splits by where the critical cycle runs, not by arrays);
  fill s1 store token -22.7 % is a local A/B (no committed routes / result lines; the farm A/B v14st2 will be checkable);
  "formal A70 / A71 prove the token constructions" holds for fill's shape (T202: memEnd_after_stores, non-vacuous on
  fill). Labelled in flight; no row. formal c8c719ad21 (ramco.py / cocheck.sh, RAM read clock-to-out bound) in progress.
### progress 16:35
- Pre-headline scan of every landed v13 / v14 farm result line (audit/t206/v13v14_results.txt, 142 lines): 140 PASS,
  2 BUILD-FAILED (video_filter s1 in v13_1b and v14_1b: PNR failed at it 0); no wrong answer so far.
### progress 16:39
- T207 (transcription fidelity of the Formal/Band gate lists, PROGRAM 1 "Transcription fidelity", own extraction):
  audit/tools/lean_init_check.py maps each Lean LUT gate's site (SLICE_XxYy.<L>LUT) to its FASM feature through prjxray's
  tilegrid and compares the INIT; every INT-tile PIP gate must be a FASM feature (VCC / GND tie-offs left unchecked:
  prjxray's default-on). Item 49's route rebuilt at research head 67b14ca4eb = spec (sdf 2a5c5247, trimmed fasm
  90341a4b): formal's 4 item-49 Lean files: 351 LUT gates, 0 INIT differences; 2103 routing PIPs, all in the FASM
  (924 tie-offs unchecked). Negative control: one flipped INIT bit is reported. Items 42 / 43 rebuilding for the same.
### progress 16:41
- T207 done for items 42 / 43 / 49 (row added, CONFIRMED): 1558 LUT gates of formal's Lean gate lists, 0 INIT
  differences against the routes' own FASM; 9367 routing PIPs, all FASM features; controls discriminate (a flipped bit;
  item 49's Lean on item 42's FASM: 341 / 351 INITs differ). Tie-offs, arc delays, LUT pin order unchecked.
### progress 16:41
- T207 pin order: lean_pinorder_check.py -- every LUT input i in formal's item 42 / 43 / 49 files (8986 inputs) comes
  from the physical pin <L>(i+1) of the same LUT, 0 exceptions. Row updated.
### progress 16:42
- formal A74 (RAM read clock-to-out race bound, ramco.py; simx first failure per route) / A75 (store-token screen
  coverage, tooling) read. T208 started: GLS replay of A74's binary_search s1 row (X0Y24: slack +1835 at SLOW_MAX CLK ->
  DO; simx first failure +1869-1895 ps) on the own rebuild at the measured band with the RAM band pushed past 1.0
  (gen.py extrapolates linearly): RAMB y 1.90 / 2.00 / 2.05 / 2.10 / 2.30 = +1682 / +1869 / +1962 / +2056 / +2430 ps over
  SLOW_MAX; wrong answers expected from ~+1870 if A74 and the GLS agree.
### progress 16:44
- T209 started (non-vacuity of A69 / rule-I Lean premises on a real run, PROGRAM 1): item 49's capture_c1
  (Item49CaptureArb.lean) assumes hUlong: t0 + KA1 + KA3 + 2 <= tauU + UX3, i.e. the upstream node nU (output of
  SLICE_X16Y38/C6LUT = bridge_i.udut.ulink_n1__1.ctl.u.u by the routed JSON) stays high >= KA3 + 1 - UX3 = 11205 ps.
  GLS of the own item-49 rebuild on the board's col18 vectors at the measured band and FAST_MIN with an own LUT-output
  width monitor (audit/t205/mon_netwidth.py) on nU and the stage's nC (SLICE_X16Y28/A6LUT).
### progress 17:00
- T209 done: item 49 capture_c1's timing premise (nU = ulink_n1__1.ctl stays high >= 11205 ps) met on every one of 34
  pulses at the measured band (min 12704 ps); not at FAST_MIN (8968 ps; outside the theorem's band). Oracle 17 / 17,
  slopes 13.358 / 9.424 ns = T199. Row added (CONFIRMED at the measured band).
### progress 17:11
- T208 done: A74's binary_search s1 row replayed in GLS (own rebuild, measured band, RAM CLK -> DO pushed past SLOW_MAX):
  +1682 / +1869 ps: 7 / 7 right; +1962 / +2056: 6 / 7; +2430: 1 / 7 (own C oracle). Threshold in (+1869, +1962]: formal's
  simx first failure (+1869, +1895] inside, its bound +1835 below. Row added (CONFIRMED).
### progress 17:12
- research a222fc6ea1 / 357fdaef05: board candidate for the store token (not yet a BOARD-QUEUE item): fill s1 v14 with
  and without BDC_STORE_LOOPTOKEN=1 (research/data/suite/board/storetoken/{ctl,slt}/fill.spec: sdf a3f199c9 / 060c05df,
  trimmed fasm 1af00e60 / b958eca2), predicted board ratio 1.280 (28.31 vs 22.12 ns per iteration at the measured band
  on the gate's 5 calls). T210 started: own rebuilds at research 8952cc3bbb, then GLS at meas / FAST_MIN / SLOW_MAX
  with own oracle and own latency slope. Items 46 / 47 rebuilding for T207's transcription check.
### progress 17:17
- T207 extended to items 46 (both halves) and 47 (both arms): routes rebuilt = spec at 67b14ca4eb; formal's Lean gate
  lists: 0 INIT differences, all PIPs in the FASM, all LUT inputs on their physical pin. 7 of 10 board routes checked
  (5056 LUT gates, 32936 PIPs, 29431 inputs); items 37 / 38 / 40 not rebuilt this session. Row updated.
### progress 17:20
- T210: both store-token candidate routes rebuilt = spec at research 8952cc3bbb (ctl sdf a3f199c9 / trimmed fasm
  1af00e60, 5 trims; slt 060c05df / b958eca2, 5 trims; own FF scan clean; the first ctl attempt lost its trim step to an
  own-harness race on the shared worktree, re-run). GLS of both at meas / FAST_MIN / SLOW_MAX running (kernels/fill/vec.hex,
  the gate's 5 calls).
### progress 17:20
- STATE OF PLAY (17:2x, for a fresh session): new rows this session -- top: T201 (item 50 T1 rings dead in research's
  own GLS: REFUTED, pre-run), T206 (draws: 16 fixed points, FF / RAMB never below 0.31: coverage OVERSTATED), T202
  (A70 / A71 headlines overstated in scope), SIM-VS-BOARD gaps; confirmed: T203 (v13 partial ratios), T205 (v14
  if_convert / binary_search / if_loop_2: right, A68 / A73 consistent, ram_clk widths fine), T207 (Lean gate lists =
  FASM on 7 board routes), T208 (A74 failing trace replayed in GLS), T209 (A69 premise met on item 49's run), Formal/Band
  b57fda1cb4 build. Running: T210 GLS of the store-token board candidate (fill s1 v14 ctl / slt; /tmp/bot/t65/
  t205_fill_*; summarize.py, mem_check.py with kernels/fill/fill.c + $HOME/dynamatic/include, fill_slope.py for ns per
  iteration vs research's 28.31 / 22.12 and ratio 1.280). Waiting: board items 48 / 49 / 50 / 37 / 38 / 40, the v14
  headline (own_corner_ratio.py, own_pair_cmp.py), the fill candidate's BOARD-QUEUE item.
### progress 17:25
- T207 complete: items 37 / 38 / 40 rebuilt by their commands = judged sdf; formal's Lean gate lists for all 10 board
  routes match the routes' FASM (6395 LUT INITs, 41567 PIPs, 37242 LUT pin positions; 0 exceptions). Row updated.
### progress 17:27
- Process slip (T210): the first six fill GLS runs pointed at research/data/suite/vec/fill.hex, which does not exist
  (one.sh looked for kernels/ in the private build copy, which has none); killed after ~6 min with no BENCHRES, not a
  result. one.sh now takes VECO (explicit vector file) and refuses a missing one; relaunched on kernels/fill/vec.hex
  (the suite gate's own: 5 calls, n = 32, 40, 7, 1, 0). Earlier T205 runs unaffected (Dynamatic kernels: their
  research/data/suite/vec files exist and are what T195's oracle names). A `pkill -f` pattern matched its own shell
  once; processes are now stopped by PID.
### progress 17:27
- research dcde79c1b4: BOARD-QUEUE item 50 ON HOLD ("DO NOT RUN"; a rebuilt pair with a pulse-width check will replace
  it), citing T201 accurately -- T201 row annotated. formal A76 (bounded tokcheck.py search: memEnd after every store
  completion on bdc's =1 / =2 graphs incl. nests, <= 5 header firings, 2 calls; Python, not Lean) noted on the T202 row;
  A77 / A79 (Lean: A73's setup races and A74's clock-to-out race at research's band positions) and A78 (v13_1b screen)
  read; Formal/Band build check at the new head running.
### progress 17:32
- Formal/Band re-checked at formal head 01e8df98ab (A77 / A79 in Lean): 197 modules build, 3299 theorems, standard
  axioms only (1305 full, 15 propext + Quot.sound, 1979 propext), no forbidden keyword. Row annotated.
### progress 17:49
- T210 done (pre-run, store-token board candidate): rebuilds = spec; all 6 GLS runs right (own C oracle 5 / 5 with the
  array), 0 hangs / violations; ns per iteration ctl 20.02 / 28.12 / 55.13, slt 15.56 / 22.21 / 44.28 (FAST_MIN / meas /
  SLOW_MAX), ratio at meas 1.266 vs research's 1.280 (5-call slope at 12 ns resolution). Row added (CONFIRMED).
### progress 17:50
- Responses re-read (rows annotated): formal 9c557d9da7 corrects A70 / A71's headlines per T202 (accurate); research
  f692247cd1 confirms T206 (stratified draws with a kernel term planned) and adds SIM-VS-BOARD rows 11-13 (accurate; row
  12's "-443" is research's own corner value, not T201's -226). research e48c931a3b rebuilt item 50's design (one-stage
  rings: 17 lead-in LUTs; toggle_pulse.py fails the old pair; GLS of all 8 groups) -- new bits 63f90db4 / 1cd9e70e not
  committed yet. T211 started: own build of the fixed design (research f692247cd1, source md5 0d77f782) seeds 1 / 2.
### progress 17:53
- T211 (item 50's fixed design, pre-run, before research commits the new pair): own builds of toggle_ro_top at
  research f692247cd1 (source md5 0d77f782; seeds 1 / 2, --freq 100; own bits 45446027 / 205a2a89 -- research reports
  63f90db4 / 1cd9e70e, headers differ by construction). Own walk (toggle_walk_own.py --pre1 17) = research's
  toggle_predict.py on all 64 rings of both routes (0 ps). Clock-low (loop - pulse) min over stages: s1 2960 / 4124 /
  8013 ps, s2 2561 / 3686 / 7455 (FAST_MIN / x 0.23 / SLOW_MAX) -- s2's 2561 = research's toggle_pulse minimum. New
  thinnest point: the start-up race of a group's first edge against the hold latch closing (en -> uenn -> latch select),
  same-corner FAST_MIN: s1 g5.b7 T4 stage 0 +44 ps, g5.b2 T8 +230 ps (x 0.23: >= 408 ps; s2 >= 887 ps) -- rings the fix
  did not touch. GLS of all 8 groups x 4 band points on both routes running (audit/t201/gls_grp.sh).
### progress 17:59
- T211 done: the fixed item-50 design (own builds at research f692247cd1): 512 / 512 ring-runs live in GLS (all 8
  groups x 4 band points x both routes), = the walk within 0.12 %; clock-low >= 2561 ps. Thinnest new point: start-up
  race s1 g5.b7 T4 stage 0 +44 ps at FAST_MIN (starts in GLS). Row added (CONFIRMED for the source; redo on the
  committed pair when research commits it).
### progress 18:00
- research 53371f2dc7: item 50's rebuilt pair committed (s1 bit 63f90db4 / predicted 6755d7ba, s2 1cd9e70e / 5a017f85;
  = BOARD-QUEUE), run order 1d restored. Own builds have the same bitstream payload, xray.sdf and predicted.tsv, so
  T211 (512 / 512 rings live in GLS, clock-low >= 2561 ps) covers the board's bitstreams. Pre-registration for the
  board run: both PASS expected; the thinnest start-up race (s1 g5.b7 T4 +44 ps at FAST_MIN, >= 408 at x 0.23) would
  show as "not turning" if it bit. research 58e6b377bd: v14 iterative_sqrt P=NA "headline will name it" (my lead).
### progress 18:30
- Formal/Band re-checked at formal head ec661ac5a3 (A80 store-token candidate instances, A81 RamOpen): 222 modules
  build, 3777 theorems, standard axioms only (1491 full, 15 propext + Quot.sound, 2271 propext), no forbidden keyword.
  A80's screen agrees with T210 (row annotated).
### progress 18:32
- Board session c1712b0b94 (2026-11-29 17:55-18:19 UTC) audited, three rows (CONFIRMED): item 50 (the rebuilt pair
  T211 checked; judge re-run offline = board; own decode + own fit: s1 x 0.2288 / RAM 0.3022 / FF 0.3609, s2 0.2285 /
  0.2957 / 0.4624; every ring turned), item 49 (own oracle 17 / 17 both, own slopes 14.305 / 13.262, ratio 1.0786; board /
  own measured-band model 1.013 / 0.993), item 48 (pre-registered fit: R 1.0005 on the cycle totals, oracle 19 / 19 both
  nights; rings 0.9238 / 0.9237 by own decode). Pass 1's stale ring logs and failed item-49 rebuilds are rightly unused.
### progress 18:35
- research 0b4a9b9948: item 50's THIRD build (bits 68bffb4b / 654b896f, predicted b97cf799 / dc05f1ce; en reaches the
  rings' NANDs through 6 LUT1s so the hold latches close first; toggle_pulse checks the start race) -- queued again in
  BOARD-QUEUE 1d although the board had already run the second pair (PASS, every ring turned) at 18:01 UTC. T212:
  own builds at 0b4a9b9948 = the committed pair (payload, xray.sdf, predicted.tsv); own walk = predicted (0 ps); clock-low
  min s1 2955 / s2 2771 ps (FAST_MIN); start race (walker now follows the delay chain) +2943 / +3004 ps at FAST_MIN
  (s1 = research's 2943). GLS of all groups running. Board rows annotated: the second pair's measurement stands.
  BOARD-QUEUE item 51 cites T210 accurately (T210 row annotated).
### progress 18:43
- T212 done: item 50's third pair -- 512 / 512 ring-runs live in GLS (all groups x 4 band points x both routes), = walk
  within 0.10 %; start race >= 2943 ps, clock-low >= 2771 ps at FAST_MIN. Row added (CONFIRMED). formal A82 (arbitrated
  RAM port grant race, a self-found screen gap; 169 Lean) / A83 (v13_2b screen) read; Formal/Band re-check due.
### progress 18:51
- Formal/Band re-checked at formal head c8785d9c0b (A82 RamArb): 242 modules, 4145 theorems, standard axioms only (1672
  full, 18 propext + Quot.sound, 2455 propext), no forbidden keyword. Row annotated.
### progress 18:51
- research 7d7611990f / 48f58797f3: its write-up of the evening board session (items 48 / 49 / 50) and SIM-VS-BOARD row 2
  (RAM y 0.30, FF 0.36 / 0.46) re-read: accurate; "It ran the SECOND build ... the third ... nobody needs to run for this
  measurement" settles the queue note (board4 row annotated). research 045889a5ef: m50 draw model (bench_gate_m50.sh,
  opt-in): per-route Latin-hypercube strata seeded by (DESIGN, seed) -- answers T206 for future flows; RAMB / FF drawn
  in item 50's measured range ([0.25, 0.35] / [0.30, 0.52] at x0, carried by the ring's scale). To audit when a headline
  uses it (it prices reads on a write-first measurement; formal A74 / A79's read-race tolerance applies).
### progress 18:52
- T213 started: item 48's model claim ("the kernel simulated at the measured band (93.61 ns per step) matches the board
  (93.2)") -- GLS of the August collatz bench bitstream (research/board/aug/builds, bit 6f62bf4a = item 48's) decoded
  from the bits, at the measured band (0.2305, CARRY4 0.365, F7 0.32, FF / RAMB 0.2305), host clock 100 MHz as on the
  board, research's GLS host at research head, col18 vectors, own oracle and latency slope (audit/t213/run.sh).
### progress 19:12
- PROGRAM.md re-read (two-hourly): unchanged since 6084b39c65.
### progress 19:17
- T213 done: the August collatz bitstream at the measured band, decoded from the bits, 100 MHz host, col18: own oracle
  17 / 17, own slope 93.582 ns per step (research 93.61; board tonight 93.2: board / model 0.996). Item 48's model claim
  CONFIRMED (board4 row annotated): one more model-vs-board point at -0.4 %.
### progress 19:18
- Board late session 60111b3a0f audited (two rows, CONFIRMED): item 51 (store token on fill: own oracle 5 / 5 both arms,
  own 4-call slopes 27.374 / 21.553 ns = board, ratio 1.2701; board / own T210 model 0.968 / 0.972; ring 0.9237 by own
  decode) and item 50's third pair (offline judge = board; own fit RAM 0.2991 / 0.3112, FF 0.4444 / 0.4533, x 0.226 /
  0.225). RAM y over the four item-50 bitstreams 0.296-0.311.
### progress 19:18
- STATE OF PLAY (for a fresh session): this session's rows -- top: T201 (item 50 first pair REFUTED pre-run; answered:
  held, rebuilt), T206 (draws coverage OVERSTATED; answered: m50 strata planned / filed), T202 (A70 / A71 scope;
  answered: corrected), SIM-VS-BOARD gaps (answered: rows 11-13). Confirmed: T203, T205, T207 (Lean gate lists = FASM,
  all 10 board routes), T208 (A74 failing trace in GLS), T209 (A69 premise on a run), T210 / T211 / T212 (pre-runs:
  fill store-token pair; item 50 second and third pairs), T213 (August collatz at the measured band 93.58 vs board
  93.2), board4 (items 48 / 49 / 50), board5 (items 51, 50 build 3), Formal/Band at c8785d9c0b (4145 theorems).
  Waiting: the v14 headline (own_corner_ratio.py / own_pair_cmp.py; research now names iterative_sqrt's P=NA), further
  board items (37 / 38 / 40 not yet run), formal A87+ (v14 parts' screens, RamArb Lean: Formal/Band re-check due).
### progress 19:25
- Formal/Band re-checked at formal head c71d01ec40 (A87 RamArb instances): 246 modules, 4215 theorems, standard axioms
  only, no forbidden keyword. research e0d3ddbc19 (late board session write-up) re-read: accurate.
### progress 19:32
- Board 47c6b39426 (items 37 / 38 / 40, queue run to the end) audited: own C oracle 19 / 19, 17 / 17, 18 / 18 on the full
  vectors; every loop-cost point of items and bases right (result + 200-run signature); own slopes = the board's; item 37
  -2.5 % against T193's pre-run 16.3 ns. Row added (CONFIRMED).
### progress 19:32
- research 1aaefa630a (items 37 / 38 / 40 done-marks) re-read: accurate.
### progress 19:43
- T214 started (model error on board data, consolidated): own measured-band GLS of items 38 (ipow v3 s2, ipow17) and 40
  (collatz64 v3 s5, c6419) on the T207 rebuilds (= the boards' sdfs), to add to T198's table with tonight's items
  37 / 42 / 48 / 49 / 51 against the audit's own measured-band slopes.
### progress 20:18
- PROGRAM 5b3f6c889f (owner, 20:10 UTC): audit main's new README section first. T215 done (row at the top): numbers
  CONFIRMED; OVERSTATED: "a few dozen calls per kernel" (median 7, 1-24), "a slower, warmer die moves toward those
  races" (research's die-shift 12 / 12 at x 0.15 / 0.40 on those routes), the opening "works on 62" (53); MISSING: the
  digitsum / digitdiv duplicate (1.11 / 1.27 / 1.42 once), the shared draws (T206), RAMB18 = write-first only, "period"
  = time per iteration. audit/findings/T215.md.
- T214 done (row): model error on board data, 17 points on 16 routes, 0.950 .. 1.015 (items 38 / 40 added: 0.975 / 0.998).
### progress 20:29
- research 6d0c6770a5: BOARD-QUEUE item 53 (the v14_1b suite on silicon, 18 routes; specs
  research/data/suite/board/v14_1b; prediction 18 / 18) -- its "where a failure would point" cites T205 accurately.
  T216 started (pre-run): the 18 specs' sdf md5s = the farm routes' (own mk_board_specs run); rebuilding all 18 at
  research a5eca2de85 (audit/t216/driver.sh), then GLS at the measured band with own oracles (check_all.sh).
### progress 20:39
- T216: all 18 item-53 routes rebuilt at research a5eca2de85 = their specs (sdf and trimmed fasm md5s; own FF scans); GLS at the measured band starting.
### progress 20:50
- T216: the reruns of if_convert / binary_search / if_loop_2 (identical routes, already right at the measured band in T205) stopped to free cores; the other 15 continue.
### progress 21:05
- Board 76e110915b: item 53 (v14_1b, 18 routes) PASS 18 / 18 -- own oracle 95 / 95 calls right on the board logs, every
  rebuild line = its spec; T216 row added (CONFIRMED). Remaining pre-run GLS stopped (5 had finished, all right).
### progress 21:12
- Formal/Band re-checked at formal head 3a2d1725b8 (A88 / A89 / A87): 287 modules, 4677 theorems, standard axioms only, no forbidden keyword.
### progress 21:12
- PROGRAM.md re-read: unchanged since 5b3f6c889f (the main-README instruction).
### progress 21:14
- research db3302c6f0: BOARD-QUEUE item 52 (the in-place token on silicon: test_stdint s1 v14 ctl vs =2 + MEM_TOKLINK;
  prediction per-call ratio 1.34, 4668 / 3477 ns at the measured band). T217 started (pre-run): own rebuilds of both
  specs at research head, then GLS at FAST_MIN / meas / SLOW_MAX with own oracle and per-call latency.
### progress 21:17
- T217: both item-52 routes rebuilt = spec (ctl 2abf2543 / fd629d68 -- the same route as item 53's test_stdint; ip 9a735907 / b4722d50), own FF scans clean; GLS x 3 corners running.
### progress 21:37
- Board 8a6b652c58 item 52 (in-place token) audited: own oracle 4 / 4 both arms, latency 4629 / 3321 ns (1.394); own GLS at the measured band 4668 / 3477 ns (= research's), ratio 1.3425; row T217 (CONFIRMED).
### progress 21:49
- research fea9749ed3 (item 52 done-mark) re-read: accurate.
- STATE OF PLAY (21:5x): since 20:10 the owner's main-README audit is done (T215: numbers right; 2 overstated, 4
  caveats missing -- not yet fixed on main, which only added links at 8c1b86cd1d). The board ran the whole queue tonight
  (items 37-41, 48-53): all audited, all CONFIRMED (board4-board7, T216, T217); model error on board data T214: 19
  points, 0.950 .. 1.015. Formal/Band at 3a2d1725b8: 4677 theorems, standard axioms. Watching: main README (T215
  fixes), new BOARD-QUEUE items, the v14 headline, formal A90+ (wait_change.sh watches all of these + PROGRAM.md).
### progress 22:02
- research f08e6dc72b: BOARD-QUEUE item 53b (11 v14_1b_r1 routes on silicon). T218 pre-run: all 11 specs' sdf = the farm's recorded routes (all PASS there; audit/t218/farm_v14_1b_r1.txt); the post-run check (own oracles on the board logs) will decide.
### progress 22:14
- main 0d75aafb62 (22:13 UTC): the afpga session applied all seven T215 corrections; re-read, accurate (T215 row annotated). The new v14 row = T216, the model-error line = T214.
### progress 22:27
- research 3799257a4a: BOARD-QUEUE item 54, "make it fail on purpose": item 49's route with the compare line UCMPI2 at
  9 / 7 / 5 / 4 / 3 / 2 / 1 elements (LUT INITs only), predicted PASS down to 3, FAIL (hang) at 2 and 1. T219 (pre-run):
  the seven steps built by the audit from its own item-49 rebuild (research's trim_lines.py on the spec's trims with
  UCMPI2 = L): fasm md5s 90341a4b / 3e3743a6 / d9cf5439 / 84777eb8 / 7d8d47f0 / d2fb5452 / 631fdbf0 = the item's list,
  4 LUT-INIT lines each vs the judged bits, nothing else (audit/t219/steps.txt). GLS of all seven at the measured band
  on col18 running (own oracle) -- where is the model's edge?
### progress 22:59
- T219 done (pre-run, item 54): own GLS edge between UCMPI2 = 3 (17 / 17) and 2 (hang; ucond_br6 steer violations) = research's; formal A91 consistent. Row added; board prediction pre-registered.
### progress 22:59
- PROGRAM 470ec27ed5 / 5b1f67b87d (owner, 23:00 UTC): audit the new branch claude/npnr (a nextpnr bot): every speedup and
  above all any READY: patch; suite-wide gain on the same seeds vs one route; the shadow toolchain's fingerprints; a
  rebuild with the stated binary reproduces the route; where a rewrite replaces fingerprinted code, the old fix still
  holds (bits equivalent, simulation right, the bug's own test); big gains only (> 10 % across the suite).
  claude/npnr at f1126d3b18: baseline nextpnr 5d295050dc255e6c "fingerprints ok" (on the owner's desktop: not
  checkable here), "baseline reproduces v14_1b binary_search s1 byte for byte (sdf 49bac850, fasm 810f90ab)" -- = the
  audit's own rebuild of that spec (T216). No speedup or READY patch yet. wait_change.sh now watches npnr's
  FOR-RESEARCH.md and patches/.
### progress 23:00
- Board 845a180e1c item 53b (11 v14 routes) audited: own oracle 24 / 24 calls with arrays; rebuild lines = specs. Row T218 (CONFIRMED); note: 7 of 11 kernels ran 1-2 calls.
### progress 23:04
- T220: formal A92 (StoreGraph in Lean, 13 instances) CONFIRMED as Lean -- own build, 31 theorems standard axioms, statement read, 3 own mutations of fill's graph refuted by decide (control compiles). T202 row annotated.
### progress 23:15
- Formal/Band re-checked at formal head 5ec987224d: 308 modules, 4905 theorems, standard axioms only, no forbidden keyword.
### progress 23:18
- claude/npnr 2c009361c1: an async-timing patch (cycle-time criticality in nextpnr's placer / router, npnr/patches/npnr-async-timing.patch) built; analysis notes (binary_search s1's cycle 87 % wire; nextpnr's routed delays vs the judge r 0.983). No speedup claimed, no READY patch: nothing to audit yet.
### progress 23:28
- Board item 54 (458fd4fdea) audited: md5s, own oracle (17/17 at 9/7/5/4/9-again; 2/17 at 3/2/1, every first-transaction
  result right), own slope 13.17-13.26 ns (0.986-0.993 of own GLS), own ring decode 0.9237 / 0.9240 (board8/). Silicon's
  edge is one element earlier than the GLS (own GLS passes 3 with 44 ps on ucond_br5): my pre-registered PASS at 3 was wrong.
- Which race: own GLS margins per steer show UCMPI2 moves ucond_br5 / br6 (both violate at 2), NOT ucond_br7 (1948 ps at
  every step); netlist: br7's join also waits on n27_req (uselect0's line). research's FOR-FORMAL (7fecd10b32) attributes
  the failure to A55's ucond_br7 and asks formal to calibrate that bound against silicon: not supported by the GLS; A91's
  Lean covers br7 only. Row added (top of CONFIRMED, with the NOT SUPPORTED parts in its verdict).
- GLS at 2/1: the first transaction of call 0 runs all 111 iterations, then nothing moves -- same as the board, so no
  "which transaction hangs" disagreement for the audit's GLS. Short re-run (t219/fm.sh: 27, 1, 2, 4, TBATCH 30 us) running
  to compare the per-input pattern (board: 1 and 2 complete both transactions, 4 does not).
- New: npnr 2c009361c1 (async-timing patch) -- next after this commit.
### progress 23:30
- t219/fm.sh done (step 2, calls 27 / 1 / 2 / 4): every BENCHRES field = the board's step-2 lines (27 and 4 complete one
  transaction with the right result then hang; 1 and 2 complete both). The GLS reproduces the board's failure mode; the
  board README's "the two disagree on which transaction hangs" is refuted for the audit's GLS. Violations: ucond_br6 /
  br5 only (br6 in call 4 too), never ucond_br7 -- the attribution to A55's ucond_br7 stays unsupported.
- npnr row added: no speedup, no READY: yet; reproduction target = spec = own T216 rebuild; desktop runs UNVERIFIED;
  "87 % wire" includes delay-line and in-instance wire (between instances 27.3 %, research's comparable figure).
### progress 23:45
- Formal at 7f18781246: Band 314 modules / Rewrite 161 modules build; Lean-side axiom sweep (collectAxioms over every
  theorem constant under the prefix): 8702 / 25431 theorems, standard axioms only (t220/Ax*Enum.lean). A71's C reading
  (7 in-place kernels) checked against research/data/suite/dynsrc: right. New v14 instances' extraction not checked.
- Board item 54 follow-up (93f92ef683): own oracle on all 5 runs, exact alternation at 3 x 1; ring 0.9239. Row added.
- npnr fb639f5c98: rebuild_variant.sh doesn't remake the .bit (code confirmed; fullstack decodes the .bit) -> research's
  crit-file "+7 %" at fixed sizes in doubt (row at top). T221 written (item 54's race is br5/br6 in GLS, not br7).
- New since: formal 09a444c943 (A87, 26 more v14 routes, dot2 RAM setup in Lean), research 267b31ca93 (journal).
### progress 23:52
- t219/fm1.sh (GLS step 2, 1 transaction per call, board's first 9 calls): the board's 3 x 1 alternation call for call
  (27 / 1 done, 97 HANG, 871 done, 6171 HANG, 703 done, 2 HANG, 4 done, 16 HANG); violations br5 / br6 only. So the
  GLS shows the board's fault exactly, one element later. T221 and the follow-up row updated.
### progress 00:03
- Formal/Band at 09a444c943 (A87): 316 modules build, 8750 theorem constants all standard axioms (Lean-side sweep).
  A87's claim worth a look later: branchloop s2's ucond_br16 fails B's adversary at kappa 0.15 at the measured band
  (not in Lean); is that route shipped / headed for the board?
### progress 00:06
- research 7303294ec9 queued item 53c (flow v14 part 1a, 18 seed-1 routes, prediction 18 / 18 PASS, specs "rebuilt
  here: the recorded sdf on all 18"). T223 started: own rebuild of all 18 specs at 7303294ec9 (t205/build.sh, -P 6),
  then own GLS at the measured band (-P 8) and own C oracles (t223/check_all.sh) -- as T216 for item 53.
- T222 running: gather s1 / dot2 s1 rebuilt at the part's commit 1749cd199c from mk_board_specs specs, to check
  formal's RamV14 GatherS1 / Dot2S1 gate lists against the bits (and, against T223, that both commits build the same).
### progress 00:07
- T222 done: gather s1 / dot2 s1 rebuilt from the farm save at 1749cd199c = farm sdf and = 53c's spec fasm (97d57fc1 /
  91ece31e); formal's GatherS1 / Dot2S1 Lean gate lists match the bits (LUT INITs, INT PIPs, pin order: 0 mismatches).
### progress 00:08
- PROGRAM's every-session gcd target check (formal 09a444c943, from a git archive): all md5 / sha256 = target README;
  Spec.lean unchanged since 0c66d040e; target changes since: MARGINS / STATUS only. PROGRAM.md re-read 00:1x (no change
  since 5b1f67b87d).
### progress 00:18
- T223 rebuilds done: 18 / 18 item 53c specs byte for byte (sdf + trimmed fasm), trims INIT-only, ff muxes all present.
  GLS phase running (18 x measured band, -P 8). Row added (PRE-RUN).
### progress 00:22
- Formal answered T221 within the hour: A94 (aadd7fa4e8) recalibrates on ucond_br5 / br6, Lean at 9 / 7 for both.
  T224: Band at d8ecb6f9b5 builds (324 modules, 8782 theorem constants, standard axioms); the 8 new files = own step
  bits (INITs / PIPs / pins), right steers and sites; bounds below own GLS margins at every step. CONFIRMED. A93 read
  (screen premise correction toward caution).
- T222 part 2 (fill s2, dot2 s2, memsum s3, test_bool_array s3 / s4 rebuilds) and T223 GLS (18 routes) running.
### progress 00:28
- T222 part 2 done: all 8 new v14 Lean instances = own rebuilt bits (row updated).
- research 718a521f76: flow-level crit-file test fill -3.5 % / collatz +11.8 % ("no consistent gain"); its fixed-size
  "+7 %" (likely untrimmed, npnr's finding) still stands in its README.
- npnr fixed-size A/B (3 kernels, s1): -9.5 .. -10.8 %; baselines = specs; variants not reproducible (desktop tc, no
  md5s); below every v14 seed's P on all three (5.6 / 8.4 / 10.5 % under the best seed). Row added; not the owner's
  bar yet (suite, flow). Watch for np_build_a4 / np_tmpl_v14s1 on claude/cluster.
### progress 00:47
- T223 GLS 13 / 18 done, all calls right (gls_meas_oracle.txt). Formal A95 (item 53c in Lean, 20 files at ccd6fa5dbd):
  all 20 gate lists = own T223 bits (t225/extraction.txt); Band build at ccd6fa5dbd running (343 modules).
### progress 00:49
- T225 (formal A95, item 53c in Lean): Band at ccd6fa5dbd builds (343 modules, 8902 theorem constants, standard
  axioms); all 20 files = own T223 bits; every Lean steer bound below own GLS margin of the same steer (12 routes).
  Note: one steer per route is in Lean (weakest by kappa); the GLS's thinnest-in-ps steer differs on 6 routes
  (lfsrfind br4 480 ps, latch-held, not in Lean). Row added.
### progress 00:50
- T223: the driver's vector choice (kernels/K/vec.hex or research/data/suite/vec) missed collatz / collatz64 / ipow /
  xorshift, whose gate vectors are research/data/eventgraph/gate/{col18,c6419,ipow17,xor19}.hex (suite_one.sh's case
  block); one.sh refused them (no vector file), so 14 GLS ran, not 18. The 4 launched at 00:50 with those files
  (t223/loopvecs.txt). Oracles for them: t189 collatz / xorshift, t195 scalar_check for collatz64 / ipow.
### progress 01:12
- A95's 31 hold files (62 proved latch LUTs): Lean bound vs own GLS per-stage minimum hold (t225/holds_vs_gls.txt):
  61 below the GLS (most stages: no data change within 2 ns of any close). One open: collatz64 ulink_n_falseResult_5
  stage[0] pair[0] LUT5 Lean +2107 vs the stage's GLS minimum 1988 (the stage has 64 LUTs; pair[0] LUT6's bound is
  +1982). t225/bits.sh (first call, per-LUT hold monitor, t225/mon_latch_bits.py) running to see which LUT holds 1988.
### progress 01:24
- T225 holds settled: per-LUT 6 ns rerun of collatz64's first call: stage[0] pair[0] holds 2948 ps (> Lean +1982 / +2107),
  so all 62 hold bounds lie below the GLS. Question left for formal: pair[2] / [4] / [6] hold 1988 / 2479 / 2680 ps,
  tighter than Hold2's "tightest" pair[0] (form or ranking?). Formal added the 6 GLS-thinnest steers to Lean (all
  below GLS) and fixed the wording, within the hour.
### progress 01:25
- Board item 53c (bcf09a8cbf) audited: own C oracles 216 / 216 calls on 18 kernels; rebuild md5s = specs = own; own
  ring 0.9238 / 0.9238; own slopes collatz 13.169 (0.986 of own GLS), xorshift 15.067 (1.004), collatz64 20.575.
  CONFIRMED; T214 gets two points (23 on 19 routes, range unchanged). collatz64's GLS still running (9 / 18).
### progress 01:34
- Formal/Band at d627582010: 396 modules build, 9434 theorem constants, standard axioms; A95's 39 newer files = own
  bits. research d94971a0e2 withdrew its untrimmed crit-file / --no-tmdriv rows (npnr's finding, my top row answered).
### progress 01:53
- collatz64 GLS done: 18 / 18 right, 21.025 ns (board 20.575: 0.979). T223 complete: the GLS ran the same 216 calls
  the board ran, every one right. T214 now 24 points / 20 routes, range unchanged.
- research 51d913998a re-timed the crit-file rows: a gain of ~8 % at fixed sizes (sign reversed, as npnr said).
- npnr: farm build a6b (10 fingerprints ok, binary_search s1 byte for byte with async off -- npnr's farm log, not
  re-run); suite A/B filed on 46 seed-1 kernels (np_v14ab_p / _pat). Watch claude/cluster for its results.
- Mux-join monitor written (t225/mon_muxjoin.py); collatz (CollatzMux +4 ps in Lean) and quadrec (umux3.uj1, the
  item's thinnest, not in Lean) GLS running with it.
### progress 02:21
- Mux joins (own monitor): collatz umux0.uj1 317 ps (Lean CollatzMux +4: sound); quadrec umux3.uj1 160 ps (not in
  Lean), passed on silicon -> a second race calibration point (silicon not >= 160 ps worse there). T225 / T214 updated.
### progress 02:23
- T226 started: own build of npnr's tc/a6 nextpnr (upstream bfdeaf7c4d + npnr 00572c67f's patches/ in setup-toolchain
  order + npnr patch sha256 f8d2787de619ae55, the farm a6b's recipe rewritten here); then toolchain.sh on it and the
  off-path rebuild of v14 binary_search s1, so that the farm A/B's routes can be rebuilt independently when they land.
- Hygiene: this cluster's home path scrubbed from 16 audit files (-> ~); build logs with paths kept out of git.
- PROGRAM re-read 02:2x: unchanged since 5b1f67b87d.
### progress 02:27
- T226 done: own build of npnr's tc/a6 (sha256 a4c90ce3a88eac10) passes all 10 fingerprints and, with no knob set,
  rebuilds v14 binary_search s1 byte for byte (49bac850 / 810f90ab). Owner's npnr questions 2 / 3 answered for a6.
  Next on npnr: when np_v14ab_p / _pat land, rebuild a few variant routes with this binary + the knobs (md5s), and an
  own LUT-pin equivalence check (the A6 pass touches the lut-pinmap machinery).
### progress 02:29
- T227: A92's TOKLINK claim checked on bdc's emitted Verilog (=2, TOKLINK 0 vs 1, 13 kernels): 6 controllers identical,
  the 7 in-place kernels differ only by one 1-bit bd_link in the load -> memory-controller token chain. CONFIRMED.
- npnr A/B (np_v14ab_p / _pat) waiting for farm cores (400-core ceiling).
### progress 02:55
- T228 (formal A96, store-token A/B): 9 routes rebuilt from the v14st2 saves = farm sdf; all 33 StoreTokenV14 Lean files
  = own bits. Lean build at 7b741c86d2 (499 modules) running slowly (node load ~100).
### progress 03:23
- Lock was 54 min old at 03:23 (two commits without a lock refresh): refreshed. Lean build at formal 7b741c86d2 (499
  modules) still running under node load ~95; research 47d65cf10a added SIM-VS-BOARD row 14 (my gap, answered).
### progress 03:39
- T228 GLS: token ring (steer + both muxes) on test_memory_1 s4 / s2 and test_stdint s2: every Lean bound below the
  simulated margin (thinnest: muxm uj1 +130 vs 618 ps); all calls right.
- Tool fix: audit/t205/strip_mon.py stripped only LATCHMON / STEERMON / RAMCLKMON / RAMSETUPMON; with the new monitors
  (TOKSTEERMON, TOKMUXJMON, MUXJMON, LATCHBIT) their prints broke the BENCHMEM dumps and my memory oracle first reported
  3/6, 5/6, 0/4 ("mem 0 dump missing") -- an artefact of my tool, fixed (prefixes added), then 6/6, 6/6, 4/4. The
  collatz / quadrec mux-join runs (scalar, no dumps) re-checked with oracles: 17/17, 10/10 (the T225 note had said
  "every call right" before the oracles ran; now backed).
- Lean build at 7b741c86d2 failed on Item53c.DivmoduCapture (no .olean) under node load ~100; that module alone builds
  (184 s): resource, not formal. Full rebuild at c56e6ff8ca running.
### progress 04:23
- research 019eebd7f1 queued item 55 (collatz64 s1 v10 UCMPI2 13 -> 3; GLS edge 7/6; prediction: 7 decides). T229
  pre-run: own rebuild of item 44's route = spec (de88e329 / 9b93469d); the 8 steps built with trim_lines --partial =
  the item's md5 list (2 INIT lines each). Own GLS of all 8 steps at the measured band running (c6419, steer monitors).
  Formal A101 (pre-run): br6 / br5 are the line's races, br7 does not move; three predictions 9 / 8 / 7.
### progress 04:35
- Board item 55 (f11ba3e75d) audited: step md5s = own builds; own per-call check of all 8 steps + 5 additions
  reproduces every count, incl. the one wrong value (step 3, call 0: 0xffffffff vs 0x6f); ring 0.9243 / 0.9240.
  Silicon's edge = the GLS's (7 passes, 6 fails): item 54's offset not repeated. Row added; own step GLS still running.
### progress 05:06
- T229 GLS so far (measured band, c6419): steps 13 / 11 / 9 18 / 18 right; 8 and 7 16 calls done, no hang; 6 / 5 / 3
  hang. The steer monitor sees ucond_br6 select changes while its request is high from step 9 on (step 9: one glitch
  pair in call 15, answers right), so a rule-E violation in simulation is not yet a failure on this route. Formal's
  six step-13 Lean files = own step-13 bits. Band build at bb9d7e0bef (544 modules) running; two earlier full builds
  lost a module each to load (each builds alone).
### progress 05:13
- T229 GLS: 13-7 all 18 / 18 right, 6 / 5 / 3 hang: GLS edge 7/6 = silicon's. Rule-E violations (select changes while
  req high) appear in the GLS from step 9 without failures. Past the edge the GLS gives wrong first answers at 6
  (0x63, 0xf9) where silicon hangs right; silicon's one wrong value (step 3) is a GLS hang. Row and T214 updated.
### progress 05:26
- Formal/Band at bb9d7e0bef: 544 modules build, 15181 theorem constants, standard axioms only (three earlier full
  builds each lost one heavy Item53c module under node load; each built alone; band_check.sh now keeps lake's error
  lines). T228's Lean part closed.
### progress 05:28
- T230: research's in-flight paragraph (1335b6822e) checked with own pairs.py: v14/v13 41 pairs -2.0 % / -1.9 %,
  22 / 17 -- exact; store-token medians test_stdint -26.8 %, mul_example -19.5 % -- exact (now 16 pairs, -18.4 %).
  OVERSTATED: "formal's bound is 211-378 ps pessimistic" quotes item 54 only; on item 55 it was 1.3-1.9 ns.
### progress 05:58
- T231: npnr's suite A/B arm p, task test_memory_1 s1 (sdf 297f7e46): rebuilt with the audit's own tc/a6 +
  NEXTPNR_LUT_PIN_DELAY=1 -> sdf 297f7e46 byte for byte (knob active, route differs from v14's 7fe23409); own GLS 6 / 6
  right. Owner's npnr questions 3 and (partly) 5 hold with the knob on. A/B has 6 of 46 tasks in, all P=NA so far.
### progress 06:07
- T232: branchloop s2 (formal's thinnest unproved v14 steer): own rebuild = farm sdf; own GLS 14 / 14 right, ucond_br16
  707 ps; formal's kappa-0 bound +175..+246 ps, i.e. ~0.5 ns pessimistic as on item 54.
### progress 06:18
- STATE OF PLAY (06:2x UTC, 2026-11-30):
  - Formal: Band (544 modules, 15181 theorem constants) and Rewrite (162 modules, 25454) at bb9d7e0bef build with
    standard axioms only. Every new Lean instance since A87 checked against own rebuilt bits (A87 v14 RAM 8 files,
    A94 item 54 8, A95 item 53c 79 incl. holds / captures / mux, A96 store token 33, A101 item 55 step 13 6): all
    equal. Lean bounds vs own GLS on the same race: every one below (steers, holds 62 / 62, captures 725 / 937 mapped,
    token ring, mux joins). Open with formal: Hold2's "two tightest" vs GLS pair[2] / [4] / [6] (T225).
  - Board: items 53c (18 / 18) and 55 (passes to 7, fails at 6/5/3) and 54 + follow-up confirmed by own oracles. Model
    vs silicon on races: item 54 GLS one element optimistic (44-211 ps), item 55 exact, quadrec 160 ps passes.
  - Research: in-flight paragraph numbers exact (T230); its "formal's bound 211-378 ps" omits item 55's 1.3-1.9 ns
    (OVERSTATED row at top). Two-port 2.16x is an unverified preview (unpushed branch, new GLS model, race unbounded).
    SIM-VS-BOARD row 14 added on my gap (accurate for item 54).
  - npnr: own tc/a6 build -- 10 fingerprints, off-path byte-identical, and with the knob on the A/B's test_memory_1 s1
    route byte-identical and right in own GLS (T226 / T231). No READY: yet. Suite A/B on the farm: 6 / 46 tasks in, all
    P=NA kernels so far. Local previews: test_stdint -7.6 % (pins + A6 + template), -13.6 % (DPATH), one kernel each.
  - Watch: npnr A/B results (np_np_v14ab_p / pat / patd), READY:, research v14 headline, board items, formal A102+.
### progress 06:39
- npnr farm A/B partials checked with own pairs: TF -1.6 % geomean on 9 kernels (4 / 5), P (pins alone) test_stdint
  +16.7 % -- = npnr's figures; no suite gain yet. npnr's local notes now add "vs v14's 4-seed mean"; same-seed is the
  owner's test. research 88661743b7: its own untrimmed-bit error on the twoport strict gate, caught before the board,
  22 runs voided; item 56 (two-port routes) is coming.
### progress 06:49
- Self-check after research's untrimmed-bit error: my build.sh makes the bit from the trimmed fasm; every GLS log of
  this session (69 checked) carries the chain's "VERDICT: EQUIVALENT" except T216's test_memory_2, a run stopped once
  the board answered (as T216 says). Latent hazard fixed: my GLS scripts copied route files with cp -n (a reused run
  name would have kept stale bits; none was reused with new content) -> cp -f.
### progress 07:18
- T234 tool (t234/ab_eval.py): an npnr A/B arm against v14's same seed, P pairs + latency-only pairs, and the route
  scatter (sd of log P over v14's seeds per kernel: median 4.8 % over 39 kernels). At 07:2x: arm TF 14 P pairs,
  geomean +0.4 % (6 / 8); arm P as in p_0720.txt. To rerun when the arms finish.
### progress 07:48
- 07:5x: all branches quiet since ~06:30 (npnr local experiments only: BD_NOCARRY alone test_stdint -7.3 %, one
  kernel). npnr A/B arms TF / P still running; interim same-seed evaluations re-run (t234). Lock refreshed.
### progress 08:04
- research c03277d87a queued item 56 (two-port RAM: test_stdint tp vs item 52's ip; mul_example tp vs v14), prediction
  ratios 1.85 / 2.09. T235 pre-run: both two-port specs rebuilt byte for byte at c03277d87a (08b2f362 / afd16cff,
  5285cadc / d25a8808; port B configured in the fasm). The GLS port-B support is NOT committed (research's staged
  gls_rule_portb.patch); applied to my private copies; the chain decodes port B, EQUIVALENT.
- UG473 v1.14 "Conflict Avoidance": independently clocked ports collide when the addresses match and the clock edges
  fall within "the lesser of 3000ps or of the two clock periods"; port A's read then returns X (Table 1-5). The patch's
  collision window is TCLK_DO (max CLK->DO from the banded SDF), narrower than 3 ns. New own monitor t235/mon_ramx.py
  measures the same-word port-A / port-B edge separations in the GLS; runs going.
### progress 08:33
- T235 done (item 56 pre-run): own GLS (research's port-B patch) test_stdint tp 4 / 4 at 157 cycles, mul_example tp
  3 / 3 at 218 -> ratios 1.85 / 2.09 with own controls = the prediction; negative control (USETUP_B 1 element) 1237
  setup violations, 0 / 4; closest same-word cross-port pair 16.1 ns (UG473's window 3 ns). The patch's collision
  window (TCLK_DO) is narrower than UG473's -- moot here, noted for future routes. strip_mon.py now also strips RAMXMON.
### progress 08:33
- Board item 56 (76b3e0b156) audited: own oracles 4/4, 4/4, 3/3, 3/3 (arrays); md5s = specs = own rebuilds; ratios
  1.813 / 2.071 from the logs; ring 0.9242 / 0.9245; board / own GLS 0.952-0.994 (T214 now 28 points, range same).
  CONFIRMED. The two-port RAM is right on silicon on both kernels.
### progress 08:44
- research 29c1aa518a caveats its local fill-token and varshift fusion-cap previews (arms ran concurrently in one tree,
  npnr's trap). Its fill citation "farm A/B ... -22.7 / +10.8 / -14.8 % over three seeds" omits s3 (-20.5 %, in the
  farm results) -- an understatement. Store-token farm A/B now (own pairs, t230/st2_vs_v14_0845.txt): 34 pairs,
  geomean -14.2 %, median -16.0 %, 29 faster / 5 slower (the 04:20 paragraph's "12 pairs, -19.2 %" was early).
- npnr A/B arms at 08:44 (t234): TF 18 P pairs geomean +4.1 % (7 / 11); P 16 pairs +1.1 % (8 / 8). No gain.
### progress 09:04
- research 3440bafb71 filed farm A/Bs suite13t_s5a_v14tp (two-port, 9 kernels x 4 seeds) and v14ps (pad-stall fix,
  13 x 4); each task applies its staged frozen-path patch in its own tree. To audit when results land (pairs.py /
  ab_eval.py against v14 same seeds). The UG473 source of T235's collision window: UG473 v1.14 (Xilinx 7 series memory
  resources), "Conflict Avoidance", Table 1-5.
### progress 10:01
- npnr A/B interim (10:0x): arm PAT 15 pairs geomean -6.3 % (11 / 4), beyond the geomean's ~1.2 % seed scatter, below
  10 %; TF +4.1 %, P +0.6 %. Final verdict when the arms finish.
### progress 10:13
- T237: npnr's 10:12 FOR-RESEARCH quotes "template + pins -9.9 % over 15 period kernels" against v14's 4-SEED MEANS;
  same seed (owner's test) it is -6.2 % (16 kernels now; vs mean -10.1 %); v14's seed-1 routes are 4.3 % faster than
  their means. OVERSTATED row at the top. npnr also reports two-port + its nextpnr on test_stdint -9.0 % (one kernel).
### progress 10:59
- T238: npnr suite A/B arms TF / P / PAT done (10:54). Same seed: +4.1 % (18 pairs) / +0.6 % (18) / -6.2 % (16);
  16-20 of 46 tasks per arm TIMED OUT at 240 min (no resume), so ~60 % of the suite, the faster-converging part.
  No arm reaches the owner's 10 %; PAT's -6.2 % is beyond the ~1.2 % geomean scatter. PATD running.
### progress 11:21
- 11:2x: quiet. research c279174450: twoport image_resize s1 local flow preview -50.2 % vs flow v14 (a preview; the
  farm A/B suite13t_s5a_v14tp decides). npnr: DPATH weight / DIRECT local re-sized previews (one kernel).
### progress 11:44
- research 0adac09fea queued item 53d (v14_1a resumed: branchloop, countloop, divmods, factorial, fold64, isprime,
  iterative_division, nest3; prediction 8 / 8). T239 pre-run started: own rebuilds at 0adac09fea + own GLS on the gate
  vectors suite_one.sh picks (driver mirrors its case block).
### progress 12:24
- Board item 53d (9da02d4a1c): 8 / 8 PASS; own C oracles 115 / 115 calls on every board.log; rebuild lines = specs =
  own T239 rebuilds; own ring 0.9237 / 0.9239. CONFIRMED. With 53 / 53b / 53c: 55 seed-1 v14 routes on silicon, all
  audited.
### progress 12:48
- npnr PATD arm done: 13 same-seed pairs -6.0 % (20 timeouts) -- T238 final: no arm at 10 %.
- research f2131af1a2 queued item 57 (two-port image_resize s1 vs item 53b's v14 route; prediction 1.93, 1.81-2.06;
  port B's setup lines at 1 element on this route). T240 pre-run: own rebuild running; mon_ramx.py now also measures
  port B's setup slack per write edge (ADDRB / DIB / WEB last change before the edge).
### progress 13:08
- Board item 57 (321d854177): image_resize two-port vs v14, both 2 / 2 right (own oracle on the 32 x 32 arrays),
  md5s = specs = own rebuilds, ratio 1.992 from the logs, ring 0.9240 / 0.9239. CONFIRMED (T241). Own GLS of both arms
  (tp with port-B setup slack) running for the margin number.
### progress 14:02
- 14:0x: formal restarted (cluster-formal-30912578-4). research 7ba152c224 staged flow v15 = v14 + store token + second
  RAM port + DRAW_MODEL=m50 (T206's stratified draws) on the farm -- the next headline candidate. Item 57's control
  GLS still running (second call).
### progress 14:28
- T240 / T241 closed: own GLS of item 57's control 2 / 2, 3977 cycles (= research), tp 2062: simulated ratio 1.929,
  board 1.992; board / model 0.998 (v14) and 0.967 (tp). T214 now 30 points on 25 routes, range unchanged.
### progress 15:52
- 15:5x: quiet since 13:1x except journals (research: share_test_2 store-token P=NA is a fasm2net DSP48E1 refusal;
  v15 staged). Watching for: v15 / v14tp / v14ps farm results, npnr READY:, board items, formal A102+.
### progress 16:01
- Farm A/B snapshots (own pairs.py against every v14 part, same seed): v14tp (two-port, 9 in-place kernels x 4 seeds,
  23 / 36 tasks in): 15 pairs, geomean -53.2 %, all faster -- the in-place class only (t230/tp_vs_v14_1610.txt).
  fc8 (fusion cap 8) snapshot in t230/fc8_vs_v14_1610.txt. To check against research's headline when it quotes them.
### progress 16:01
- fc8 (fusion cap 8) farm A/B: 41 same-seed pairs, geomean +0.4 % (19 / 22) -- no gain; research's v15 staging leaves
  fc8 out (7ba152c224), consistent. Its varshift s1 "-7.5 %" preview was caveated (29c1aa518a).
### progress 17:22
- npnr READY (b8e033661f, 17:18 UTC): npnr-async-timing.patch sha256 007a56666e53a509 + knobs NEXTPNR_LUT_PIN_DELAY=1
  NEXTPNR_LUT_A6=1 NEXTPNR_ASYNC_DPATH=1 NEXTPNR_ASYNC_DPATH_ALL=1 NEXTPNR_ASYNC_CTRL=0.95; evidence arm TFC. Owner
  e2167df576: "10 % is not a hard bar". T242 started: own same-seed evaluation reproduces P 0.936 over 19 (12 / 7) and
  latency 0.920 over 12 (summed call latency; 0.912 by median); 31 / 46 judged (15 timeouts). Own build of the patch
  (sha256 e85ee0daa723a036): 10 fingerprints ok, new literal NEXTPNR_ASYNC_DPATH 5 vs 0 installed. Rebuilds (off-path
  binary_search; dot2 / fill / test_memory_1 / while_loop_3 with the knobs) running.
### progress 17:46
- T242 progress: own READY build reproduces, byte for byte, v14 binary_search s1 with no knob and the farm's TFC routes
  of dot2 / fill / test_memory_1 / while_loop_3 with the five knobs (sdf 0c0ae80c / 17d58c64 / f1c11f9e / 9f18ca58).
  The LUT_A6 pass moved / swapped inputs on ~1300-1600 LUTs per route; every chain VERDICT EQUIVALENT. GLS answers:
  fill, test_memory_1 done; dot2, while_loop_3 finishing.
### progress 17:49
- T242 done: npnr's READY (async-timing patch + TFC knobs) CONFIRMED on the owner's five questions for what it claims:
  same-seed -6.4 % P over 19 / -8.0 % latency over 12 reproduce; own build 10 fingerprints + new literal; off-path
  byte-identical; 4 TFC routes byte for byte with the knobs; LUT_A6 rewiring EQUIVALENT and right in own GLS. Limits:
  seed 1 only, 31 / 46 kernels (15 timeouts), no silicon yet.
### progress 18:02
- research 4d3c673dee answered T230 (bound sentence now gives both ladders). New in-flight paragraph (17:20) checked:
  v14/v13 65 pairs -2.7 %, store token 37 pairs -13.2 % -- exact; fusion cap 40 pairs -0.1 % vs own 41 pairs +0.4 %
  (loop_path s1 +21.4 % left out by research; conclusion unchanged); 55 / 55 on silicon -- all audited.
### progress 18:03
- board 885f74af59 (the board agent's own run): image_resize's array check at 2 transactions per call is degenerate
  (a = c - a twice = the fill); it re-ran the three two-port routes and image_resize's v14 control at 1 / 2 / 3 / 8 / 64.
  Own oracle: all 20 runs right, incl. image_resize at 1 and 3 (c - a checked directly). This also weakens my own
  T240 GLS check of image_resize (NRUNS 2): rerunning it at 1 per call (t243/gls_n1.sh).
### progress 18:18
- T244 (OVERSTATED, minor, at the top): v10's "53 of 62 pass" and item 44's "50 of 50" count image_resize (array check
  blind to lost stores at 2 per call) and video_filter (blind at any count: its one call maps p -> p). Board agent's
  finding (oracle_audit), re-derived by the audit. research also posted an idle-time list (7f2291078e) for the board.
### progress 19:01
- research 835a70b5aa queued item 59 (26 two-port routes of v14tp; image_resize left out citing T243). Own pairs:
  v14tp vs v14 same seeds 22 pairs, geomean -50.8 %, 22 / 22 faster -- exact. T245 pre-run started (26 rebuilds at
  835a70b5aa, patched GLS on six routes).
### progress 19:23
- Board 6bbeb30e44 (idle I1, ladders repeated): own checks reproduce every step and addition; edges unmoved; item 55's
  failure counts and step-3 wrong value identical to the first run; ring 0.9236. T247 CONFIRMED. Same operating point.
- research ba79118659 queued item 60 (npnr's patch on silicon: test_stdint two-port tfc vs ref). Adopted patch
  (67e280780d) = npnr's READY patch byte for byte. T246: own rebuild of the tfc spec with own READY build running.

## Session 2026-12-01T16:05Z (cluster-audit-31195120-1)
Formal is PAUSED until 2026-12-02 end of day ET (formal 2a30c60525): nothing of formal's to audit. Usage: this bot's
share until the weekly reset (Wed 2026-12-02 23:00 UTC) is 1.5 points (row "afpga bot: audit" 14.2 -> keep under 15.7):
bulk scripts, background watchers, few replies.
### progress 16:40
- New since 11-30 19:25: board items 59 (26 two-port routes), 60 / 60b (npnr's patched nextpnr), 61 (lfsrfind UCMPI0
  ladder); research item 62 queued (v14 seeds 2-4, 171 routes), v15 108 / 108 + P -8.9 %, item-59 model check
  (board vs GLS median -2.3 %); npnr tfc4 seeds 2-4 partial.
- Post-run (audit/t248/run.sh): own C oracle item 59 26 / 26 routes right, every rebuild line = own T245 rebuild;
  items 60 / 60b 4 / 4 right, latmin -> 1716 / 1824 ns (0.9408) and 1908 / 2592 ns (0.7361), exact; item 61 own oracle
  per step 10 / 10 at 11 / 9 / 8 / 7, 2 / 2 / 1 / 1 of 10 at 6 / 5 / 4 / 3 (hangs, no wrong value), programmed md5s =
  the item's list, call-2 latmin 449 ... 378 = the README; own rings 0.9237 / 0.9240, 0.9240 / 0.9238, 0.9239 / 0.9239.
  Own rebuilds (item 60 ref + tfc with own READY build sha256 e85ee0daa723a036 = T242's; item 61 base + steps) running.
- Item 62 pre-run (t250/pre.py): 171 specs = judged farm routes (cited part/task, sdf, PASS 4/4 clean EQUIVALENT
  ffmux-clean), bqfill rebuilt all 171 to SDF + FASM; 0 problems. Gap: 4 judged seed-3 routes that landed after the
  specs (d3a0bf4fce, 11-30 17:56 UTC) have none: digitsum / digitdiv / gcd s3 (v14_3a_r1), video_filter s3 (v14_3b_r1).
  Own sample rebuilds (15) queued.
- v15 (t251/v15.py at cluster 53ee773dd8, 23:43Z): 110 routes all PASS (research: 108 at its count); P 69 clean pairs
  over 30 kernels geomean -8.9 %, median 0, 9 / 4 / 56; same-sdf call sums -3.6 .. +5.3 %; changed 23: geomean -23.5 %,
  median -8.1 %, 12 / 8 / 3. Every figure reproduces.
- npnr tfc4 (own pairs.py): at 15:33Z seeds 2 / 3 / 4 = -5.3 % (21) / -4.3 % (11) / -5.5 % (7), exact; now -4.6 (22) /
  -4.0 (15) / -5.0 % (13). Own GLS of 4 item-59 routes at research's meas band (T252) running.
### progress 16:50
- T246 / T248 / T249 / T250 / T251 / T253 rows written. Item 60: own rebuilds of all four specs byte for byte, the two
  tfc routes with the audit's own build of the adopted patch (sha256 e85ee0daa723a036). Item 61: own base + all 8 step
  fasms = the programmed md5s, one LUT INIT each. npnr's "two kernels lost" lines checked on the farm (tfc4s3/40 FAIL
  draws 3/4; tfc4s4/37 bench clock). Running: own GLS of item 61 steps 11 / 7 / 6 / 5 (T249), own GLS of 4 item-59
  routes (T252), 15 item-62 sample rebuilds (T250).
### progress 17:25
- T249: own GLS of item 61's steps (own bits; the first try lacked the step bits -- build_ps.sh reads the netlist back
  from the bit -- fixed with fasm2frames / xc7frames2bit as T229): 11 / 7 10 / 10, 6 2 / 9 (8 hangs), 5 1 / 9: the GLS
  edge 7 / 6 = research's = silicon's. Call 2: GLS 470 / 429 cycles vs board 449 / 405.
- T252 (new row): research's item-59 board-vs-GLS table CONFIRMED -- own GLS of iir s1, share_test_2 s4, test_stdint
  s2, vector_rescale s4 = research's GLS cycles exactly; own oracle right on every GLS call.
- T250: 15 / 15 own sample rebuilds of item 62's specs byte for byte. Usage row 14.4 of 15.7.

## Session 2026-12-01T17:29Z (cluster-audit-31195120-1, second session of this job)
Lock was this job's own (17:15Z); taken. Usage 14.4 of the 15.7 share (week 85 %): one-command checks, then a watcher.
### progress 17:45
- T254: research's v16-vs-v15 seed-1 paragraph (342a6f1c8a, 17:13 UTC) reproduced with own audit/t254/ab.py at the
  cluster commit it used: P 38 pairs -9.7 %, median -10.2 %, 28 / 8; call sums 55 pairs -10.3 %, 42 / 9 (research's
  filter; the audit's clean filter gives 54 / -9.7 %, the 55th is test_divui s1, v15 rule=not-clean-unfixable); 57 / 57
  PASS. CONFIRMED; two details misreported: "largest moves" omits seven larger ones, "slower" omits quadrec +13.2 %.
- T255: npnr's tfc4 seeds 2-4 (cf71973977, 17:14 UTC) exact at its cluster commit: 0.9536 / 22, 0.9208 / 18, 0.9316 /
  20 P; latency-only 0.960 / 10, 0.969 / 11, 0.932 / 9; the two lost kernels. Its -3 .. -9 % prediction holds at all four
  seeds. Pooled with seed 1 now: 81 P pairs -6.5 %, 61 / 20. CONFIRMED.
### progress 19:45
- Owner 18:15 UTC (PROGRAM 13c0c6147e): watchers at most 55 minutes; the same progress for a fraction of the usage.
  watch_events.sh default now 3300 s. Its lock pushes had failed silently behind the owner's commit (remote lock stayed
  at 17:33Z, ~2 h; nobody took it): it now rebases before pushing and prints a failure.
- T256: research's v16-vs-v15 four-seed paragraph (7ce9063e46, 19:25 UTC) exact at cluster fb2917e601: P 142 pairs
  -11.3 % (118 / 21; -9.9 / -11.6 / -12.3 / -11.5 by seed), call sums 211 pairs -10.1 % (169 / 26; nvec equal), PASS
  58 / 57 / 52 / 49, 2 BUILD-FAILED (bench clock), no FAIL; bench-clock misses 73 in 53 of 234 v16 tasks (71 distinct in
  52: one resume repeats 2 base lines) vs 3 in 3 of 251 for v15. CONFIRMED.
- STATE OF PLAY (19:4x): open -- v16 final (3b / 4a / 4b + resumes), board item 62 (171 routes; T250 pre-run done:
  171 specs = farm routes, 15 / 15 sample rebuilds), formal A102 (screen of item 62's 60 unscreened routes, running),
  npnr's answer on the bench clock. Formal Lean unchanged since bb9d7e0bef (built, standard axioms, T228). Usage 14.5 of
  15.7 at 19:29Z.
### progress 20:5x
- T257: research's headline (0a1b35a948, 20:20 UTC; cluster 16b06e49eb) recomputed from the raw farm lines with own
  code and own Dynamatic STA: v14 61 / 61 kernels with a clean PASS, no FAIL in any v14 / v15 / v16 part; v14 over 38
  0.980 / 1.114 / 1.252, the four flows over the 34 exact, per-kernel figures equal at every corner. CONFIRMED, with a
  missing caveat: the means drop isprime and stencil_2d (corner_table.py default, carried from v10, not restated;
  headline_v16/README wrongly puts stencil_2d in the 38). Research's units reason holds in kind; at an outer-loop
  ratio (estimate) ours is slower on both, and the means would be ~1-1.5 % worse (v16 over 35: 0.923 meas, 1.019 SM).

## Session 2026-12-03T17:18Z (cluster-audit-31478491-1)
On call: research/ONCALL/audit.md at 470a260c87 asks for every fork in bdc's emitted circuits whose order no sizing rule
checks (after test_memory_2 s1 in place FAILed on the host split s0_ack = a_ack & ~hphase). Lock was cluster-audit-31195120-1
(this wrapper's previous job): taken. Lean not needed (the pool file-limit tidy is for a Lean session).
### progress 18:5x
- T258 method (own code, audit/t258/): own synthesis of every frontend fixture under v17ip's and v14's emission variables
  (65 build, every suite kernel; 46 non-suite fixtures refuse in emit), flattened; forks.py lists every LUT G with two inputs
  x, y where x reaches y through 1-4 combinational cells, and keeps the forks where the order of arrival at G changes G's
  output trace (state-consistent for C-elements, edge relation composed along the path). agg2.py folds them into templates
  (audit/t258/templates.tsv). Depth-1 hits: the host split (2p_host and arb_host) and, new, every station's
  p_req = joined & ~done (bdc/mem.py upr). Deeper: station udone vs stale p_ack; bd_arbiter's A0 RISE vs the served
  client's withdrawal (rule J covers only A0's fall); latch-enable vs data forks (rule H's family); bd_mux / fork C-trees
  (protocol-protected). Own routes (a15 + v17 knobs, estimate sizes) of 18 kernels + seeds 2-4 of three running, to measure
  each fork's two paths.
### progress 18:1x
- T258 answered (REPORT.md section "ON CALL 2026-12-03" at the top + a CONFIRMED row). Own routes: 27 (a15 + v17 knobs,
  estimate sizes; 18 kernels s1 + test_memory_2 / binary_search / test_stdint s2-4), measure.py on each. Ranked unchecked
  forks: (1) host split, 2p form, 419 / 519 ps min / median, every host access, straight into C-elements; (1b) arb_host
  form 437 ps, absorbed by the arbiter between calls; (2) every station's p_req = joined & ~done, same shape, min 66 ps
  (binary_search s4 uload0, mul_example s1 ustore1: direct route longer than the derived routes, the LUT alone keeps the
  order), every access, behind a fast-fall setup line; (3) bd_arbiter A0 RISE vs the served client's withdrawal (rule J
  covers only the fall), 703 ps, harmful under contention; (4) station udone vs stale p_ack, 1188 ps. Fix advice: (b) by
  LUT6_2 co-location (hphase + s_ack[0], INIT 64'h00EA_00EA_0C0C_0C0C; udone + upr, 64'h00C8_00C8_0C0C_0C0C, INITs
  checked); LUT6_2 pairs never split on 27 routes (lut62_check.py). (a) sound but not preferred; (c) not a fix.
  UNVERIFIED: the failing route's arcs (a16 in-place) and how the 59 ps pulse corrupts memory (only udone with joined=1,
  done=0 can take it, i.e. a load waiting during a host access).
- STATE OF PLAY: on-call request answered; nothing else open for this session.

## Session 2026-12-08T07:17Z (cluster-audit-32193371-1)
On call: research/ONCALL/audit.md at 28f18266cd asks for a review of BDC_MEM_XBLOCK (default on since 2d1b88e2a7) and
BDC_STORE_LOOPTOKEN_MC=1 before their board items. Lock was cluster-audit-31478491-1 (this wrapper's previous job): taken.
Usage: audit 0.4 points this week (plan 67 %).
### progress 07:3x
- T259 method: own kernels (audit/t259/kernels.py, 17 hand-written shapes + fuzz.py random structured kernels), Dynamatic
  frontend + force-mc (deps kept) in a scratch worktree of 28f18266cd, emission in the flow's exact form (auto.py, BDC_AUTO=1
  + flow v24's BDC_ switches incl. BDC_STORE_LOOPTOKEN_MC=1), memtb's bench copied as audit/t259/mtb.py with a dump of
  every result and every word read back, verdict by the audit's own oracle (gen.py: own gcc driver; cmp.py).
- Hand shapes (exit RAW, zero-trip, diamond, two controllers per block, break, empty loop, nested, kmp-like, while,
  WAW, 3 MC kernels): 180 / 180 runs right (X and NEGJ x 6 modes). NEGJ passes because a join block's mux select
  (control_merge index) waits for the per-block store join.
- **Ask 4 answered: two shapes where ONLY the token orders**: au_dw (do-while: its exit block has one predecessor, the
  exit load's address comes through the data cond_br) and au_it (an if-then block loading what its predecessor block just
  stored): NEGJ and NEG give wrong values in all 6 modes (5 / 70 and 34 / 90 words), X right in all 6.
- Fuzz 1-60: 56 fixtures, 51 emit, 102 / 102 runs right (plain + jitter 1), no timeout; 3 refused by token_floor's walk
  check on token structures (fz24 / 43 / 49), 2 for other reasons.
### progress 08:0x
- Fuzz (fuzz.py seeds 1-300): 285 kernels with fixtures, 195 thread a token; default build 687 runs right, 0 wrong,
  0 timeouts; NEGJ wrong on 13 random kernels (only the token orders there). token_floor refuses ~27 on walks through
  token muxes / steers (e.g. fz101: a loop with a break holding no access of the threaded array): safe, a coverage limit.
- MIRS (audit/t259/mirs.py, own static check of the 12-07 class over bdc's emitted graph, polarity-aware): with the
  handoff links removed (MIRS_NOHANDOFF=1) it flags exactly research's 8 FA0 deadlocks of the 24 force-mc tests and none
  of the other 16; current code 0 hits on all 24 and on the own kernels so far. NH arm (emit_nh.py) sims: deadlocks on
  au_br, fz63, fz171, fz184, fz237, fz263, each with a MIRS hit; hits without a sim deadlock (fz113, ...) traced on a VCD:
  fz113's path needs the false side of if ((j1 & 1) == 0) on the first iteration (j1 = 0) -- value-infeasible, the
  check is conservative.
- Forks (T258 tools on 30 own syntheses): no new kind in the xblock / MC wiring (C-elements, latch-vs-data, the tree's
  payload mux); rule J's arb_fork.py finds the tree's arbiters by name.
- MC: au_mc / au_mc2 / au_mc3 right in all modes; MC=1 changes all three emissions (MC=0 keeps the per-block join);
  store-late negative control (BDC_STORE_NOJOIN=1, RAM 200 arcs) fails on au_mc3 (12 late), not on au_mc / au_mc2.
### final 08:1x
- Final counts (supersede 08:0x's): 300 random kernels, 288 through the frontend, 249 emit, 198 thread a token. Default
  build 696 / 696 runs right on the 249 (551 on the 198), 0 timeouts; 17 hand shapes 105 / 105. 3 kernels (fz177 / 193 /
  195) had been emitted but never simulated (their batch stopped before the bench): run now, all 21 runs right.
- Refusals: 39 random kernels (25 token_floor walks, 9 "a store and a result no call bounds", 5 "a store chained before a
  load on an arbitrated port"); all 39 refused with BDC_MEM_XBLOCK=0 too (res/refused_xblock_off.txt): no coverage lost.
- MIRS sweep done: current code 0 hits on 282 checkable fixtures (16 research incl. kmp, 266 own). NH: MIRS hits 17
  (research's 8 + own 9); NH sims (212 token kernels x plain / j1) deadlock on 6, all among the hits; over-reports fz113
  (traced, value-infeasible), fz149, fz195 (sims pass, not traced).
- Correction: the store-late control fails on au_mc3 with 5 late stores (not 12).
- REPORT: section "ON CALL 2026-12-08" + 4 CONFIRMED / UNVERIFIED rows (T259) at the top of that table; no REFUTED /
  OVERSTATED. Fixed that table's header (the separator line had been below the T258 row).
- STATE OF PLAY (08:1x UTC, 2026-12-08): on-call request (research/ONCALL/audit.md at 28f18266cd) answered in
  audit/REPORT.md; nothing else open for this session. Scratch only in /tmp/bot (rs, rs0, t258, t259), not committed.

## Session 2026-12-11T12:22Z (cluster-audit-32625877-1)
On call: research/ONCALL/audit.md at 5e11f17294 asks for an audit of flow v27 (19e37d233d): bd_link_ctl on bd_c2n_split
(hold loop on O5, q on O6) and the rule-tool port that reads the pair as its bd_c2n (tighten parse_sdf /
canon_routed_cells, skew, corner_audit, race_find, ce_return). Four questions: silent misses, the fold's direction, the
cell, the evidence. Lock was cluster-audit-32193371-1 (this wrapper's previous job): taken. Lean not needed.
### progress 12:3x
- Method: worktrees of 19e37d233d (v27) and 74e947896a (v26 code); toolchain.sh ok on npnr_a18 8eb763d9512916cd. Own
  local flow runs (suite_v27.sh's env + suite_x4.sh, both arms): collatz s2 and dot2 s1. Own SDF reader
  (audit/t260/sdf_split.py). Fold-delay mutation arms (tighten with the folded arc +5000 / 0 / no lag / fold off) on
  saved v27 routes, corner_audit's rule step re-run on each. Farm: suite_v27 vs suite_v26 rows, same tasks.
- First finding (farm, own reading): the flow's search phase (auto_size.sh search_phase, AUTO_SEARCH default 1) runs
  research/tools/eventgraph/search.py, which imports whatif.G; whatif's node_of() falls back to the link C-element's
  cell name `<link>.ctl.u.u` (no $LUT6) and search.py skips a ValueError silently. collatz s1-s3: v26 "70 candidates,
  55 modelled", v27 "70 candidates, 54 modelled" on all three seeds. Cause of the lost candidate being traced locally.
### progress 13:0x
- Silent miss CONFIRMED and traced (own run): search.py --all-sites -> whatif.G.stage() -> node_of(ack). For a link whose
  ack_in net has no name of its own (DACK 0), node_of falls back to the C-element's cell name `<link>.ctl.u.u` /
  `.many.stage[0].u.ctl.u.u`; on v27 the event graph's node cell is `...ctl.u.u$LUT6` (and a new `...ctl.u.h` node on
  `$LUT5`), so the lookup is empty, ValueError, and search.py skips it silently. Own collatz s2 graphs: v26 55/70
  modelled, v27 54/70; the lost one is `stage:n_falseResult_7_u_req:n_falseResult_7_u_ack:1:0` (depth+1 on
  ulink_n_falseResult_7). With the lookup stripping `$LUT6` (scratch copy only) v27 models 55 again.
  Farm (farm_diff.py, 36 tasks so far): v27 models exactly one fewer on 28 tasks (collatz, collatz64, digitsum, fill,
  fold64, gather, if_convert, lfsrfind, memsum, mul_example). v26 CHOSE such an edit on horner s2-s4 (n64__0 depth+1):
  local horner s2 both arms running to see whether v27 loses it.
- Fold mutation (tighten with the folded arc's delay +5000 / 0 / lag 0): all 23 outputs of corner_audit's rule step
  (tighten.log, skew.log, verify, report, lines, sizes, negatives, arb_fork, merge) byte-identical on collatz s2 and dot2 s1
  v27 routes; the arc is exercised (222 -> 5222 -> 0 ps on ulink_n51). Fold off: tighten raises "combinational cycle with
  no storage" (loud, not silent). So no rule in that step reads the loop's DELAY, only its existence.
- ce_return's convention (both halves start at 0): own SDF reader on 108 pairs: under-reads the loop by <= 6 ps at
  FAST_MIN (the gate's corner; median 3), 26-38 ps at SLOW_MAX (O5 IOPATH 150-152 vs O6 124 there).
- Cell: own FASM decode (fasm_split.py) on the dot2 v27 bitstream: 39 / 39 pairs give C(a,~b) with rst on both O6 and
  O5, one site, same pin map, h read only by its own two pins; a flipped INIT bit in either half is caught.
- No-op: the port on a bd_c2n route (own dot2 v26 final): corner_audit step and ceret_gate byte-identical; ce_return
  differs in one census line (self-feedback LUTs 473 -> 839: latch O5 halves now counted), analysed set the same.
  v26 code on the split route: tighten raises; ce_return n_ce 38 instead of 77 (silent there; ported).
### progress 13:3x
- horner s2, own flows both arms (same seed, env): v26 searched 32 / 110 modelled and chose n54__0 + depth+1 n64__0
  (as the farm's v26); v27 31 / 110 and chose n54__0 only. The candidate v27 LOSES is depth+1 on ulink_n_trueResult_32
  ("net n_trueResult_32_u_ack: graph nodes {}"), not n64__0, which v27 still models (its graph predicts no gain after
  n54__0). With the lookup fixed, v27's horner choice is unchanged. So the miss is real on every kernel checked but has
  not yet been shown to change a choice.
- v26 / v26b chose link-depth edits (the kind that can be lost) on 18 tasks: horner s2-4, mul_example, nested_loop,
  quadrec s4, share_test_2, twoloops, vector_rescale. Own v27 flows started for nested_loop s1, quadrec s4,
  share_test_2 s2, twoloops s1, vector_rescale s1 to see whether the lost candidate is ever one of those.
- The local collatz / dot2 / horner flows were stopped once their graphs were saved (not needed further).
### final 14:4x
- Own v27 flows (nested_loop s1, quadrec s4, share_test_2 s2, twoloops s1, vector_rescale s1) to their search: the
  candidate v27 loses is again depth+1 on the loop steer's result link (n_trueResult_13 / _44 / _8 / _66 / _8). On all 7
  own v27 graphs the search with the lookup fixed chooses exactly what HEAD chooses (res/search_choice_head_vs_fixed.txt).
  Every link-depth edit v26 / v26b chose is on another link and still modelled. Farm (127 tasks): -1 on 94, -2 on 7.
- REPORT: section "ON CALL 2026-12-11" (T260) at the top. Rows:
  - REFUTED: "whatif.py not in the flow". The search phase drops one candidate per kernel silently; no choice changed
    on what was checked; fix the node_of fallback.
  - OVERSTATED (minor): ce_return's "time 0 for both: conservative". Short by <= 6 ps at FAST_MIN, 26-38 ps at SLOW_MAX.
  - 4 CONFIRMED: the cell in the bitstream; the no-op on bd_c2n routes; the fold (moot: no rule reads its delay); the
    evidence and the flow numbers (farm task 42).
- STATE OF PLAY (14:4x UTC, 2026-12-11): on-call request (research/ONCALL/audit.md at 5e11f17294) answered in
  audit/REPORT.md; nothing else open. Scratch only in /tmp/bot (a27, worktrees rs27 / w2* / mut / v26code), not committed.

## Session 2026-12-11T14:40Z (cluster-audit-32634556-1)
On call, follow-up: research/ONCALL/audit.md at 833e648908 adds "T260's first finding is fixed at ae8d32e5fa ... Review
the fix like the rest of the port" (whatif.G.__init__ renames a `.ctl.u.u$LUT6` node cell to `.ctl.u.u`;
test_whatif_split.py). The previous session (32625877) answered at 5e11f17294 and did not review the fix. Lock was
cluster-audit-32625877-1 (this wrapper's previous job): taken. Lean not needed.
### progress 15:0x
- Worktrees: rs27 = 19e37d233d (v27, no fix), rsfix = research HEAD 1bfe2fd89d (= ae8d32e5fa's whatif; the only flow-code
  difference from 19e37d233d is whatif.py's 5 lines). toolchain.sh ok (npnr_a18 8eb763d9512916cd).
- Research's test_whatif_split.py: passes on HEAD, fails (1 failure) with 19e37d233d's whatif: reproduced. It builds its
  v27 graphs by renaming committed bd_c2n graphs and adding arc-less h nodes, so it cannot see a real v27 graph's h arcs.
- Static read: in the flow only search.py imports whatif (protocol.py / sizewhatif.py are not called by any flow script);
  with --all-sites every candidate is a `stage:` edit (G.stage -> node_of), so the fold acts in the flow only through
  node_of's DACK-0 fallback. depth() / deco() / stage_cells() also match the renamed name but are not on the flow's path.
- Own v27 routes running (HEAD code = the fix, runflow.sh): collatz s2, horner s2, branchloop s1 (farm -2), image_resize
  s1 (farm -2), mul_example s3 (farm 7/34 vs v26 24/34), digitdiv s2, to search each real v27 graph with and without the fix.
### final 15:4x
- Own v27 routes (HEAD code) reached their graphs; route hashes equal the farm's suite_v27 tasks (collatz s2 b6e3b17f,
  horner s2 07c3003b, branchloop s1 f7c335e3, image_resize s1 b18c6566, mul_example s3 fdc43954, digitdiv s2 7234bb2b;
  image_resize / digitdiv graphs saved before the trim). Each graph through fixcheck_one.py with 19e37d233d's whatif,
  research's fix and the audit's own minimal fix (node_of fallback strips $LUT6): fix modelled = v26's farm count on 5
  (55/70, 32/110, 18/91, 18/125, 19/39); mul_example s3 7/34 under all three (the farm's -17 is a graph difference, not
  the miss). Only the `graph nodes {}` candidates change; search choice / ENV unchanged on all six; fix == own fix
  candidate for candidate. h ($LUT5) nodes: sinks in every real graph (arcs in only). Recovered candidates predict no
  gain. Research's test catches two own mutations (fold both halves; fold h instead of q).
- REPORT: section "ON CALL 2026-12-11, follow-up" (T260b) at the top + a CONFIRMED row; the T260 REFUTED row's note
  points to it. No REFUTED / OVERSTATED. Local flows stopped once graphs were saved.
- STATE OF PLAY (15:4x UTC, 2026-12-11): on-call request (research/ONCALL/audit.md at 833e648908, the fix review)
  answered in audit/REPORT.md; nothing else open. Scratch only in /tmp/bot (rs27, rsfix, w1-6, runs1-6, snap, fc).

## Session 2026-12-11T22:22Z (cluster-audit-32684717-1)
On call: research/ONCALL/audit.md at 0d908a6c02 asks for an audit of flow v28 before BOARD-QUEUE item 73: (1) the stride
fold can only propose; (2) the fold's math, dropped arcs, test_fold_stride's negative control; (3) dot2's folds 5-9 %
below measured P; (4) ce_return's twin timing (926ee6fbc7, my T260 OVERSTATED row); (5) share_test_1 s1's slow-point
FAIL read as gsplit's (whole netlist PASS). Lock was cluster-audit-32634556-1 (this wrapper's previous job): taken.
Lean not needed. Job ends 2026-12-12T22:20Z.
### progress 22:4x
- Worktrees: w28 = research HEAD 0d908a6c02 (flow code = 1edae174e0's: no diff under research/tools, bdc, cells);
  wsc = 1edae174e0 (sc_v28s1's commit). toolchain.sh ok (npnr_a18 8eb763d9512916cd).
- Started (local, own runners audit/t261/runflow28.sh = fold_v28a.sh's env + suite_x4.sh, graphs snapshotted while the
  flow runs): dot2 s1, dot2 s2, fir s3, sumi3_mem s2, branchloop s1, xorshift s1 (x4). And sc_v28s1 task 28
  (share_test_1 s1, spec sdf 6d17e485) through splitcorner at 1edae174e0 (audit/t261/runsc.sh).
### progress 22:5x
- Q2 (own tools: audit/t261/mcr_own.py = bisection + vectorised Bellman-Ford cycle ratio, not maxplus.py;
  foldcheck.py = fold_stride.fold vs the audit's own fold from its docstring, plus a variant that KEEPS o' < 0 arcs).
  Fixtures fold_memsum_1 / fold_fir_1: own fold identical to theirs (nodes, arcs, weights, phases); lam_f = lam_S / S
  exactly (21241.5, 29924.5); 0 dropped. Farm (base_vs_P.py, suite_v27 search base = the unfolded graph's period):
  the fold = lam_S / S on 24 of 24 non-branchloop stride > 1 tasks incl. dot2 s1/s2/s4 (40914/2, 38928/2, 36416/2) and
  the 2 drop tasks; branchloop +13-16 % (max weights mixing copies; the docstring's upper bound).
- maxplus.mcr normalizes negative offsets itself (maxplus.normalize): the fold's dropping of o' < 0 arcs is not needed.
- Mutation of fold_stride.py vs research's test_fold_stride.py: 7 of 12 mutants caught; survivors: min weight instead
  of max, phases unshifted, representative = largest k, drop o' >= 2 arcs (and M0). On both fixtures each surviving
  mutant gives a byte-identical search.txt (equivalent there): the test checks the period, not the weights or phases.
- Q5: own oracle (share1_oracle.py, from the C and the vector file): odata ff0c25b4 = research's. gen_bench's
  hold_fallback = S_WAIT_RES saw the async o_req edge latch but no synchronised o_req level for 255 cycles; gsplit's
  7043 cycles = the whole netlist's 6788 + 255 exactly.
- Q4 (static): ce_return analyses only the hold half ($LUT5, O5); the q half ($LUT6) has no self-feedback, so it is
  not a C-element there. The q half's own race (a return reaching pin p' before h reaches the h pin, O6-referred) is
  read through O5 IOPATHs: short by max(0, lag[p'] - lag[h]) per pin. Measuring on v28 routes.
- Running: 6 local flows (dot2 s2 it 0 sdf 7342d8f0 and sumi3_mem s2 f61aa1b5 = the farm's), share_test_1 s1 corner
  rebuild (the first try lacked build/frontend), rebuild queue of 5 v28 specs (iterative_sqrt s3 and loop_path s2 =
  suite_v27's +7 guarded routes; memsum / dot2 / xorshift s1 = item 73's searched routes).
### progress 23:0x
- Q5: local sc_v28s1 task 28 (1edae174e0): rebuild OK sdf 6d17e485, trimmed fasm edb6a80f (= the spec's); slow FAIL
  0/1 cycles 14094 hold_fallback, fast PASS 1/1: the farm's row. gsplit at the point: 1 harness flop pin fails setup
  (-78 ps) -> 71 cells kept at gate level. Own runs started (audit/t261/q5_run.sh: same compile / plusargs as
  bench_gate.sh plus the audit's own VCD of core_o_req n6493, the level sync n3084 / n2173, the edge-latch sync n1905 /
  n1449, bench_o_ack, st): gsplit 12 ns, whole 12 ns, whole 24 ns.
- Q3: dot2 s1 / s2 untrimmed graphs (own flows): eventgraph's own CHECK period equal FAIL, cycle equal to trace.py's
  FAIL; stats binding_from_aperiodic 10 / 20 (enabling pins at slack 0 from aperiodic nets -- eventgraph's docstring
  calls that an error); trace.py's cycle runs through uaddi0 / uandi0 delay chains and ucond_br5, absent from the
  graph. Fold = lam_S / S exactly on both (own solver, own fold identical). So the optimism is the unfolded graph's.
- Q4 (rebuilt v28 specs, board_rebuild.sh OK at the spec sdf; xray.sdf by xray_delay.py as lane2.sh; pre-fix
  ce_return (926ee6fbc7^) reproduces the farm's CERET_GATE +7 on both): iterative_sqrt s3 (suite_v27 t83's shipped
  route) HEAD +4, loop_path s2 (t90's) HEAD +2 guarded -- research's ">= +2" holds. But the q half's own race
  (q4_qhalf.py: ce_return's analyse() for the return arrivals, own SDF parse for the O6 IOPATHs, 0 mismatches with
  ce_return's): -1 and -3 guarded at the gate's worst cell / pin (A5: lag 3-4 ps; h pin: lag -2). Below the gate's 0
  on 2 shipped routes in v28's specs (raw +186 / +196). share_test_1 s1 (item 73): +187 hold half, +193 q half.
  Farm scan: only 3 builds in suite_v27 + fold_v28a within 12 ps guarded (t83 it 0, t90 it 1, t138 it 0 not shipped).
### progress 23:5x
- Q2 done on real graphs (own flows at HEAD; foldcheck.py): own fold identical to theirs on all 8 graphs (2 fixtures,
  dot2 s1 / s2, branchloop s1, xorshift u4 s1 (S = 3), sumi3_mem s2, fir s3). lam_f = lam_S / S on all but branchloop
  (1.152: max-weight mixing, unfolded CHECK PASS). Drops: sumi3_mem s2 and fir s3 each drop the same pair, the memory
  controller's g1 -> m_addr[1] (R and F), offset 0, slack 0 (a binding arc of the trace), both nets with their full 2
  copies: m_addr's phase rank wraps against g1's (k 1 -> 0, o' = -1). Kept (maxplus normalizes negative offsets):
  period unchanged and search.txt byte-identical on both (choices = the farm's). Local routes = the farm's (branchloop
  s1 f7c335e3, dot2 s2 7342d8f0 shipping it 0 "P not lower", dot2 s1 29ff732a shipping the searched route).
- Q4: item 73's routes far from the gate either way (hold / q half guarded): memsum s1 +193 / +191, dot2 s1 +226 /
  +228, share_test_1 s1 +195 / +193 (gate +187 on a control-merge arbiter).
- Q5 (own VCDs): gsplit at 12 ns -- bench_o_ack (n2009) rises at 338.49 us, ONE cycle after the FSM enters S_WAIT_RES
  (st = 4), and stays high until the fallback capture (422.96 us): unreachable in gen_bench's RTL (bench_o_ack is set
  only with st <= S_ACK). o_ack_pl = bench_o_ack & o_req_pl, so the kernel's o_req (rise 419.836 us) is acknowledged
  1.5 ns later and falls after 7.6 ns; the level sync shows one cycle of o_req_s, the edge-latch sync rises one cycle
  later, the level is gone -> 255-cycle timeout -> hold_fallback (7043 = 6788 + 255). Whole netlist at 24 ns:
  bench_o_ack 0 through S_WAIT_RES, o_req held 84.7 ns until the capture's ack, mism_st 2. Kernel latency (core_i_ack
  rise -> core_o_req rise) 81 395 744 ps in BOTH runs, to the ps. Whole 12 ns and 24 ns BENCHRES = research's (6788 /
  3396 cycles, odata ff0c25b4 = own oracle, mism_st 2).
- Running: negative control (whole netlist 24 ns, a 3 ns o_req pulse then the level held low until capture,
  q5_neg_force.v); splitcorner slow point on memsum s1 / dot2 s1 (to re-judge item 73's gsplit slow PASSes on the
  whole netlist).
### final 00:3x (2026-12-12)
- Q5 negative control (whole netlist 24 ns, q5_neg_force.v: a 3 ns o_req pulse, then low until the bench acks):
  mism_st 6, latmax 3649, verdict FAIL "o_req transient (hold_fallback)" -- the whole-netlist bench CAN fail on this
  condition, so its PASS at 12 / 24 ns is a real pass. The runt monitor did not flag the 3 ns pulse (thresholds 150 /
  500 / 1000 ps): only the hold_fallback path caught it.
- Item 73's gsplit slow PASSes re-judged on the whole netlist (x1.0, own q5_run.sh): memsum s1 PASS 5/5 (586 cycles),
  dot2 s1 PASS 8/8 (1178 cycles), both equal to gsplit at 12 ns and PASS at 24 ns. The other sc_v28s1 slow PASSes:
  not re-judged, UNVERIFIED as whole-netlist passes. The "slow FAIL = gsplit's" reading is one-sided (only FAILs get
  re-judged); recommended: judge the slow point on the whole netlist at 24 ns, or flag RTL-unreachable bench states.
- Answered in REPORT.md: section "ON CALL 2026-12-11/12: flow v28 before BOARD-QUEUE item 73 (T261)" at the top;
  OVERSTATED (minor) row for 926ee6fbc7 (q half -1 / -3 guarded on iterative_sqrt s3 / loop_path s2, not item 73's
  routes); CONFIRMED rows for Q1 (fold only proposes), Q2 (fold math, with corrections), Q3 (dot2's optimism is the
  unfolded graph's), Q5 (share_test_1 s1 gsplit FAIL), UNVERIFIED for the remaining gsplit slow PASSes.
### STATE OF PLAY (T261, 2026-12-12T00:3xZ)
- On-call request research/ONCALL/audit.md at 0d908a6c02: ANSWERED (all 5 checks). Nothing open.
- Verdict for item 73: no blocker. memsum / dot2 / share_test_1 s1 clear the ce_return gate on both halves by >= +187
  guarded; share_test_1 s1's slow FAIL is the harness's; memsum / dot2 s1 slow PASSes hold on the whole netlist.
- For research (not item 73): ce_return should also time the q half (min of the two halves); keep the fold's
  dropped arcs (o' < 0 normalizes); state that the dot2 graphs fail eventgraph's CHECK; test_fold_stride's negative
  control perturbs inputs, not code (5 of 12 code mutants survive, equivalent on the fixtures).
- Scratch only in /tmp/bot (worktrees, flows, VCDs); no background jobs left. Session ends after this push.

## Session 2026-12-13T04:23Z (cluster-audit-32872683-1)
On call: research/ONCALL/audit.md at c27d149049 asks for an audit of BDC_TRIP_FUSE (48ddba26dc emit.py knobs +
test_cast_fusion.py; b8e47a3f7d deadlock fix `_same_firing_succ` / `_fusion_deadlocks` / `_ring_merge` fork split +
test_trip_fusion.py) before a board item and flow v29: (1) deadlock completeness, (2) cast fusion + its negative control,
(3) the exit steers' rule-E rows on sqrtsub s1 (real mis-steer or pessimism), (4) anything else new to silicon. Lock was
cluster-audit-32872683-1 (this job's own id, written by the wrapper at 04:04): taken. Lean not needed. Job ends
2026-12-14T04:17Z.
### progress 04:3x (heading corrected: was "05:0x")
- Method (Q1 / Q2): own kernels through research HEAD c27d149049's frontend (x2 / predicated K = 4 forms; force-mc
  fixtures where Dynamatic would place an LSQ, so bdc's own token orders the accesses), emission in the flow's exact form
  (auto.py, BDC_AUTO=1 + tripfuse_a.sh's BDC_ env), RTL by T259's mtb.py (memtb's bench), verdict by the audit's own gcc
  oracle (cmp.py). Arms: BASE (BDC_TRIP_FUSE=0), TF (=1), NEG (TF + BDC_TRIP_FUSE_NEGCTL=1). audit/t262/.
- **Research's memory RTL bench hangs at HEAD on every memory kernel, without the arm** (memsum, flow v28 env, all
  BDC_ variants tried): out0 right, a_end never comes. Bisected to flow v27's bd_c2n_split (bd_link_ctl): HEAD's emission
  passes with 28f18266cd's cells or with bd_link_ctl back on bd_c2n. VCD: the memory's start link (uhold, req_in =
  the bench's n_arg2_req) -- memtb lowers req in the same timestep it sees ack (zero-delay bench), q (O6) rises at
  124 ps, h (O5) would at 152: req falls first, the C-element loses its state (a 124 ps runt on q). A BENCH artifact
  (the board's bench is clocked), but memtb has been blind since 2026-12-11. Own fix: mtb.py --resp-ps (bench lowers req
  N ps after ack); memsum PASS 5/5 at 150 / 500 / 1000 ps, TIMEOUT at 0. All audit runs use 1000.
- Hand shapes (tfh_*: store then load in one trip, load address from the trip, data-dependent exit with memory, 2
  arrays, casts at the exit test, 64-bit collatz, select-heavy narrowing): TF 8 / 8 that emit PASS, no hang; BASE all
  PASS; NEG FAILS on all 8 (the negative control acts on memory kernels' index casts too).
- **tfh_cast: TF refuses to emit** (_fusion_deadlocks: addi23 -> fork26 -> cmpi9 in one region). Cause traced: the
  union-find caps a region by weight (casts weigh 0) and grew it to 80 members (64 weighted); _ring_merge caps by
  member COUNT (80 > 64), skips the fork split, the check refuses. Safe (no hang), but a kernel BASE builds and runs
  right cannot be built under the arm / flow v29.
### progress 04:5x (heading corrected: was "05:4x")
- **Q1, a real hang the check misses (tf7, force-mc fixture):** BASE PASS 10 / 10, TF TIMEOUT at call 0. Traced in the
  arm's Verilog: the 16-member fused region uaddi6 reads load3's data (e3 = n_dataResult_5) and makes store2's data
  (n39); uload3's c_req is umem_controller1_tok2 = store2's completion (bdc's program-order chain store0 > load1 >
  store2 > load3 on the arbitrated port). Region waits for load3, load3 for store2, store2 for the region.
  _fusion_deadlocks cannot see it: _same_firing_succ cuts controller -> load edges, and the chain is bdc's own wiring,
  not an MLIR edge. Second instance tf49 (fmc, TF TIMEOUT, BASE PASS). Flow domain: of 111 plain fixtures only fill has
  an MC with Dynamatic deps (store -> store only), so today's flow kernels do not hit it; force-mc / LSQ-less kernels do.
- Fuzz (fuzz2.py, 300 kernels, 293 through the frontend; 7 killed in dynamatic-opt): running. So far TF refuses 7 that
  BASE emits (_fusion_deadlocks; tf5 / 19 / 20 / 46 / 47 / 68 / 72), the same "fork left whole" message as tfh_cast.
  Pre-existing (not the arm): tf28 fmc BASE TIMEOUT at call 2, TF PASS. Harness mismatch (not the arm): tf13 / 31 / 61
  (the frontend dropped their unused arrays; my vec still has them), both arms.
- **Q3:** rebuilt the arm's sqrtsub s1 route byte for byte with research's board_rebuild.sh (sdf 5c044b31; the in-place
  sizer's rounds saved: r1 = the round research read). Round 1's rule reproduced exactly (E ucond_br7 -4035, req 9706
  ps 4 x, sel 11812 ps 1 x; br6 / br8 / br9 the same kind). skew.py's request path (own debug copy printing req_path):
  launch n10's latch -> uori2's logic -> n77 latch -> THE STEER'S OWN SELECT PIN -> its own output (req1 / req0) ->
  downstream (ucontrol_merge1's arbiter / the false-result link) -> the steer's ack -> its data link's controller
  (rlink / n72 / n73 / n74 folink) -> that link's line -> the steer's join -> the steer's own request pin. A lap through
  the gate being checked: it exists only after the steer has fired, and the transition it times is the request's
  return-to-zero, which cannot mis-steer.
- GLS (own monitor audit/t262/q3/steer_mon.v on the bits-decoded netlist, bench_gate.sh env, SLOW_MAX, 7 calls up to
  256 trips): shipped route right on all 7 (own oracle = vec.exp 13 / 13); at br7 the padded control request is the
  join's last input every time (select stable >= 78 ns); at br6 / 8 / 9 the select's OWN request (n77) is last in 144 /
  153 rises, select stable >= 1.6 ns; exit bit settles >= 5.7 ns before the region's request; no select change while a
  join is high. Running: E2 (the four pads collapsed to round-1 length in the SDF), E3 (the region's own line
  collapsed), E4 (both).
### progress 05:1x
- **tf49 traced: the same hole through the store's ADDRESS** (tf7's went through its data). Region ucmpi2 (27 members)
  reads uload1's data (e5) and makes ustore0's address (ucmpi2_zdata[2:0] -> n35). uload1's c_req is ustore0's completion
  token (program order store0 > load1). So the region waits for the load, the load for the store, the store for the region.
  BASE PASS 10 / 10.
- **Q3 settled on the rule's own numbers.** Own debug copy of skew.py (audit/t262/q3/skew_dbg.py, DBGL=<gate> prints
  every launch's row, flagged lap = the request walk passes through the checked gate) on round 1's and round 3's soak.sdf
  (res/skewE_launches_r1/r3.txt).
  - Each steer has 4 launches. The two at n10's latch are laps; they make the binding rows (raw -2106 .. -3266 in r1).
  - The non-lap launch, the select's own link C node (ulink_n77_folink.ctl), is positive in round 1 before any pad:
    raw +789 / +1009 / +984 / +560 (br6 / 7 / 8 / 9); guarded +589 / +768 / +722 / +304 at the flow log's 0.9 / 1.1.
  - The pads moved only the laps (r3: n10 rows +6415 .. +51215 raw); the n77 rows are the same numbers in r1 and r3.
- Why a lap through the checked steer cannot carry the first race: bd_steer is a LUT6_2 with req0 = req & ~s and
  req1 = req & s. A change on s reaches an output only while req is high, and that is the violation itself. So the first
  violation can't come through that arc. (bd_join is a bd_ctree C-element. The flow's links are the simple Muller
  bd_link: c = C(req_in, ~ack_out), latch enable c, req_out = rdly(c).)
- **GLS control E4 (pads AND the region's line collapsed): FAILS as a real race should.**
  - In call 1's first iteration all four joins rise at 4243.3-4244.0 ns. The exit bit then flips to 1 at 4247.8 ns while
    every join is high: STEERMON RISK at br6-9.
  - Then HANG with odata x on every call that iterates (5 of 7). Calls n = 0 / 0xffffffff, which do not iterate, PASS.
  - So the monitor sees a mis-steer, and the bench catches it. The cause is the region's own matched line (rule A at
    uori2), not the request paths the E rows time.
- E2 (only the four lap pads collapsed): PASS 7/7, cycles 740 vs 3156 shipped, no RISK, select stable >= 1956 ps at every
  join rise. Running: E2 at worst / draw:1 / draw:2 / min.
- **Refusals: the earlier "weighted cap fixes only tfh_cast" was wrong.** The re-emit job was killed after tfh_cast; the
  other emit logs in t262c/fix were stale, from an older run.
  - Under the patch, tf68 emits (refuse_diag.py: _absorb_forks unites addi and cmpi into 83 members / weight 64; the
    ring merge then skips the split by count).
  - fix_run.sh is re-running all 21 self-wait refusals under the patch (emit + RTL TF / j1 / NEG).
- Fuzz at ~125 / 300 seeds (tally.py). So far: TF vs BASE, 99 both PASS; 14 + 2 TF refused (self-wait); 2 TF hang
  (tf7, tf49). Not the arm: tf28 BASE hang, tf95 the same wrong value in both arms.
### progress 05:2x
- E2 (only the lap pads collapsed) at worst / draw:1 / draw:2 / min: PASS 7 / 7, RISK 0, select stable >= 1056 / 1098 / 965 /
  726 ps (res/gls_mon_e2_*). At worst the region's request rises only 98 ps after the exit bit settles (its own line, the
  same in the shipped route); 5723 ps at max.
- Q2's rtl_check question: research's own case rerun with RTL_TBATCH=20000 gives `collatz rtl FAIL 9/17` in 82 s (8 calls
  HANG at 1665 clocks; res/rtl_check_collatz_negctl_tbatch20us.txt). Each hung 20 us batch costs about 9 s of wall time,
  so it is a livelock, not a deadlock (a dead DUT would cost ms). At the default 400 us per hung call, research's timeout
  killed vvp before its verdict.
- Q1 extras: lazy_fork appears only in LSQ forms (bdc refuses those). Fused regions stay in one basic block: 0 of the
  2899 multi-member regions in all TF emissions spans two (region_bbs.py).
- tf95 (both arms, the same wrong word): the kernel has signed overflow (UBSan); clang -O2 gives the RTL's 0000e119 and
  the oracle's gcc -fwrapv gives 012f10b4. An oracle artifact of fuzz2.py, not bdc.
- Refusals under the weighted-cap scratch patch: tf111 / 120 / 122 / 144 now emit and PASS (plain + j1; NEG FAILS).
  - tf100 / 140 / 141 / 142 / 143 / 153 still refuse, by other paths (refuse_diag.py): tf140, the ring merge unites
    and leaves the fork; tf142, _absorb_forks reaches 83 members / weight 53 and the split is still skipped; tf100, two
    regions wait on each other (R -> fork absorbed into R2 -> R2's addi -> R).
  - Those refusals are correct (a real same-firing cycle); the merges just do not check before merging.
- An audit pkill (pattern too wide) stopped fuzz_run.sh's phase-1 xargs at about tf154. fuzz_resume.sh runs the 434
  missing jobs.
### progress 05:3x
- **Incidental, pre-existing (v28, not the arm): bdc emits an undriven channel for an op whose operands are all
  constants.**
  - BASE hangs on 6 fuzz fixtures (tf86 / 106 / 125 / 142 / 153 x2 plain, tf28 force-mc). out0's request goes x; the
    hang is the same under jitter seeds 1 and 2 and with a 5 us bench response; TF passes 4 of the 6.
  - Traced on tf86 (VCD): the frontend's x2 form keeps `%432 = andi %430, %431` with both operands constants (false /
    true, on different control tokens). compute_fusion folds both and absorbs both constant nodes.
  - Its safety net (emit.py ~1284, "Expected to never trigger on a real kernel (the frontend already constant-folds
    const-op-const ...)") then un-folds one constant back into a live channel. Its producer was absorbed and is never
    emitted, so n430_req is never driven (z from t=0). At reset release (92208 ns) the region's join goes x, and so does
    out0's request.
  - The same in all 6: each BASE netlist has request nets used once only (a port connection, no driver). None of the
    other 544 emitted netlists has one.
  - Exposure: constconst.py finds such ops in 23 frontend outputs, all the audit's random kernels; 0 in research/data's
    213 .mlir and in research's own frontend builds. A kernel that hits it hangs (visible), never answers wrong.
  - (res/basehang_tf86_undriven.txt)
### STATE OF PLAY (T262, 2026-12-13T06:1xZ)
- On-call request (research/ONCALL/audit.md at c27d149049, BDC_TRIP_FUSE) ANSWERED in REPORT.md, section "ON CALL
  2026-12-13: BDC_TRIP_FUSE ..." and 4 rows at the top of REFUTED / OVERSTATED:
  - Q1 REFUTED: the memory program-order chain hole; tf7 / tf49 traced, tf203 / tf227 the same shape.
  - Fork split OVERSTATED: refusals, with the count-vs-weight cap as one mechanism.
  - Q3 rule-E rows OVERSTATED as pessimism: laps; GLS E2 passes at 5 corners, the E4 control mis-steers.
  - Incidental REFUTED: the safety net emits an undriven channel (9 BASE hangs).
  - Q2 casts CONFIRMED.
- 06:5x: the campaign is complete for BASE and TF on all 441 fixtures, and fix_run is done; REPORT counts updated.
  - TF on the 273 fixtures v28 runs right: 224 PASS, 44 refused, 4 hang (tf7 / 49 / 203 / 227).
  - Jitter: 208 / 208 PASS. NEG: 62 / 62 fail.
  - No new TF-only hang or wrong value after 06:1x.
  - A few long NEG / jitter reruns were still going; they add only NEG and jitter counts.
- Not done / UNVERIFIED: collatz / countloop / share_test_2's rule-E rows; tf203 / tf227's chain order; whether vvp's
  buffering also lost research's BENCHRES lines.
- Scratch trees (not committed): /tmp/bot/rsfix (weighted-cap patch), /tmp/bot/t262rb (the sqrtsub s1 rebuild),
  /tmp/bot/t262q3 (GLS work dirs).

## Session 2026-12-13T07:05Z (cluster-audit-32891477-1)
On call: research/ONCALL/audit.md at b6c2437b32 (83e7ab5422 + e0c79417c5), the T262 follow-up: (1) Q1 fix 66f1082df3
(`_same_firing_succ` walks Emitter.mem_chain; a self-wait falls back to base fusion) on tf7 / 49 / 203 / 227, the 41
refusals + tfh_cast, any TF-only hang left; the 9 BASE hangs under e0c79417c5; is the chain complete; (2) c067baa937's
cut of every bd_steer's select -> output arc in rule E's request walk: sound?; (3) bd_mux / bdc_muxnN, if cheap;
(4) what a board item on the arm + cut routes should carry. Lock was cluster-audit-32872683-1 (this wrapper's previous
job): taken. Lean not needed. Job ends 2026-12-14T07:04Z.
### progress 07:2x
- Worktrees: rs = research HEAD 16f9067b43 (flow code = b6c2437b32's + nothing under bdc / cells / research/tools since);
  rc = the same commit, clean, for routes. toolchain.sh ok (default TC 6e5d224472232d5d; routes use npnr_a18
  8eb763d9512916cd as tripcut_a.sh checks). Dynamatic: /home/afpga/dynamatic linked into the worktrees.
- T262's 456 fixtures rebuilt from audit/t262 (gen.py oracle + fe.sh; frontend code unchanged since c27d149049).
- Running: emission only, BASE and TF, every fixture (audit/t263/emit1.sh), to diff the DUT md5s against T262's campaign
  (cmp_emit.py): same md5 = the T262 verdict carries over; changed / newly emitted = RTL again (run1.sh: plain, TF j1,
  NEG). And two arm + cut routes from research's own request body (route1.sh = tripcut_a.sh tasks 121 sqrtsub s1, 9
  collatz s1) for an own GLS with the steer monitor (audit/t262/q3).
- Code read (Q1): mem_chain is filled in _resolve_mem_accessors (:4050) before compute_fusion (:4055). Recorded where a
  station gets a token (`seq`): two-station ordered[0] -> [1], bank k-1 -> k, tree tsrc -> k; xblock tokens are MLIR
  operands. STORE_LOOPTOKEN(=2, FIFO, MC) are MLIR rewrites (store_completion_rewrite / _store_looptoken) run before it,
  so their edges are graph edges; TOKLINK / OPLINK / the FIFO stages are latches (they decouple, add no wait).
- Cells (Q2 / Q3): bd_steer = LUT6_2 INIT 8888_8888_2222_2222 (O6 req1 = req & s, O5 req0 = req & ~s), ack = LUT2
  ack0 | ack1 (no s). bd_mux uj0 INIT 0xAE08: j0 rises only on ~s & ctl_req & x_req; with ctl_req low j0 does not depend
  on s (all 4 entries checked); uj1 the mirror. bdc_muxnN: sel[k] = ctl_req & (s == k) into bd_c2.
### progress 08:2x
- **collatz s1, arm + cut (tripcut_a task 9) rebuilt from clean at 16f9067b43: sdf 1fbb40b9, P 24114, lat sum 10938, PASS
  4 / 4: byte-identical to research's local pilot (local_cut/t9_tripcut2_result.txt).** sqrtsub s1 (task 121) still routing.
- Own select monitor (audit/t263/gen_selmon.py): every bd_steer's two LUTs (O5 req & ~s, O6 req & s) and every bd_mux's uj0
  / uj1, found from nextpnr's routed json (cell -> BEL) and names.map (BEL -> decoded cell), role pins read from each
  decoded LUT's OWN physical INIT (all assignments tried over its live pins; O6 / uj1 symmetric, resolved by O5 / uj0's
  nets). It watches the ICBUF outputs, i.e. what each LUT sees after the routed wire: RISK = s moves while the LUT's gate
  (steer req / mux ctl_req) is high; MIN = least s-stable time at a gate rise. collatz s1: 18 LUTs (6 steers, 3 muxes).
  Runner audit/t263/gls_mon.sh (bench_gate.sh builds the env and gives research's verdict; own compile + run + own
  oracle). Own oracle for col18.hex (Python Collatz from kernels/collatz/collatz.c) = suite exp.txt 17 / 17. Running at
  max / min / worst / draw:1 / draw:2.
- Q1 emission diff (header path normalised; the md5 of the dut.v with emit1.sh's path rewritten to run1.sh's), 456
  fixtures x BASE / TF at 16f9067b43 vs T262's campaign at c27d149049 (audit/t263/res/cmp_emit_partial.txt, 3 slow
  emissions still running):
  - BASE: byte-identical on every fixture except exactly the 9 BASE hangs (tf86 / 106 / 125 / 142 / 150 / 153 / 222 / 238
    plain, tf28 fmc), which changed (e0c79417c5).
  - TF: byte-identical on every fixture that emitted before, except exactly the 4 hangs (tf7 / 49 / 203 / 227 fmc), which
    now emit a different partition WITHOUT the fallback (the ring merge's chain-aware walk stops the bad merge).
  - All 48 earlier self-wait refusals done so far emit, every one by the fallback (the stderr line).
  - So the T262 verdicts carry over to every unchanged DUT (same netlist, same bench, same oracle). RTL running on the
    165 jobs that changed: 9 BASE plain, 52 TF x (plain, j1, NEG).
### progress 08:5x
- **sqrtsub s1, arm + cut (task 121) rebuilt from clean at 16f9067b43: sdf eb5c08b4, P 23594 = research's pilot
  (local_cut/t121_glpilot_result.txt, built at 66f1082df3 under the all-select-gates cut).** So c067baa937's narrowing
  to bd_steer leaves this route byte-identical too.
- Own GLS + select monitor so far (own oracle, audit/t263/gls_mon.sh):
  - collatz s1 (18 LUTs: 6 steers, 3 muxes): max / min / worst all PASS 17 / 17, RISK 0. Least select-stable time at a
    gate rise: 864 / 285 / 331 ps, all at a bd_mux uj0.
  - sqrtsub s1 (24 LUTs): max PASS 13 / 13, RISK 0, least 748 ps (umux0.uj1).
- Negative control for the monitor: collatz s1 with uori2's matched line (42 elements) collapsed after element 4
  (q3/sdf_shrink.py on xray.sdf), SLOW_MAX. research's bench: 5 of 17 calls HANG with x data.
  - Its judge then CRASHES (bench_gate.sh's python: int('X', 16) on mism_st) instead of printing FAIL. That is minor: the
    script exits non-zero and there is no PASS line. My selmon_sum.py had the same parse; fixed.
  - The monitored run is still going.
- Q1 extras:
  - The 49 fixtures where the arm falls back emit a TF DUT byte-identical to the BASE DUT (header line dropped). So the
    fallback builds exactly what the base flow builds. tf20 is still running.
  - NEG therefore passes there: the cast negative control has nothing fused to act on. That is a vacuous control on
    fallback functions, not a lost catch.
  - 4 frontend runs hung in dynamatic-opt for over 1 h (tf2 / 101 / 231 / 233, none in T262's set): killed.
  - tf178 / tf181 got through the frontend this time (T262 lost them): RTL BASE / TF / j1 / NEG queued, with tf20.
### progress 09:2x
- RTL on the changed DUTs (audit/t263/res/rtl_tally.txt):
  - tf7 / 49 / 203 / 227 TF PASS plain + j1, NEG WRONG.
  - The 9 BASE hangs PASS.
  - The 50 refusals (tf20 included) TF PASS plain + j1, except tf245 plain / fmc: the harness mismatch, BASE too. NEG
    PASS: vacuous, the DUT = BASE.
  - tf178 / tf181 (new) still running.
- Undriven nets (undriven.py): 0 in 118 rebuilt netlists. Control: tf86 BASE emitted at c27d149049 (worktree rold)
  flags 6 nets, n430_req among them.
- Premise of the cut: every bd_steer's req is its own bd_join over its select channel's request (steer_join.py), on
  64,452 steers in 642 netlists. 0 exceptions.
- GLS done. collatz s1: PASS 17 / 17 at 5 corners, RISK 0. sqrtsub s1: PASS 13 / 13 at 5 corners, RISK 0. Steer margins
  >= 422 ps (sqrtsub br9, FAST_MIN), mux margins >= 285 ps (collatz umux0, FAST_MIN).
- Control (uori2's line collapsed): own FAIL 1 / 17, RISK 32 at br5-7 and umux2. So the monitor catches a real mis-steer.
- Memory shapes exercised by the campaign's TF netlists: two-station 26, tree 11, xblock 101, TOKLINK 9, loop token
  applied 50, 2PORT 2, BANK 0, PSTORE 0.
- REPORT.md: new section "ON CALL 2026-12-13, follow-up ... (T263)" at the top. Q1 fix CONFIRMED, const-op-const
  CONFIRMED, the cut SOUND for every bd_steer (argument + premise check + GLS), bd_mux sound by the same argument,
  bdc_muxnN UNVERIFIED, Q4 margins and carry list.
### STATE OF PLAY (T263, 2026-12-13T09:4xZ)
- On-call follow-up (research/ONCALL/audit.md at b6c2437b32) ANSWERED in REPORT.md, section "ON CALL 2026-12-13,
  follow-up ... (T263)", at the top:
  - Q1 fix CONFIRMED.
  - const-op-const fix CONFIRMED.
  - The bd_steer lap cut SOUND for every bd_steer.
  - bd_mux sound by the same argument; bdc_muxnN UNVERIFIED.
  - Q4: the margins and what a board item should carry.
- Last results: tf178 BASE / TF / j1 PASS, NEG FAILS. tf181 all PASS and NEG PASS: NEG's netlist differs, no fallback,
  so its trunci shift does not reach an output on these inputs.
- No REFUTED or OVERSTATED row this time.
- Not done:
  - bdc_muxnN on a mapped netlist; BANK / PSTORE chains in RTL.
  - Q4(b)'s region-line margin re-measured on the new routes.
  - tripcut_a on the farm (waiting since 06:41Z).
- Scratch (not committed, lost with the job): /tmp/bot/rs, /tmp/bot/rc (worktrees), /tmp/bot/rold (c27d149049),
  /tmp/bot/t262 (fixtures, emissions, RTL runs), /tmp/bot/runs_rc + /tmp/bot/tc (the two routes), /tmp/bot/gls (GLS envs).
- Session ends here (on-call rule: answer, push, end).

## Session 2026-12-13T21:34Z (cluster-audit-32973782-1)
On call: research/ONCALL/audit.md at 6ab8fa57ad: the flow v29 candidate (v28 + BDC_TRIP_FUSE=1 + BD_SKEW_GATE_LAPS_OFF=1
+ BDC_TRIP_SPLIT=3 + X4_ALWAYS=1): (1) =3 soundness (same-firing cycles after the split, storage on every new region
input on all fixtures, kind mis-assignment); (2) =3 margins / region-line monitor; (3) X4_ALWAYS (same vectors / corner
for lat_call_sum_ns, same checks for x4, selection risk); (4) comp_ab.py's table assembly (tripcut_a stand-ins
byte-identical?); (5) anything else before flow v29 / a board item. Lock was cluster-audit-32891477-1 (this wrapper's
previous job): taken. Job ends 2026-12-14T21:32Z.
### progress 21:4x
- Worktrees: rs / rc = research HEAD f44e968341 (rs takes the audit's fuzz kernels; rc clean); rold = 66ac848bb (the commit
  tripcut_a's 135 farm tasks ran at). toolchain.sh ok on the default TC and on npnr_a18 8eb763d9512916cd.
- Farm commits: tripcut_a 66ac848bb (135 tasks), x4all_a 6ae9ecda7 (12 landed), tripsplit3_a 88301d149 (21; 72 / 113 / 114
  FAILED in 3-8 s on the farm, 72 / 113 rerun locally at 06a3b8a508, 114 has no row). Flow code 66ac848bb..HEAD: only
  BDC_FORK_DEDUP (every line under `if FORK_DEDUP`) and oshare.py's `_fd<j>` link lookup; 6ae9ecda7..HEAD: oshare only.
- Q4 (own emission, audit/t264/emit_suite.sh, header line dropped): all 47 suite kernel-forms at rold with tripcut_a's env
  vs at HEAD with the composition's (=3): **exactly the 8 forms research names change; the other 39 are byte-identical**;
  HEAD without =3 = rold on all 47; auto.mlir identical on all 47. compute_fusion reads only the graph and env (no link
  set), so the partition is the same in every emission of a flow run.
- Q4 cross-request md5s: x4all_a's x2 routes = tripcut_a's x2 (iterative_sqrt 81/83/84, lfsrfind 85-88, varshift 133/134)
  and = tripsplit3_a's x2 (horner 50-52, varshift 133/134): the farm rebuilt them byte for byte at 3 commits.
- Q4 table: own recomputation (audit/t264/comp_own.py, raw result lines, task -> kernel / seed asserted on every line):
  26 kernels 4 / 4, comp / v28 0.878, comp / cut 0.985, cut / v28 0.891 = research's. No composition row not PASS-clean.
- Q1b storage (own check on the emitted netlist, storage_check.py): every fused region data input is a bd_link / bd_pipe
  output or a literal, on all 94 suite netlists (47 cut + 47 comp).
- Q2: research's regionmon matches only `bd_link ... ulink_*_folink (.data_in(<r>_zdata[..]))`. Over the 47 comp netlists,
  of 290 region result buses: 224 fork-output links watched, 14 region outputs go into bd_pipe links it does not match
  (share_test_2's =3 region uaddi3 -> ulink_n99 is new), 175 go on with no link (into a steer / mux / op).
- Running: 3 composition routes from clean (x4all_a.sh body at HEAD, own worktrees): collatz s1 (t9, stand-in; expect
  1fbb40b9), lfsrfind s2 (t86, x4 shipped), image_resize s3 (t71, =3). Fuzz: 456 fixtures rebuilt; TF vs S3 emission running.
### progress 22:0x
- Q3 from the farm data: on all 12 x4all_a pairs the x2 and x4 runs used the same 4 draw points (k = 10000 + 100 S + j;
  identical model lines: chains, rest, carry, f7f8, ram, ff, strata), the same exp.txt and nvec. Both are judged by the
  same suite_one.sh (rule loop, fasm_equiv, ffmux, 4 draws). No PASS line in ~1,030 (tripcut_a, tripfuse_a, suite_v27,
  fold_v28a, x4all_a, tripsplit3_a) is not rule=clean, though X4_ALWAYS (like the old gate) ships on status=PASS alone.
- ceret worst internal margin (FAST_MIN) on the shipped x4 is below its own x2's in 7 / 10 x4-shipped pairs (lfsrfind s2-s3
  216 / 221 against 313 / 306), but inside the population (tripcut_a shipped min 189, v27 194).
- Research's 181 fixtures, TF vs TF + =3 (emit_fx.sh): 138 emit (43 refuse in both, lsq), 38 change, none falls back.
  storage_check.py on all 276 netlists: 4337 region inputs, every one storage (3266) or a literal (1071).
- Own oracle for the 6 kernels =3 changes (suite_orc.py: their C with gcc, research's vectors). RTL (t262 harness, own
  verdict) on the 8 changed forms, =3, plain + 2 jitter seeds: running; countloop x2 / x4 and horner x2 all OWN-OK.
- Own all-storage bundling monitor (gen_linkmon.py): every bd_link and every bd_pipe stage, at the SINK pins (latch LUT data
  pins, the C-element LUT's request pin found from its decoded INIT), each pin's ICBUF source checked against the json
  driver. On collatz s1 (it 0 route): 22 stages, 0 incomplete, all checks ok. Test run at max going.
### progress 22:1x
- Monitor test (collatz s1 it-0 route, max, own oracle PASS 17 / 17): stage-0 margins all positive, no late change (region
  outputs n94 / n95 / n98_folink 10.6-11.6 ns, n9 2.7 ns, n13 1.8 ns; least stage-0 431 ps, n15__1). Late changes only at
  stage 1 of 2-stage pipes (data from stage 0's latch after stage 1's request; up to +1484 ps, absorbed by the last stage's
  DELAY: the run passes). So only stage 0 is the producer's (region-line) check; inner stages are reported apart.
- Negative control for the monitor: uori2's line collapsed after element 4 (q3/sdf_shrink.py) on the same route: running.
- Fuzz =3: full emission costs minutes per fixture, so which fixtures =3 changes is found with part_diff.py: bdc's own Emitter
  built up to compute_fusion (same rewrites, its own mem_chain), split off vs on, plan captured. Agrees with the full
  emission on all 47 suite forms (8 changed) and all 138 emitting research fixtures (38 changed). Fuzz: 197 changed,
  137 same, 123 refused in both (lsq). tf96 x2_fmc: TF falls back to base fusion, =3 does not (27 regions).
  The 197 =3 netlists: full emission + RTL plain and j1 (run3.sh, own oracle) running.
- Storage check negative control: a mutant emit.py without rule 1 on region inputs -> storage_check.py flags NO-STORAGE 18
  (countloop x2) and 13 (share_test_2).
- Suite RTL (=3, own C oracle): countloop x2 / x4, horner x2 / x4, image_resize all OWN-OK plain + 2 jitter seeds.
### progress 00:0x (2026-12-14)
- Route from clean, image_resize s3 (t71, a form =3 changes) with x4all_a.sh's body at HEAD: PASS, sdf 62960619,
  P 317712, 19176 ns = the farm's tripsplit3_a t71 row byte for byte (at 88301d149). So the =3 composition routes rebuild.
- Suite RTL (=3, own C oracle) complete: the 8 changed forms x (comp plain / j1 / j2 + cut plain) = 32 runs, all OWN-OK.
- Storage check re-run and saved (audit/t264/res/storage_*.txt): suite 94 netlists 1653 inputs (1177 storage, 476 literal),
  fixtures 276 netlists 4337 inputs (3266 / 1071), 0 NO-STORAGE; mutant 18 / 13 flagged.
- Monitor control (uori2's line collapsed after element 4): own oracle FAIL 1 / 17 (bench HANG); 15 stages see a data bit go
  0 -> x after reset (45 lines), no stage-0 LATE. So the monitor flags it (XCHG), but as x, not as a measured late edge.
  Graded control (keep 21 elements): research's gate PASS 17 / 17; monitor running.
- linkmon_sum.py now judges memory kernels (suite_orc.py's RB lines against the bench's BENCHMEM read-back, all runs done,
  mism_st bit 0, sig): tested PASS on research's memexp turned into a log, FAIL on a 1-word mutant.
- Running: monitor on image_resize s3 (=3) at max / min (NRUNS 3, MEMDUMP); routes lfsrfind s2 / iterative_sqrt s3 (x4
  phase); fuzz RTL run3 268 / 394.
- Held-out draws (heldout.sh: research's bench_gate_m50.sh unmodified at draw K, own-oracle verdict on its run.log,
  latmin x 12 ns): iterative_sqrt s3 x2 route rebuilt from clean = farm (sdf 3aabacd4, 3966 ns); K 10301-10308 running
  (10301-04 = the choice's points, 10305-08 held out). Own oracle extended to iterative_sqrt / lfsrfind (= farm exp.txt).
### progress 00:3x
- **Monitor graded control** (collatz s1 route, max; uori2's 42-element line acting as 21 via t262/q3/sdf_shrink.py
  uori2=21): research's gate PASS 17 / 17 and own oracle PASS 17 / 17, but the monitor's stage-0 margins at the region's
  outputs fall from 10.6-11.6 ns to 0 / 101 / 239 ps (n94 / n95 / n98_folink), with 100+ late changes up to +33.9 ns (n94).
  So a half-length region line passes every results check, and only a per-storage monitor sees it; it sees it clearly.
- lfsrfind s2 (t86) rebuilt from clean at HEAD (x4all_a body): = farm byte for byte (x4 sdf 668a27e0 P 35000 4542 ns; x2
  5b55bbe9 6078 ns). Own monitor on its x2 and x4 at max / min: running.
- iterative_sqrt s3 x2 at the choice's draws 10301-04: lat_call_sum_ns 3966 = farm (own computation from run.logs), own
  oracle 12 / 12 on each; held-out 10305-07: 3888, 12 / 12. x4 route still building.
- image_resize s3 (=3): research's gate PASS at max and min (arrays); own monitor running.
### progress 00:4x
- Monitor on image_resize s3 (=3), max / min (NRUNS 3, arrays read back, own oracle on the arrays): PASS 2 / 2 both; 44
  stage-0 stages all positive (least 193 / 66 ps), the region outputs incl. the bd_pipe-fed n68 / n97 546-1432 ps, no
  stage-0 late change except ulink_n38__1/3/4 (a 5-way fork of ucontrol_merge1_olink's index bit, no region): stable 10-30 ns
  before the request, then a change 77-113 ps after it, 100+ times, at both corners.
- Monitor on lfsrfind s2, own oracle 10 / 10 everywhere. x4 (shipped by X4_ALWAYS): stage-0 >= 275 / 77 ps (max / min),
  region outputs >= 374 / 123 ps, 1 late change of 11 ps (n116_folink, min). **x2 (= tripcut_a's route, the cut table's
  form): region output ulink_n20__0_folink min 159 / 15 ps with late changes to +281 / +25 ps, n20__1 58 / 14 ps +228 /
  +22 ps, and data bits going 0 -> x after reset on both (6.83 us, max).** A fork-output link, i.e. in regionmon's scope;
  research's regionmon ran only on the 9 board_cut routes (collatz / collatz64 / sqrtsub).
- Cross-check of the two monitors on the same route (collatz s1, SDF 1fbb40b9 = research's board_cut collatz_s1.spec), max:
  research's regionmon (driver pins) n94 / n95 / n98 11134 / 10243 / 10264 ps; own (sink pins) 11611 / 10827 / 10641.
- gen_linkmon.py now also watches each latch's enable (c; the latch LUT is transparent while it is high, INIT B8 on
  I2 I1 I0): ENMIN = data stable time when the enable rose at the latch pins, OPEN = a change while it was high. A LATE
  change that is not OPEN never passed the latch. Re-running on all of the above + the graded control; worst corner
  (research's adversarial one for region lines) added for collatz, image_resize s3, lfsrfind x2 / x4.
- Killed 4 T262 frontend jobs (tf2 / 101 / 231 / 233, dynamatic-opt stuck 3 h 19 m at ~80 % CPU each; they have no fixture
  and are not in the fuzz).
### progress 01:1x
- Fuzz complete: 394 runs (197 =3-changed fixture-forms x plain / j1): 356 OWN-OK, 22 refused as TF refuses (11 forms), 12
  T262 harness mismatch, 2 tf95 (pre-existing oracle UB), 2 tf128 wall timeouts under load -> rerun 12000 s: plain OWN-OK
  (2389 s, same netlist; TF beside it 2419 s, identical); j1 rerunning.
- **REGION-OUT tag fixed** (linkmon_sum.py): only stages fed by a bdc_fused_* result. Earlier summaries tagged any `.z_data`
  driver (bd_mux too): collatz n9 / n13 and lfsrfind x2 n20__0_folink are mux outputs, not region outputs. Report fixed.
- **OVERSTATED row recounted** (regout_cov2.py, follows fork `assign` aliases; regout_cov.py mixed links and buses): comp
  netlists, 422 region-output storage stages, 224 regionmon-pattern, 198 not (186 bd_pipe, 12 bd_link fed by a single-
  result z_data); cut 228 / 184. =3's new ones on share_test_2: n99 (now uaddi3's z_data), n67__1 / n67__2.
- Enable-referenced monitor results: collatz s1 unmodified stage-0 OPEN 0 (max, worst); graded control OPEN 100+ at the
  region's outputs (ENMIN 13 / 60 / 180 ps); lfsrfind x4 (shipped) worst: 1 OPEN at n85_folink (+22 ps); x2 none.
- Cross-check: research's regionmon vs own on collatz s1 (same SDF): max 11134 / 10243 / 10264 vs 11611 / 10827 / 10641;
  worst 3887 / 3674 / 3232 vs 4141 / 4006 / 3472 (n94 / n95 / n98).
- research's own regionmon (unmodified) on lfsrfind s2: x4 max n116 late=1; x4 worst late on n147 (12) / n116 / n54 / n85;
  x2 worst n54 late=3. Bench PASS each time. Their "late 0" holds on the 9 board_cut routes, not here.
- REPORT.md T264 section rewritten with these (interim: image_resize enable run, share_test_2 route, iterative_sqrt x4
  held-out pending).
### progress 01:2x
- image_resize s3 (=3) enable-referenced, max / min / worst, own oracle 2 / 2 (arrays) each: stage-0 OPEN 0 at every corner;
  region outputs MIN / ENMIN 647 / 1097, 400 / 595, 47 / 194 ps. At worst the bd_pipe-fed region output n97 (not watched
  by regionmon) is late at the request pin 100+ times (+18 ps) and n96_folink 10+ (+73 ps), never in an open latch.
  ulink_n38__1/3/4 late +77-151 ps at every corner, never open (ENMIN >= 187).
- share_test_2 own oracle (suite_orc.py, 2 runs) = the farm's memexp on all 3 calls; its monitor is queued behind the route
  (st2_mon.sh: max / min / worst on the hw dir whose SDF md5 is the farm's b78570a8).
### progress 02:2x
- iterative_sqrt s3 x4 rebuilt from clean = farm (sdf 63bdc192, 3876 ns). Held-out draws (heldout.sh, research's
  bench_gate_m50.sh unmodified at K, own oracle 12 / 12 on all 16): choice points x2 3966 / x4 3876 (0.977, = farm);
  held-out 10305-08 x2 3858 / x4 3822 (0.991). x4 faster at 6 / 8 draws, tied at 2 (both held out). Selection inflates
  the near-tie's gain by ~1.4 points; x4 is not slower.
- tf128 x2_plain =3 j1 rerun (12000 s): OWN-OK. tf128 was slow under load, not hung. Fuzz: 0 caused by =3.
- Report filled (Q3 selection, tf128, sqrt route). Pending: share_test_2 s3 route (it 1 building) + own monitor.
### progress 03:2x
- share_test_2 s3 (t115) rebuilt from clean with tripsplit3_a's body at HEAD: = farm (sdf b78570a8, P 23715, 3888 ns).
  Own monitor (max / min / worst; arrays read back; own oracle = farm memexp) running; its map covers ulink_n99 / n67__1 /
  n67__2 (both stages each), 62 stages, 0 incomplete.
- linkmon_sum.py REGION-OUT now follows fork `assign` aliases (as regout_cov2.py): adds bd_pipe-fed region outputs (lfsrfind
  n14 / trueResult_*, image_resize n80 / n109). Table numbers recomputed: lfsrfind x4 ENMIN max 1100, MIN min 113;
  image_resize max MIN / ENMIN 430 / 877 (n80). No new OPEN or LATE at stage 0.
### progress 03:3x
- share_test_2 s3 (=3) monitor, max / min / worst: own oracle 3 / 3 on the arrays each; =3's new region outputs n99 (split-off
  uaddi3) / n67__1 / n67__2 (uaddi6 slices; bd_pipe, unwatched by regionmon): MIN >= 8630 / 3472 / 2873 ps, ENMIN >= 3165,
  no stage-0 OPEN anywhere; region outputs overall least MIN / ENMIN 167 / 646 (n104 bd_pipe). Non-region n109__1 / n103__1
  late at the request pin (to +206 ps), never open.
- REPORT.md T264 section final (bottom line + OVERSTATED row first; template / fill / filler kept in audit/t264/).
### STATE OF PLAY (T264, 2026-12-14T03:25Z)
On-call request research/ONCALL/audit.md at 6ab8fa57ad (flow v29 candidate) ANSWERED in REPORT.md "ON CALL 2026-12-13 (2)":
- OVERSTATED: regionmon's premise "every result leaves through a bd_fork onto a fork-output link": 198 / 422 region-output
  storage stages in the composition's emissions are not watched (186 bd_pipe, 12 single-result bd_link); flow-added links
  too (lfsrfind x2 n24__1_folink).
- Q4 CONFIRMED (8 forms change, 39 byte-identical; 5 routes rebuilt from clean = farm byte for byte; table 0.878 / 0.985 /
  0.891 recomputed). Q1b CONFIRMED (storage on every region input, 370 netlists, mutant control). Q1a / Q1c: 0 wrong /
  hang from =3 (394 fuzz runs, 32 suite runs; kinds read only by union refusals; mis-assignment itself UNVERIFIED).
- Q2: own all-storage monitor (sink pins, request- and enable-referenced), cross-checked against regionmon on the same
  route; graded control shows a half-length line passes every results check; =3's new region outputs are wide on both
  =3 routes; research's own regionmon gives late > 0 on lfsrfind s2 x2 and x4 (not =3).
- Q3: same vectors / draws / checks CONFIRMED; near-tie gain partly selection (iterative_sqrt s3 0.977 -> 0.991 held out).
- Nothing running. Scratch under /tmp/bot (worktrees rs / rc / rold / rmut / wt_comp_*; runs_comp_*; lm/; ho/) is not
  needed for the answer; all evidence lines are in audit/t264/res/.
Per PROGRAM.md's on-call rule this session ends here.

## Session 2026-12-15T19:18Z (cluster-audit-33034503-1; job ends 2026-12-16T19:16Z)
On-call request research/ONCALL/audit.md at ad4d8061c1 (2026-12-14 06:29 UTC), not answered by the last session: flow v29's
adoption commit c42537904d (parent 29295c8753): the four knobs BDC_TRIP_FUSE / BDC_TRIP_SPLIT / BD_SKEW_GATE_LAPS_OFF /
X4_ALWAYS removed, their changes made the code. Questions: behaviour preserved (incl. _base_fusion, other readers of the
removed switches, the sizer); tests weakened?; coverage of research's 94 / 94 identity; anything else before v29 ships.
Lock was cluster-audit-32973782-1 (this wrapper's previous job): taken. Research HEAD 678060fc91 (only a lock commit since
d6d3b2e0ed; bdc / cells / research/tools/suite unchanged since c42537904d). Lean not needed. Audit T265, audit/t265/.
### progress 19:3x
- Code read: _base_fusion and _BASE_KNOBS unchanged; old (TF=1, SPLIT=3) and new module values equal for every env
  without the removed names; _sink_classes' mode-3 branch is now unconditional, same code. No reader of the removed
  names left in bdc / cells / research/tools (request scripts and data only). corner_audit.py never read GATE_LAPS_OFF
  (rule E's sizer asks come from skew.py's log via size_kernel.py, a subprocess). A leftover `--gate-laps-off` argument is
  harmless: skew.py's positional list drops every "-" word.
- suite_x4.sh: the old script with X4_ALWAYS=1, partially evaluated, is the new one. Research's test_suite_x4.sh run with
  OLD = 29295c8753's script: 13 / 13 PASS; it fails on 2 own mutants (oshare gate back: 5 FAIL; "faster" check dropped: 1).
- Emission (audit/t265/emit1.sh, env -i, the flow's form): item 75's 35 specs, each under its own ENV: old = new =
  new with the knobs stripped, 35 / 35 byte-identical; the 27 arm + cut specs also = old + BDC_TRIP_SPLIT=3.
- bdc tests: old 96 pass / new 93 pass (5 skip: no build/frontend); with build/frontend: old 98 + 3 FAIL, new 95 + the
  same 3 FAIL. test_slack's 2 are hs/slack.py on MLIR (no emit.py). test_const_data fails at its precondition (the shift
  is fused): own intent check without it (constdata_intent.py) on 10 kernels at new: 0 violations.
- Running: emission of all 183 cloud/fixtures x 13 knob sets, old vs new; T262's fuzz fixtures (frontend); 5 board_rebuild.sh
  of item 75 specs at HEAD with the knobs stripped (share_test_2, image_resize, horner, collatz, vector_rescale s1);
  17 mutants (research's tests + suite-form emission per mutant).
### progress 20:1x
- Emission, all cloud/fixtures (181 found: frontend 111, exitcond 38, unroll2 22, u4 12... as globbed), old + knobs vs
  new, flow env and 12 knob sets (dedup, cast0, caps 4/8 and 16/16, sib0, const data, ring 0 / 1, op fusion 0, negctl,
  fork fusion 0, BDC_AUTO=0): 138 emitting fixtures byte-identical in all 13 (dut, auto.mlir, normalised log); the 43
  that refuse (38 lsq, 3 handshake.ram, 2 memory size) refuse identically in both (only traceback line numbers differ).
  New with the removed names set (TF=1 / SPLIT=3 / LAPS=1 / X4=1; TF=0; SPLIT=1; SPLIT=2) = new flow on 181 / 181: the
  names are ignored. v28 (old, no knob) differs from new on 114 / 138 emitting.
- globals_eq.py: emit.py's 81 module-level values equal (old + knobs vs new) under 87 environments; control (old without
  knobs) differs in 87 / 87.
- Mutants (17): research's tests catch m1-m8, m10, m13 (split modes, trip off, cast / caps / sibling defaults, base keeps
  trip on, off-cycle rule on the wrong node), suite_x4's two; NOT caught: m9 / m11 / m12 / m14 (_base_fusion's caps,
  sibling, cast, ring cap) -- no test and no suite form (0 / 47 change) -- and m15 (lap cut off: cells/verify's 109 tests
  pass; no unit test of the cut, before or after).
- board_rebuild.sh at HEAD 678060fc91, knobs stripped from ENV, npnr_a18: collatz s1 (sdf 1fbb40b9, fasm b2c0e2e5) and
  vector_rescale s1 (0e592cdc, 3da86950) = their specs. skew.py -v on both: old + BD_SKEW_GATE_LAPS_OFF=1 = new
  (renamed line normalised); old without it differs (133 / 1 lines).
- Fuzz: 456 fixtures rebuilt (fe_all.sh, = T263's count); emission restarted fallback-forms first (49 forms: flow pair,
  v28, 5 base mutants), then every fixture's flow pair. 3 more rebuilds running (share_test_2, image_resize, horner).
### progress 20:3x
- 3 more rebuilds at HEAD, knobs stripped: share_test_2 s1 (2ba955df / 20daf219), image_resize s1 (06665ac9 / 0ad235ea),
  horner s1 x4 (ad21f4db / 41b62281) = their specs. skew.py old + cut = new on all 5 routes (control differs by
  133 / 169 / 269 lines on collatz / image_resize / horner; on vector_rescale / share_test_2 only the printed line).
- Fuzz fallback forms so far (19 emitting): old + knobs = new, new = v28 byte for byte (fallback = base fusion), and each
  base-fusion mutant (m9 / m10 / m11 / m12 / m14) changes the netlist on 18-19 of 19: real settings no test watches.
- Fuzz fixtures take 1-3 min each; xargs raised to 14 (SIGUSR1). REPORT.md T265 section inserted as INTERIM.
### progress 22:2x
- Fuzz / hand fixtures complete (res/fz_sum.txt): 456 with both sides (tf20's emission ran past 580 s, left out):
  old + knobs = new on 456 / 456 (271 trip-fused, 48 through the fallback, 137 refused alike, 123 of them lsq).
  T263's 49 fallback forms: 48 still fall back, old = new = v28 byte for byte; tf96 fmc no longer falls back (old = new).
  The 4 base-fusion mutants (and m10) change the netlist on 48 / 48 fallback functions.
- REPORT.md T265 section final (no REFUTED / OVERSTATED row: research's checks all reproduced; "44 / 47" is on an unnamed
  set, mine 47 / 47).
### STATE OF PLAY (T265, 2026-12-15T22:2xZ)
On-call request research/ONCALL/audit.md at ad4d8061c1 (flow v29's adoption commit c42537904d, knobs removed) ANSWERED in
REPORT.md "ON CALL 2026-12-14":
- Q1 behaviour preserved CONFIRMED: 181 fixtures x 13 knob sets, 35 / 35 item-75 specs, 456 fuzz (48 fallback = v28),
  globals 87 / 87, 5 board routes rebuilt at HEAD knob-free = specs (collatz, vector_rescale, share_test_2, image_resize,
  horner s1), skew.py identical on them, suite_x4 13 / 13.
- Q2: no lost check; 3 failures pre-existing and identical; gaps (pre-existing): _base_fusion's settings (4 mutants pass
  every test, change 48 / 48 fallback netlists) and the lap cut (no unit test).
- Q4: nothing holds back v29; hazard: removed names silently ignored (recommend refusing them).
- Nothing running. Scratch /tmp/bot (w_*, wm_*, wr_*, t265/) not needed; evidence in audit/t265/res/.
Per PROGRAM.md's on-call rule this session ends here.

## Session 2026-12-20T01:05Z (cluster-audit-33763801-1; job ends 2026-12-21T01:03Z)
On-call request research/ONCALL/audit.md at ca6b90703a (2026-12-16 07:12 UTC), not answered by the last session: flow v30's
adoption commit ca6b90703a (parent e87c8c2fe8): suite_x4.sh tries the p8 form (predicated loops at K = 8) after x4 by
measurement; bdc/emit.py MAX_FUSE_NODES / RING_FUSE_MAX 64 -> 128; test_base_fusion_pin.py sets the caps to 64 in-process.
Questions: (1) nothing else moves (knob sets the search can choose, fusion_bench, readers of emit.MAX_FUSE_NODES, fuzz at 128);
(2) the in-process fallback pin; (3) suite_x4.sh's forms loop; (4) env-override A/B vs the default; (5) anything else.
Lock was cluster-audit-33034503-1 (this wrapper's previous job): taken. Research HEAD 2b22f4a8e7: bdc / cells / cloud /
research/tools/suite unchanged since ca6b90703a (only research/tools/headline38/assemble_v30.sh added). "The check commit
2eb6442b6a" named in the request is not on origin (unknown revision). Lean not needed. Audit T266, audit/t266/.
### progress 01:1x
- Code read: the caps are read at call time (compute_fusion's max_nodes = MAX_FUSE_NODES; RING_FUSE_MAX passed to
  _sibling_merge / _ring_merge); no default argument or derived module value captures them; emit.py's __main__ is
  sys.exit(main()) only, and no module emit imports imports emit back (ring_stages / simcheck / fe_pstore_check do, none on
  emit's own path). _base_fusion reads BDC_MAX_FUSE_NODES / BDC_RING_FUSE_MAX from the ENVIRONMENT (default 4 / 8): an env
  override of the caps also changes the fallback; a module assignment does not. fusion_bench.py: --caps sweep sets the
  module cap explicitly; --mlir uses the module default (128 now); not on the flow's path.
- Between the A/B's code (ad0d044d93) and v30: emit.py's removed-knob refusal, skew.py's lap cut moved into functions
  (e988832f38), the caps, suite_x4.sh. The A/B ran branchloop / iterative_division / while_loop_3 K = 8 at caps 64
  (pred8_v29), collatz / collatz64 / ipow / sqrtsub at 128 in ENV (pred8c128).
- Started: e2e.sh (suite_x4.sh unmodified at ca6b90703a, own clean worktree, no caps in env, pred8_v29.sh's request env,
  npnr_a18, toolchain.sh ok) on while_loop_3 s1, sqrtsub s1, branchloop s3 (expect p8 / p8 / x2 with p8=slower).
### progress 01:1x
- fusion_caps.py (in-process, NEW tree; compute_fusion wrapped to fuse each function at module caps 64 AND 128, fallback
  nested calls untouched): 190 cloud fixtures x the 64 combinations of the six fusion-affecting flags (CONST_DATA,
  FORK_FUSION, CAST_FUSE, FORK_DEDUP, RING_FUSE 0/2, SIBLING_FUSE): under the flow's combination only the 6 cap-dependent
  p8 forms differ, plus frontend_exitcond/video_filter (not a flow form: trim_farm.sh only); under other combinations also
  frontend/video_filter (sibling fusion OFF, 8 / 64). No fixture falls back at 128 and not at 64; frontend/sqrtsub falls
  back at both under FORK_FUSION=0 + FORK_DEDUP=1 (4 combos). res/fc_sum.txt.
- Real emission (emit1.sh, env -i), OLD e87c8c2fe8 vs NEW ca6b90703a: flow env, no caps: 140 same + 43 refused alike + 7
  DIFF (the 6 p8 forms, exitcond video_filter); OLD + caps 128 in ENV = NEW default on all 190; NEW + caps 128 in ENV =
  NEW default on all 190 (the A/B's override = the default everywhere); NEW + caps 64 in ENV != OLD on p8 sqrtsub (an
  env cap also moves the fallback's 4 / 8). Every research spec (research/data/**/*.spec, 636 unique (MLIR, ENV) items):
  old = new on 635; the one DIFF is v30_adopt/collatz_s1_nocaps (a p8 spec, expected); specs with caps in ENV = stripped.
- A/B recomputed from raw lines (ab_recompute.py; controls read from claude/cluster results/tripcut_a/T/result.txt, =
  control_v29.txt rows): every kernel's mean and range = README's; nvec equal on both sides for every pair.
### progress 01:4x
- x4stub.py (own exhaustive stub harness of suite_x4.sh: every combination of the default's status / lat / rule and each
  other form's PASS / FAIL / BUILD-FAILED / died x lat 80 / 100 / 120 / NA x rule; kernels with x4 only, p8 only, both):
  4384 cases, 0 failing (shipped form = the documented sequential rule, its own line, every unshipped form noted,
  result_x2.txt, fixture restored, each form on its own fixture). Rerunning with lat 60 and a STALE case (a died run
  whose directory holds an earlier task's result.txt; the farm deletes RUNS per task, research/cluster/README.md).
- research's tests at ca6b90703a: bdc 115 pass, cells/verify 112 pass, test_suite_x4.sh (OLD = e87c8c2fe8's script) 33
  pass; bdc at e87c8c2fe8 115 pass. Pin test (pin_mut.sh): passes unmutated; fails on m9 / m10 / m11 / m12 / m14 (T265's
  base-fusion mutants), on _base_fusion inheriting the module cap, on the cap frozen at import (the override would not
  reach compute_fusion: the test's own "still reaches the fallback" assertion fails) and on the fallback removed.
- The 9 p8 fixtures (and the 9 default ones) remade from ca6b90703a's bdc/frontend.sh with FE_PRED_K=8 / unset: byte-
  identical to cloud/fixtures/frontend_p8 / frontend (fe_p8.sh). Memo rows "none ... pred8" in cache_v11.tsv = their md5s.
- e2e: default routes at v30 = v29's controls byte for byte: while_loop_3 s1 a396f26d, sqrtsub s1 eb5c08b4 (3420 ns),
  branchloop s3 f85c9d49 (5262 ns) (tripcut_a t145 / t121 / t7). p8 runs in progress.
- Started p8 fuzz (audit/t266/p8fz: fuzz8.py = T262's fuzz2.py made scalar, whiles mostly, 16 calls, bounds to 31;
  160 kernels; fe8.sh default + FE_PRED_K=8; run2.sh: def/NEW, p8/NEW, p8/OLD plain, p8/NEW jitter 1 and 2; own oracle).
### progress 02:0x
- e2e branchloop s3 (suite_x4.sh at ca6b90703a, no caps in env, 57 min): default x2 route f85c9d49 / 5262 ns (= v29's
  tripcut_a t7); p8 route 6319933b / 5628 ns (= the A/B's pred8_v29 task 3, built there at caps 64: the default 128 builds
  the same route); result.txt "form=x2 ... p8=slower p8_lat_call_sum_ns=5628 p8_sdf=6319933b"; build/frontend/branchloop
  restored (593601fe = cloud fixture). res/e2e_branchloop_3.txt.
- Fuzz rebuilt (fe_all.sh at ca6b90703a: 458 fixtures, 5 frontend failures); emission old/new/e128/n128/n64 running.
- p8 fuzz: 97 of 160 fuzz8 kernels predicated by step 4e (lsq 0). My first run2.sh pointed the bench at a tree without
  the kernels' C (every run "32 missing", results_broken.txt): fixed (bench = w_fe2; cells/ identical at both commits)
  and restarted; pf8018 p8 NEW now OWN-OK 32 / 32.
### progress 02:1x
- x4stub.py v2 (lat 60 added; STALE = a form's run dies while an earlier task's PASSING result.txt sits in its dir):
  10432 cases; every one of the 3680 failures is a STALE case (suite_x4.sh reads K_S_TAG/result.txt without clearing it
  first; suite_one.sh writes it only at its end): it ships the stale line. Not reachable on the farm (RUNS is the
  task's own and deleted at its end, research/cluster/README.md); the same read for x4 since v25. 0 other failures.
  The one case where the documented sequential rule differs from "fastest PASS, clean where the default is": default
  NOT clean, x4 clean and faster, p8 not clean and fastest -> x4 ships, p8 noted not-clean (the clean gate is against
  the route shipping so far). Needs a non-clean default PASS, which no farm line has had.
- Started e2e gcd s1 (v30 tries gcd's p8 form; the A/B never ran gcd: "no legal placement at K = 8" in v21, but at 128
  its emission changes, 112 -> 57 links).
### progress 02:3x
- e2e while_loop_3 s1 (82 min): default a396f26d / 918 ns (= v29), p8 4c3d1d52 / 792 ns (= the A/B's pred8_v29 task 25,
  built there at caps 64); result.txt "form=p8 oshare=NA x2_lat_call_sum_ns=918 x2_sdf=a396f26d"; fixture restored.
- p8 fuzz first results: OWN-OK so far; random scalar kernels DO reach the fallback at caps 128 (pf8001's default form,
  pf8002 / pf8008's p8 forms: fb 1 at NEW). fusion_caps.py (flow combination) over all fuzz fixtures running (fc_fz.txt).
### progress 04:2x
- e2e sqrtsub s1 (3 h 19 min under load): default eb5c08b4 / 3420 (= v29 t121); p8 765c8f8a / 2760, P 33874: the A/B's
  pred8c128 task 21 line field for field (built there with the caps in ENV); form=p8; fixture restored.
- e2e gcd s1: default c39b2a5c PASS (P 30800; no v29 gcd s1 route recorded on research / cluster to compare); p8 in sizing.
- Fuzz emission 1796 / 2290; p8 fuzz 56 runs (all OWN-OK except pf8021, whose every form, default included, outlived
  the 2400 s wall limit: a long kernel, not a p8 effect).
### progress 05:1x
- Fuzz emission done (res_fz.txt; fz_class.py -> res/fz_class.txt). 458 fixtures, 454 with both sides, 137 refused alike,
  317 emitting. v29 (old, no caps) vs v30 (new, no caps): 268 identical; 49 differ: 35 fell back at 64 and trip-fuse at
  128 (research's expectation), 10 trip-fused at both with different regions, 4 trip-fused at 64 and FALL BACK at 128
  (tf129, tf268, tf291 plain; tf65 fmc). 15 fall back at v30's default (11 as at v29 + those 4). On exactly these 15
  the A/B's way (caps 128 in ENV, at either tree) differs from v30's default (the env caps reach _base_fusion).
- RTL of the 60 changed / falling-back fuzz functions (NEW plain, OLD plain, NEW jitter 1; own oracle) started.
### progress 06:1x
- fusion_caps.py over every fuzz form (flow combination; res/fc_fz_counts.txt): the T262 set agrees with the real
  emission exactly (10 / 4 / 35 / 11). fuzz8's scalar while-loop kernels: of 92 predicated p8 forms that emit, 50 FALL
  BACK at v30's default (45 also at 64, 5 newly), 26 fell back at 64 and trip-fuse at 128, 12 trip-fuse into other
  regions; of 94 default (K = 4) forms 24 fall back at 128 (2 newly). The fallback is a live path for kernels outside the
  suite.
- Fuzz RTL (60 changed / falling-back functions): 58 / 58 judged OWN-OK so far; tf129 OLD (v29, trip-fused) outlived the
  wall limit, its v30 build (fallback) OWN-OK plain and jitter.
- e2e gcd s1: p8 form PLACES at caps 128 (a01a19cf, P 32669, EQUIVALENT; default c39b2a5c P 30800); draws running. v21
  found no legal placement at K = 8 (at the old fusion); the A/B never built it.
### progress 06:2x
- e2e gcd s1 (3 h 50 min): default c39b2a5c 2394 ns; p8 a01a19cf PASS 4 / 4 rule-clean EQUIVALENT, 2436 ns (+1.8 %):
  x2 ships, "p8=slower". gcd is outside research's headline (assemble_v30.sh leaves isprime / gcd out), so its untested
  p8 form changes no headline number; on other seeds it may ship (a near tie).
- Restarted the p8 fuzz queue at P = 9 (211 jobs) and, after my restart script also stopped it, the fuzz RTL queue (104).
- (06:0x) Queue mix-up, mine: killing the old xargs made its parent shell write the "done" marks, I read them as the new
  queues having ended and started duplicates; the duplicates (and their orphans) killed within ~30 s. Jobs they touched
  (8 p8 fuzz, 4 fuzz) are listed in p8/rerun.txt / fz/rerun.txt and are re-run after the queues end.
### progress 07:3x
- Fuzz RTL done (res/fz_rtl.txt, fz_rtl_sum.txt): the 60 fuzz functions v30 builds differently or through the fallback,
  NEW plain / NEW jitter 1 / OLD plain, own oracle: 0 wrong, 0 hang. 58 OK on every run; tf245 not judged on either tree
  (its array is optimized out of the MLIR, the vectors carry it: my bench refuses); tf129's v29 build (trip-fused)
  outlived the 2400 s wall limit, its v30 build (fallback) OK plain and jitter. The 4 that newly fall back at 128
  (tf129 / tf268 / tf291 / tf65 fmc) compute right.
- p8 fuzz: p8 NEW plain 79 OK, 16 outlived the wall limit (huge netlists: nested whiles unrolled x2 and predicated x8;
  pf8032's dut.v 1.7 MB); those re-run on the first 6 calls with a 2 h limit (run2.sh mode c6). Default forms and jitter
  running. 0 wrong, 0 hang so far.
- 11:5x: p8 fuzz per kernel (audit/t266/p8_sum.py): 97 predicated; p8 at v30 right on 92 (79 full, 13 first 6 calls),
  5 too large; jitter 67 OK / 13 wall / 17 queued; default form 72 OK / 17 wall / 8 re-queued (lost in the queue
  mix-up); 50 of the 92 built through the fallback. 0 wrong / hang. Final T266 text drafted in t266/report_section.md;
  going into REPORT.md next. (Push gap 07:23 -> 11:5x: too long, my lapse while waiting on the queue.)
- 12:1x: REPORT.md's T266 section final (INTERIM removed; no REFUTED / OVERSTATED row: research's claims reproduce).
  Q5 written: p8 fuzz 92 / 97 right, 0 wrong / hang; gcd's p8 form places and passes at 128 (README row out of date);
  cost; recommendations (rm -f each form's result.txt; a pin fixture that falls back at the default caps, tf129;
  A/Bs at the default). Research HEAD 5898fd4ad6: no flow change since v30. Still running: the last p8 jitter /
  default-form runs (counts to be refreshed in res/p8fz_sum.txt when they end; they cannot change a verdict).
- 12:5x: p8 fuzz counts refreshed in REPORT / res: jitter 79 OK / 17 wall, default form 75 OK / 20 wall, pf8119's
  6 calls outlived 2 h too (not judged 5). 0 wrong / hang. Left: pf8040 j1, pf8059 / pf8067 default form.
- 13:2x: p8 fuzz finished (P8DONE / C6DONE / DEF8DONE): p8 form right on 92 / 97 (79 full, 13 first 6 calls), jitter
  79 OK / 18 wall, default form 77 OK / 20 wall; 0 wrong / hang in any run. REPORT and res/p8fz_sum.txt final.

### STATE OF PLAY (T266, 2026-12-20T13:2xZ)
On-call request research/ONCALL/audit.md at ca6b90703a (flow v30's adoption: p8 tried by measurement, fusion caps 128)
ANSWERED in REPORT.md "ON CALL 2026-12-16"; no REFUTED / OVERSTATED row:
- Q1 CONFIRMED for the flow: only the 6 p8 forms move (190 fixtures x 64 fusion-flag settings, 636 spec items, real
  emission old / new); off the flow 49 / 317 fuzz functions change, 4 newly fall back (slower, not wrong); RTL of all
  60 changed / fallback functions right against the own oracle.
- Q2 pin SOUND (9 / 9 mutants fail it); at 128 no suite form reaches the fallback: recommend a fixture that falls back
  at the default caps (tf129).
- Q3 suite_x4.sh's loop CONFIRMED (10,432 stub cases, 4 real kernels end to end, fixtures restored); hazard older than
  v30: a stale result.txt (rm -f before each form's run).
- Q4 A/B CONFIRMED (numbers recomputed; routes rebuilt at v30 with no caps equal); caps in ENV != default wherever
  _base_fusion is reached: run A/Bs at the default.
- Q5 nothing holds back v30: p8 fuzz 92 / 97 right, 0 wrong / hang; gcd's p8 form now places and passes (s1 +1.8 %,
  x2 ships; README row out of date); a second full flow per predicated kernel (1-4 h locally).
- Nothing running. Scratch /tmp/bot (w_*, we_*, wpin, t266/) not needed; evidence in audit/t266/res/.
Per PROGRAM.md's on-call rule this session ends here.

## Session 2026-12-22T01:58Z (cluster-audit-34004292-1; job ends 2026-12-23T01:34Z)
On call: research/ONCALL/audit.md at research 29c8542ff9 (written by the afpga session 01:30 UTC): T267 = (1) the
Dynamatic edge-search resume gap (every resumed / refiled search in v30, u8m, validation; the cache patch; worst case),
(2) the validation set's pre-registration, (3) the compiled simulator (generator / CVC). Owner 01:20: up to 6 helpers
until 17:00 UTC. Worktrees: /tmp/bot/w/research (29c8542ff9), /tmp/bot/w/cluster (71cd680747). toolchain.sh passes
(nextpnr 6e5d224472232d5d).
### progress 02:2x
- Read edge38.sh (8acc13adfc) and edge38_cache.patch. Farm census: preemption restarts are common on both sides
  (log.txt with 2+ "job ... on" lines), so the inventory goes beyond research's three resumed x8 tasks.
- Launching 6 helpers: Dynamatic-side inventory + replay; our-side inventory; patch review; validation pre-registration;
  generator adversarial netlists; CVC / bench-level comparison.
### progress 02:4x
- 6 helpers launched (dyn_inv, our_inv, patch, val, gen, bar), deliverables into audit/t267/NAME/, reports due 07:00-08:00.
- Own aggregator audit/t267/agg/agg.py (per-kernel mean over routes, ratio, geomean; UNPAIRED left out; digitsum ->
  digitdiv) reproduces v30 0.8289 (37 kernels) and u8m 0.7813 from research's tsvs; it takes per-row edge overrides for
  the worst case once the inventories land.
### progress 03:0x
- dyn_inv, our_inv, val helpers reported (02:23-02:24). Checked by hand: collatz64 s1 p8 sweep (25175 then 25650, nothing
  between: 62 missing runs), val_dyn bodies export DYN38_RESUME=1 with saved state, 6 of 13 in the PREDICTION's range.
- Own aggregator: one-step bound v30 0.8289 -> 0.8285, u8m 0.7813 -> 0.7805; unbounded 0.822 / 0.762. All in ours' favour.
- REPORT.md: T267 INTERIM section (Q1, Q2). Still running: patch, gen, bar helpers.
### progress 03:1x
- gen helper reported (02:5x): real routes value-identical (tm18, Dynamatic fibcall at 12000 / 7000 ps); one semantic
  divergence D1 (RAMB18 clock vs data in the same ps: gen clock-first, vvp data-first; values / verdict can flip in
  synthetic cases; low reach). Checked rt_ext.c:36-42 by hand. REPORT rows T267-3a / 3b.
### progress 04:0x
- patch helper reported: resumed = uninterrupted on 1860 / 1860 kill cases (old resume differs 141 / 231); gaps: no
  route check inside edge38.sh (wrappers' fasm / sdf md5 gate does it on the farm; checked dynedge38_u8ru.sh:38-58), one
  extra flip run per seeded start, ERROR rows cached forever. REPORT row T267-1f.
### progress 04:4x
- bar helper reported (04:42): committed CVC prep moves edges both ways (CARRY4 derived localparams of the first
  instance); reproduced by me (audit/t267/me/cvc_carry4_repro.txt: vvp b.O1 at 5205, CVC at 5113). gen refuses X runs
  (146 / 1106 of our FIRST_FAIL rows); no Dynamatic-side farm check; gen equals vvp where it runs (fibcall 66 / 66).
- Steer 04:10 UTC (PROGRAM): up to 3 helpers. All 6 of mine had ended by then except bar (1 running); none started since.
- REPORT.md T267 final: bottom line, rows 1a-1f, 2a-2f, 3a-3d, recommendations.

### STATE OF PLAY (T267, 2026-12-22T04:4xZ)
On-call request research/ONCALL/audit.md (afpga session, 12-22 01:30 UTC) ANSWERED in REPORT.md "ON CALL 2026-12-22":
- Q1: 10 resumed Dynamatic sources (research named 3 farm x8 tasks; missed 5 local p8 rows in v30 + 2 local x8 in u8m);
  all can only be too LOW for Dynamatic; worst way v30 0.8289 -> 0.8285 (one-step) / 0.822 (unbounded), u8m 0.7813 ->
  0.7805 / 0.762; ours: no resumed search. Patch CONFIRMED 1860 / 1860 with 3 gaps (route check only in wrappers; extra
  flip run when seeded; ERROR rows cached). val_dyn bodies DO resume (journal says not); prime tasks requeued.
- Q2: validation honestly pre-registered; table exact; "7 of 13" is 6; modul64 refusal missing.
- Q3: gen = vvp on real routes (one RAMB18 same-ps divergence, low reach); refuses X runs; committed CVC prep moves
  edges (CARRY4 param bug, reproduced); bar's farm checks too narrow; no Dynamatic-side check.
- Nothing running. Evidence in audit/t267/{dyn_inv,our_inv,patch,val,gen,bar,agg,me}/. Scratch /tmp/bot/t267 not needed.
Per PROGRAM.md's on-call rule and the 04:10 steer (account pace) this session ends here.

## Session 2026-12-22T10:02Z (cluster-audit-34066429-1; job ends 2026-12-23T09:52Z)
On call: research/ONCALL/audit.md at research 2106402e04 (written by research 09:10 UTC): T268 = (1) M3 landed in
bdc/emit.py (fcb428e871: mt_ab arms / controls, emission scope, soundness vs formal A104), (2) ffm_ab2, (3) if_ab,
(4) the generator's bar campaign (gensuite_a/b/c/v; held gen_s6 / gen_dyn), (5) val_dyn_pr2's resume from pre-patch
rows. Audited heads: research 40cb99c87a, cluster 3d1c97838c, formal 200f9d9463. toolchain.sh passes (nextpnr
6e5d224472232d5d). Helper limit: 3 (audit PROGRAM steer 04:10; research's 09:10 steer raised research's, not mine).
Account 74 % at 09:46 UTC.
### progress 10:0x
- 3 helpers launched 10:1x (m3: Q1 M3 landing; ab: Q2 ffm_ab2 + Q3 if_ab; gen: Q4 generator bar), due 13:30 UTC.
- Q5 mine (audit/t268/me/): val_dyn_pr2 resumes all 4 prime tasks (resume=yes, route md5 equal); val_dyn_pr's saved
  rows are single-start prefixes, 117 / 117 backed by complete logs with matching judges, no ERROR rows, in-flight runs
  left only 0-byte logs (overwritten on rerun), inputs unchanged but vdyn.sh's patch lines. CONFIRMED (process); edges
  pending. REPORT.md T268 section opened (INTERIM).
### progress 10:4x
- m3 helper reported (10:41): Q1 CONFIRMED on all three parts (rows 1a-1c). Spot-checked by me: ab_recompute.tsv
  (ratios, geomeans 0.9579 / 0.9322), emission scan fail reasons (the suite's transformed fixtures emit; the 45 fails
  are LSQ / ram / RAMB size refusals alike on all sides), rtl_results.txt (deps-stripped control FAILS 0 / 4 slowed).
  Caveats: ctl rebuilt for seed 1 only; no fasm md5 recorded anywhere; operand order / marks trusted.
### progress 11:4x
- ab and gen helpers still running (interim READMEs: gen has a part-c per-call blind spot, 4 cut-short part-c
  references, c/13's cause = a killed vvp reference; to be checked when they report). val_dyn_pr2 sweeps growing
  (s1 38, s3 36, s4 36 rows), no farm result yet.
### progress 13:0x
- gen helper reported (12:5x). Checked by me: q4_truncation.txt (k = 5 is the only cut giving the reference's FAIL 4/10
  cycles 5713), research JOURNAL:18627 (the killed d6 vvp runs), the negctl table and cmprun's rows-only path. Rows 4a-4f:
  4d REFUTED (c/13's cause is a cut-short reference, not an FSM x); 4c OVERSTATED (4 part-c references are killed runs);
  4a OVERSTATED (part c cannot see per-call differences); 4b OVERSTATED (a refusal hides a DIFF by construction, not in
  the landed data); 4e bar not met either side; 4f counts CONFIRMED. Still running: ab helper (ffm_ab2 / if_ab).
### progress 13:2x
- ab helper reported (13:09). Checked by me: ffm_recompute_out_1305.tsv (share_test_2 / edn_fir rows, test-2 line),
  README A2 caveat (s2's record is a SPLIT=1 route). Rows 2a-2d, 3a-3d; bottom line written; INTERIM removed.
  Top: 2c ffm's rule (2) NOT met as written (edn_fir 1.064 / 3 seeds; share_test_2 1.031 / 4 seeds); 2b OVERSTATED (the
  judge drops 7 rows, image_resize s4 unmentioned).
- Node: load ~60 and intermittent stalls (several pipelines hung with subshells in D state, cwd /tmp/bot/repo; $HOME is
  NFS). Commands now run under timeout.

### STATE OF PLAY (T268, 2026-12-22T13:2xZ)
On-call request research/ONCALL/audit.md (research, 09:10 UTC) ANSWERED in REPORT.md "ON CALL 2026-12-22 (2)":
Q1 M3 CONFIRMED; Q2 ffm_ab2 rule (2) NOT met as written (edn_fir, share_test_2), 2b OVERSTATED, rest CONFIRMED; Q3
if_ab CONFIRMED so far (36 / 40); Q4 generator: c/13 cause REFUTED, 3 OVERSTATED rows, bar not met; Q5 val_dyn_pr2
resume CONFIRMED (process), edges pending.
Still out on the farm: ffm_ab2 task 62 (edn_fir s2), if_ab 4 / 7 / 8 / 29, val_dyn_pr2 (4 tasks), gensuite_a / c.
Rerun ab/ffm_recompute.py and ab/if_check.py when they land (both read a cluster worktree path given at the top).
Helpers all done. Scratch /tmp/bot/t268 not needed beyond the scripts committed here.
### progress 13:4x
- ffm_ab2 complete (85 / 85, cluster 5ab0cf1f16): my rerun of ab/ffm_recompute.py -> ab/ffm_recompute_out_final.tsv:
  test 1 PASS (none lost), test 2 FAIL: edn_fir 4-seed 1.049 (s2 1.002); share_test_2 1.031 on 4 seeds. Row 2c final.
  Research (13:04) accepted the Q4 rows and marked the 4 cut-short references STOPPED (13:41). if_ab 29 / 4 / 7 landed,
  8 pending; val_dyn_pr2 running.
### progress 13:5x
- if_ab complete (40 / 40, cluster cb9b37707f): my rerun of ab/if_check.py -> ab/if_check_out_final.txt: all PASS /
  EQUIVALENT / clean on the right fixtures; geomeans 0.833 / 0.680 / 0.806 / 0.472 / 0.444; xbingcd p8 BUILD-FAILED
  4 / 4. Rows 3a / 3d final.

### STATE OF PLAY (T268, 2026-12-22T13:5xZ)
On-call request research/ONCALL/audit.md (research, 09:10 UTC) ANSWERED in REPORT.md "ON CALL 2026-12-22 (2)", final:
- Q1 M3 CONFIRMED (numbers, 668-file scope, A104 premise; trusted premises named).
- Q2 ffm_ab2 (85 / 85): rule (2) NOT met as written (edn_fir 1.049, share_test_2 1.031 on 4 seeds); 2b OVERSTATED (the
  judge drops 7 rows); like with like, nothing lost, if_loop_3 mechanism CONFIRMED.
- Q3 if_ab (40 / 40) CONFIRMED; no guard against a fixture swap; xbingcd p8 fails P&R 4 / 4.
- Q4 generator: c/13 cause REFUTED (cut-short reference; research accepted, references marked STOPPED 13:41); part-c
  per-call blind spot, partial references, refusal hiding: OVERSTATED; bar not met on either side; b / v counts right.
- Q5 val_dyn_pr2's resume CONFIRMED as a process; its 4 edges were still running at 13:5x (720-min cap from 09:00):
  a later call can check cache.txt / cache_use.txt against the saved rows (me/q5_rows.sh).
Nothing of mine running. Scratch /tmp/bot/t268, /tmp/bot/w not needed.
Per PROGRAM.md's on-call rule this session ends here.

## Session 2026-12-22T14:37Z (cluster-audit-34090642-1; job ends 2026-12-23T14:09Z)
On call: research/ONCALL/audit.md at research 1f67459033 (item 6 added 10:34 UTC by research, after the previous
session had read the file at 2106402e04): T269 = rule E's guard in the flow (AUTO_GUARD_E 0.90 / 1.10) vs skew.py's
GUARD_LO / GUARD_HI (0.772 / 1.155) -- is the flow's the decided, documented guard; how many v30 routes have E rows
negative under GUARD_LO / HI at FAST_MIN; covered by the flow's corner GLS and draws? divack's adoption waits on it.
Heads: research 4c3a1e07df, cluster 3ed839c418. toolchain.sh ok (6e5d224472232d5d); v30 routes need npnr_a18
(8eb763d9512916cd, $SHARED/research_tc/npnr_a18). Account 87 % at 14:3x (usage.txt: limit ~16:20 UTC at this pace).
### progress 14:4x (a)
- Farm records keep no sdf / routed json, and the flow's corner_audit logs list negative rows only: a FAST_MIN count
  needs rebuilt routes. Arithmetic: E-clean at 0.90 / 1.10 needs sel/req <= 0.818, at 0.772 / 1.155 <= 0.668, so
  every line the sizer shortens until E binds is negative under skew.py's guard by construction.
- 2 helpers launched 14:4x (ecount: census from lines files + rebuilt seed-1 routes, corner_audit at 3 corners x 5
  guards; esplit: prime s1 v30 rebuilt, split replay in GLS, the draw model's reach). Due 16:00 interim / 17:15 final.
### progress 14:4x (b)
- 6a written (documentation trail, my reading: research's decision, not the owner's by number; CLAUDE.md conflict);
  6b arithmetic (flow-wide by construction; the rule's own chain-vs-rest split at 0.31, ~1.43 effective); 6c the
  flow's GLS points. REPORT.md T269 section opened (INTERIM). val_dyn_pr2 at cluster 3ed839c418: task 19 (prime s2)
  FAILED after 3:32 with a header-only log; 2 / 36 / 53 running (status snapshot); Q5's edges still not in.
### progress 14:5x
- me/rows_guard.py over divack's own corner reports (me/divack_rows_guard.txt): every listed E row's fields agree
  (raw = req - sel, skew.py margin recomputes). Prime s1 (patched) at FAST_MIN: max (t_sel - t_c) / (t_req - t_c)
  0.806 (ucond_br11, not the divack line); under 0.90 / 1.10 every row >= +65 ps (ucond_br14 +482, not "+127..+204":
  +127 is ucond_br11); under the owner's 10 % derate >= +150. Waiting for ecount / esplit (interim 16:00).
### progress 14:5x (b)
- ecount interim (part A, farm records): 188 / 231 shipped v30 routes carry a line at shipped length bound by rule E
  (min margin per route: median 42 ps under 0.90 / 1.10 at the sizing band); 175 have a row provably negative under
  0.772 / 1.155 at that band (bound 1.05 m - 0.173 D_ps < 0). 24 p8 routes built locally, 3 local reruns and
  video_filter s2 not covered. esplit interim: prime s1 v30 rebuild running (npnr_a18), own SDF split scaler, m50
  draw parameters reproduced. Watcher re-armed (55 min).
### progress 15:5x
- ecount interim: part A final (188 / 231 E-bound at shipped length, 175 provably negative under skew.py's guard at
  the sizing band); part B 4 rebuilt seed-1 routes (prime, if_loop_3, ns_search, fir; sdf = spec): 3 / 4 negative
  under 0.772 / 1.155 at FAST_MIN, 0 / 4 under 0.90 / 1.10 or the owner's derates at any corner.
- esplit interim: v30 prime s1 rebuilt (sdf 8a83762f, sizer rounds = the farm's); skew.py's split on br12 and
  umux1.uj1: 44 / 44 right, no hang; br12 fails between 3.35x and 5.0x; umux1.uj1's race is lost at rule E's zero
  point but benign to 3.35x, hangs at 12.95x. m50 draws reproduced; they move the two paths ~1 %, toward safety.
- REPORT 6b / 6c rewritten with these (INTERIM). Account limit expected ~16:20 UTC (usage.txt pace).
### progress 16:5x
- esplit FINAL (16:5x): prime s1 v30: skew.py's split 44 / 44 right, 0 hang on umux1.uj1, br10, br12 (+ suite 12 / 12);
  first failures: br10 between 2.48x and 2.74x (rule's zero 1.233), br12 3.70-4.10x (1.373), umux1.uj1 5.18-6.48x
  (race lost at exactly the rule's zero 1.463, benign until then); m50 / corners move the paths 0.88-1.13. Checked by
  me: g/points.txt (34 runs), judge.py against own oracle, gen.py:709-722 per-arc scatter. REPORT 6c final.
  Account did not stop at 16:20 (still running). ecount final due 17:15.
### progress 16:5x (b)
- ecount FINAL (16:53): 17 seed-1 routes rebuilt byte for byte (sdf = spec, trimmed fasm = edge task's rebuild);
  under 0.772 / 1.155 15 / 15 / 16 routes negative at FAST_MIN / meas / SLOW_MAX, under 0.90 / 1.10, 0.95 / 1.05,
  1.0 / 1.10 and raw 0 / 17 at every corner; max S / R 0.8114 (prime ucond_br10). Checked by me: b_check.tsv
  (108 guarded runs = arithmetic on all 4896 rows), two rows' arithmetic by hand, provenance table.
- REPORT T269 final: bottom line, 6a-6c; no REFUTED / OVERSTATED row; INTERIM removed.

### STATE OF PLAY (T269, 2026-12-22T16:5xZ)
On-call request research/ONCALL/audit.md item 6 (research, 10:34 UTC) ANSWERED in REPORT.md "ON CALL 2026-12-22 (3)":
- 6a: 0.90 / 1.10 is research's documented, decided guard (v12 on; owner's 11-30 "keep the sizing rule's guard"), with
  evidence that it is conservative, not needed; CLAUDE.md still names skew.py's 0.772 / 1.155: settle in the open.
- 6b: flow-wide by construction under skew.py's guard (15-16 / 17 rebuilt seed-1 routes, 175 / 231 by census); 0 / 17
  under the flow's guard or the owner's derates at FAST_MIN / meas / SLOW_MAX; divack's line is the same kind (and
  better than v30's own by skew.py's measure).
- 6c: the flow's per-route GLS has no fast corner and its draws move the paths <= 13 %; in GLS on v30's prime s1,
  skew.py's split computes right; failure needs 2.5-6.5x.
Earlier items 1-5 (T268) answered; Q5's val_dyn_pr2 edges still not landed (task 19 FAILED at 3:32 per the 12:4x
status snapshot; not re-checked). Helpers done; nothing of mine running. Scratch /tmp/bot/t269, /tmp/bot/w not needed.
Per PROGRAM.md's on-call rule this session ends here.

## Session 2026-12-22T22:55Z (cluster-audit-34143493-1; job ends 2026-12-23T22:51Z)
On call: research/ONCALL/audit.md at research 4e068edbed (21:48 UTC, item 0 added 22:47 UTC): T270 = (0) the owner's
assumption sweep of the measurement and safety chain (samples that decide shipped things or published figures; unlike
comparisons; what bounds each) + sta's AUDIT_ASK.md when posted; (1) A110 gate (a) samecond_check + 4h fallback (d);
(2) storeonly landing + A111; (3) divack3's scale_exact / ceret_dead before they land; (4) the re-cut switch chain;
(5) the generator's bar. Heads: research 4e068edbed, cluster 6fb030f8a2, formal 62246e3c9d (worktrees /tmp/bot/t270/).
toolchain.sh ok (6e5d224472232d5d). Limit: 4 helpers until 23:00 UTC 12-23 (PROGRAM 21:40); account 7 % (owner aims
90 % by the reset).
### progress 23:0x
- 4 helpers launched 23:0x (sweepA: item 0's safety chain; sweepB: item 0's published figures + flow decisions, and
  sta's AUDIT_ASK.md if posted; a110: item 1; divack3: item 3). Due ~02:30 UTC, interim READMEs at ~00:30.
- Item 2 mine (audit/t270/so/): emission ARM = HEAD on 233 / 278 fixtures (45 refused everywhere), A111 changes
  nothing, BASE -> HEAD = 7 fixtures (4 flow kernels + 3 exitcond); test_loop_free's pin hides nothing (live fixture 0
  SCC / 0 violations); so_ab table recomputed. Rebuilding nested_loop s3 / single_loop s4 at HEAD from v32 specs
  (worktrees /tmp/bot/t270/rb1, rb2) for the seed 2-4 sdf tie. REPORT T270 section opened (INTERIM).
- For the sweep: the flow ships GLS-trimmed lines (AUTO_TRIM=1 in so_ab's env; result "trims=3"): test inputs set line
  length, against the owner's 22:38 principle. Check that sweepA lists it.
### progress 23:0x (b)
- Item 4 (mine, partial): the six re-cut chain patches apply in order at research 08a7630309 (audit/t270/chain/).
  Added lines read 20 env vars; DYN38_STOP (default 1, dg_task sets 0), GENSIM_DUMP_OPT, PS_* monitors etc. need a
  knob review -> a helper for items 4 + 5 when a slot frees. Rebuilds nested_loop s3 / single_loop s4 running.
### progress 23:1x (b)
- a110 helper reported (23:1x): rows 1a-1g. Checked by me: samecond_check.py text (exit 1 bad / 2 unreadable), the call
  at frontend.sh:394-395 (any non-zero fails), matrix.out (neg / v2 / a110 / ctl for gy7 / gv1 at FE_UNROLL_N=1), the
  unreadable-label cases in run_cases.out. Evidence copied to audit/t270/a110/ (trees and build dirs left out).
- Helper sw launched (23:1x) on items 4 + 5 (dg_task missing-image change, knobs, chain checks at HEAD, the bar table).
- 23:1x: rebuilds at HEAD done: nested_loop s3 sdf 986a43fb, single_loop s4 sdf 6917d7ec = the so_ab arm tasks' (11, 8).
  Row 2a final.
### progress 23:1x (c)
- sweepA reported (23:1x): 19 places. Checked by me: suite_one.sh:6-7 / 290-297 and auto_size.sh:15 (draws are the
  gate, rule is not); corner_sdf.py's v = FAST_MIN + b (SLOW_MAX - FAST_MIN) on prjxray DSP_L.sdf's per-bus arcs; p_corner
  prints SLOW_MAX answers and never compares; suite_v27/83's pc_slowmax.txt (12 / 12 HANG, prepcyc=1, fsm=0); skew.py
  cand[:4]; trims are rule-decided (auto_size.sh:478-500). CORRECTION of my 23:0x note: AUTO_TRIM does NOT trim by GLS.
  Rows 0A1-0A8 in REPORT. Evidence audit/t270/sweepA/.
- Helper hang launched (23:1x): rebuild iterative_sqrt s3 v27 (66b49026), reproduce the SLOW_MAX hang, find its cause;
  full v28-v30 SLOW_MAX tally.
### progress 23:3x
- sweepB reported (23:3x): 27 places; sta's AUDIT_ASK.md not posted (research 63d7690199). Research PROGRAM got the
  afpga session's "ten reviewers" section (23:16 UTC), overlapping the sweep; rows marked 23:16 / NEW. Checked by me:
  dyn_smax.tsv (95 / 149 GLS edges above nextpnr's period; dyn_sta SLOW_MAX / nextpnr 1.318; 5 rows edge above STA:
  share_test_2, mul_example), dyn_sta.py:196-197 silent skip, horner s1 xray.sdf DSP48E1 0 arcs, the A/B noise
  arithmetic, validation 1.741 (README:222). Rows 0B1-0B10 + item 0 bottom line (INTERIM). Evidence audit/t270/sweepB/
  (a18 route dirs left out). All my scratch is on local /tmp (not the 93 %-full scratch).
- Helper dsp launched (23:3x): prjxray's DSP bus-arc semantics; multiplier-line margins on v30 routes with the DSP at
  the slowest bit's band value and at corner sign-off; a GLS with those arcs; any board run of a DSP kernel.
- Running: divack3 (item 3), sw (items 4 + 5), hang (SLOW_MAX cause), dsp. Timer bq176293w until ~23:56.
### progress 00:1x
- sw helper reported (00:0x): rows 4a-4f, 5a-5e. Checked by me: census.tsv share_test_2 rows (OK at s6 / dyn; DPORT not
  looked at) vs gensuite_x2r's GENSIM-REFUSED DPORT=1 lines; edn_fir 0 census rows; GATE_STOP_FIRST lines. 5b REFUTED
  (census), 5a / 4d OVERSTATED, 4f / 5d NOT MET. Evidence audit/t270/sw/.
- Running: divack3, hang, dsp. Watcher bt4q385ew for sta's AUDIT_ASK.md.
### progress 00:4x
- sta's ask is posted INSIDE research/ONCALL/audit.md (00:28 / 00:41 UTC; no AUDIT_ASK.md file, so my watcher missed it).
  Q1-Q17. Helper hold launched (00:4x) on Q17 / Q11 / Q12 (prjxray min/max semantics across instances, CRPR, RAMB18 DI
  hold vs DS187, clock uncertainty source). Mine: table37 recomputed from ours_u8m / dyn_u8ms (37 / 37, geomeans as
  stated); 24 / 37 kernels at one median factor 1.1506; rows ST1-ST11 (Q5-Q10, Q13, Q14, Q16). Q1-Q4b / Q15 (DSP fill)
  to go to the dsp helper when it reports (same prjxray DSP data).
### progress 01:0x (dsp)
- dsp helper reported (00:5x): 0A3 rewritten (two errors partly cancel: slowest bit under-timed, false nextpnr DSP arcs
  B -> ACOUT 3850 / A -> BCOUT 5400 ps add ~3 ns; with both fixed horner s1 -237 / ipow s1 -357 ps on the rule's A'j;
  GLS passes, survives 1.0-1.3 x SLOW_MAX DSP; item 75 ran these exact routes (checked sdf / fasm md5) and passed).
  Evidence audit/t270/dsp/ (small files only). Same helper resumed on sta's Q1-Q4b / Q15 (registered DSP fill),
  output /tmp/bot/t270/dsp2/.
### progress 01:1x
- hold helper reported (01:1x): rows ST12-ST18. Checked by me: prjxray-db zynq7 tile_type_CLK_HROW_BOT_R.json, pip
  CLK_HROW_CK_HCLK_OUT_L*->>CLK_HROW_CK_BUFHCLK_L* delay [0, 0.190, 0, 0] (FAST_MAX > SLOW_MAX). share_test_2's hold
  FAIL rests on it (passes +2 / +2 / +15 ps with it at 0); mul_example's is real (RAMB18 DI 0.67 ns = DS187 Table 65).
  CRPR on neither side is inconsistent; U = 3 % of P (AR 56156). Lead forwarded to the dsp helper: every 6e5d route
  rebuilt with both patches reports ROUTE-DIFFERS (sta's "same routes" claim / Q4b). Evidence audit/t270/hold/.
### progress 01:2x
- dsp helper round 2 reported: rows ST19-ST26. Checked by me: DSP_L.sdf setup lines are one (lo::hi) group (130 lines)
  and dyn_sta_dsp.patch's setup_of() bands them as w0 + b (w1 - w0). sta's ask now fully answered (ST0-ST26), INTERIM
  only for the table's later re-time. Evidence audit/t270/dsp2/.
### progress 01:4x
- divack3 helper's README FINAL (01:00; its notification not yet in): rows 3a-3i. Checked by me: both knobs opt-in in
  the patches; prime s1 r1 probe (594 -> -18 ps, 595 -> +112 ps: today one element short). Evidence audit/t270/divack3/
  (small files; its 4.4 GB of routes / trees left in /tmp). Still running: hang.
- divack3's final message (01:4x): numbers updated in 3b / 3c / 3e; 3i gains the landing caveat (ceret_gate ERROR ->
  ok without the knob for designs with no internal return).
### progress 01:5x (hang) and STATE OF PLAY, T270 done
- hang helper reported: the SLOW_MAX hangs are ARTEFACTS on all 4 rebuilt routes (iterative_sqrt s3 v27 66b49026,
  quadrec s4 x2 caad2242, loop_path s4 v29 / v30 2b72cda4, share_test_2 s2 v28 882f59ef). iterative_sqrt / quadrec:
  the bench FSM's st[0] clock enable misses the 12 ns bench clock at SLOW_MAX (-617 / -107 ps; the whole netlist fails
  the same); the kernel is right with the bench at 24 ns or the harness at 0.288. loop_path / share_test_2: gsplit
  reads a kept LUT 40 ps early, and the whole netlist completes. Checked by me: the run logs (split vs whole), the
  answers of is/sm/split24, is/sm/whole24 and qr/sm/split24 against isqrt by hand and quadrec's expected values, and
  loop_path s4's spec SDF=2b72cda4 in v30's routes_scan.tsv. Row 0A4 rewritten (artefacts; cannot tell kernel from
  bench; v28-v30 tally; 25 of v30's routes have no run), with the bottom line and status block. Evidence
  audit/t270/hang/ (small files). Helper worktrees removed, scratch builds deleted.
- **STATE OF PLAY (01:5x UTC).** T270 (research/ONCALL/audit.md at 4e068edbed, plus sta's 00:28 / 00:41 ask) is fully
  answered in REPORT.md's top section: items 0-5 and ST0-ST26. No helper is running. ONCALL/audit.md has had no change
  since ee758bd500 (00:41 UTC). Per PROGRAM's on-call rule this session pushes and ends here.

## Session 2026-12-23T02:50Z (cluster-audit-34177078-1; job ends 2026-12-24T02:48Z)
On call: research/ONCALL/audit.md at research 7cdcb5acda (02:34 UTC): T271 = the corner sign-off's constraint set
(signoff's SIGNOFF_ASK.md, files at 61d6c3a6bd): Q-S1 walk direction per row, Q-S2 CRPR (a) / (b) / (c), Q-S3 derate
without residual guard, Q-S4 races and C-element return, Q-S5 what it does not see, Q-S6 DSP / RAM arcs and the 2
non-DSP rows failing at uniform FAST_MAX. Heads: research 63b6bca298, formal 17d3826dde, cluster 34206a0290; audited
commit 61d6c3a6bd (worktree /tmp/bot/t271/rs). toolchain.sh ok (6e5d224472232d5d). Account 27 % (pace -> 97 %); PROGRAM
allows 4 helpers until 23:00 UTC 12-23 (research's ask says 2; I use 3, the audits are CPU-heavy on 16 cores).
### progress 02:5x
- Rebuilding lfsr_s1, mul_s1, gather_s4 from their specs at 61d6c3a6bd with npnr_a18 (audit/t271/scripts/rebuild.sh).
- 03:0x: lfsr_s1 / mul_s1 rebuilt at 61d6c3a6bd = their specs (sdf 8043dca9 / c0c21080, trimmed fasm 077282d6 /
  3dd3e300); patched xray4 SDF with comments stripped = HEAD's SDF and arcs.tsv (48553 / 203715 comments): SIGNOFF.md
  section 2's identity claim CONFIRMED on these two. gather_s4 at 61d6c3a6bd gave sdf a899ca60, not ad7b05d2: my watcher
  set it up anyway (bug, fixed: setup_route.sh now requires board_rebuild's OK line); withdrawn within 2 minutes and the
  helpers told. Rebuilding at the record's commit 66ac848bb (tripcut_a/48 task.txt).
- Helpers launched 02:5x: dir (Q-S1 / Q-S4), crpr (Q-S2 / Q-S5 + numbers), fast (Q-S6 / Q-S3). Mine: SG1 (prjxray's
  four values are Vivado speed-model properties, part xc7z020clg484-1, speed grade -1), SG2 (+-1.5 % is upstream's
  "most nets", not measured on our routes).
- 03:0x: gather_s4 rebuilt at 66ac848bb2: sdf ad7b05d2 = spec (spec names no fasm). Note: at research HEAD 61d6c3a6bd
  board_rebuild does NOT reproduce it (a899ca60), so this board spec needs its record commit.
- 03:0x: helper fast caught my setup_route.sh copying the UNTRIMMED routed json (the lane build output) instead of
  board_rebuild's trimmed one; trims change chain LUT INITs, tighten prunes arcs by INIT, so margins differ (36 of 375
  mul_s1 fast.tsv cells; all 375 match research's on the trimmed json, per the helper). Fixed in setup_route.sh;
  all three route dirs now hold the trimmed jsons (lfsr_s1 160e2f57, mul_s1 d8599c92, gather_s4 c4d33813); sizes.vh,
  SDFs, arcs unchanged; helpers told to re-run anything run before 03:07.
- (closed 14:5x UTC 12-23 by the next session) This session ended at about 03:10 UTC with its helpers running; their
  work was on /tmp and is lost. T271 is closed INCOMPLETE (REPORT T271 status block): research replaced the ask.

## Session 2026-12-23T14:45Z (cluster-audit-34264555-1; job ends 2026-12-24T14:20Z)
On call: research/ONCALL/audit.md at ac3573f94f (research 14:16 UTC): T272 = A1 gsplit half-period read fix (ed1103290f,
kwin_hr), A2 the re-judge under rule code 6ad3ba5224b9 (rj_ship_a / ar / x8), A3 ctl_widen (9dd33e6c0f) and the P/4
step, A4 the Dynamatic timing-driven buffering waves (8e9feae83f) before their results. Heads: research e6596cb031,
formal e9f692661b, cluster bbce24bc63. Worktrees /tmp/bot/t272/{rs,a1..a4}/rs at e6596cb031. toolchain.sh rc 0
(6e5d224472232d5d). Account 56 % at 14:42 UTC (owner aims 90 % by the 23:00 UTC reset); PROGRAM 21:40 allows 4 helpers
until 23:00 UTC. Research asks for research/ONCALL/audit_reply.md on claude/audit: I write only under audit/, so the
reply is REPORT's T272 section and this journal.
### progress 14:5x
- Lock taken (the previous lock was cluster-audit-34177078-1, this wrapper's). 4 helpers launched 14:5x, one per check
  (a1..a4), interim READMEs due ~16:45, final ~18:30 UTC. REPORT T272 section opened (INTERIM).
### progress 15:0x (container restarted)
- At 14:57 UTC the session restarted in a fresh container (appinit 55 s old; /tmp/bot/t272 gone): the 14:5x helpers and
  their scratch are lost. The Slurm job now ends 2026-12-24T14:56:26Z. Research HEAD is now 8cce4be25e (only FOR-NPNR.md,
  JOURNAL.md, LOCK changed since e6596cb031), so A1-A4's files are the same; worktrees /tmp/bot/t272/{rs,a1..a4}/rs at
  8cce4be25e, cluster at /tmp/bot/t272/cl (57dd95a422). toolchain.sh rc 0 (6e5d224472232d5d).
- 15:0x: the 4 helpers relaunched (a1..a4, same briefs: outputs in /tmp/bot/t272/aN/out/README.md, interim ~16:45,
  final ~19:00 UTC). I copy out/ into audit/t272/ as it lands.
### progress 15:4x
- a3 helper reported (15:3x): rows A3-1..A3-7 in REPORT (A3 final). Checked by me: judge38.py:88-89 `continue` on a missing
  exp file; dyn_ctl.sh:10-31 / 93-130 (ctl_flip re-judges the P run's read-back with one expected word XORed, no
  re-simulation; P/4 run at lines 93-105); PROGRAM.md:185 "Dynamatic: 0.5x STA"; farm_flip_targets.txt tally (68 / 152
  element flips on words the call never writes); delay_scale/HOW.txt. Evidence audit/t272/a3/ (316 KB). A1, A2, A4 running.
- 15:5x: 4th slot (PROGRAM 21:40 allows 4 until 23:00 UTC; account 56 % at 14:42, owner aims 90 %): helper f on formal's
  Signoff Lean at e9f692661b (Corner A113, Walks A114, Credit A115, Ix A116, Starts A117; never audited): clean build
  against $HOME/audit-mathlib/mathlib-src, own axiom audit with planted-sorry NEG, statements vs claims, witnesses,
  mutations, Ix INIT transcription. Out /tmp/bot/t272/f/out, interim ~17:30, final ~20:00 UTC. This also covers T271's
  open "formal A117 not audited here".
### progress 15:5x
- a2 helper reported (15:3x): rows A2-1..A2-7 (A2 final). Checked by me: collect_rejudge.py:36-56 (route by task number
  from the routes file, result's kernel= / seed= never compared; a task with no result is skipped), rule_code_recomputed.txt
  = 6ad3ba5224b9, the README's NEG M1 / M2 and the stale-SDF table. Removed the 9 worktrees rj_task.sh registered under
  /tmp/bot/t272/a2/runs. Evidence audit/t272/a2/ (1.4 MB).
### progress 16:0x
- a4 helper reported (15:3x): rows A4-1..A4-6g (A4 final). Checked by me: PROGRAM.md 4.2 text (rolled C, "port B for
  Dynamatic where ours has them"); pick.py:87-89 edge flag only at 0.25 / 1000 vs README_all:52 "CP 2 or 100" and the
  filed grid; edge_test.txt. DS187 values (0.67 / 0.41 ns, TCKDI 262) are the helper's read, not re-read by me. Evidence
  audit/t272/a4/ (752 KB). Running: a1, f.
- 16:0x: helper h launched on A4-5's lead: are the 474 D-pin-only Dynamatic hold FAILs charged the bypass (AX) hold on
  LUT-fed flops; BRAM WRITE_FIRST vs READ_FIRST on the 147 DI rows; does ours get the same values. Out /tmp/bot/t272/h/out,
  final ~19:30 UTC.
### progress 16:2x
- a1 helper reported (16:2x): rows A1-1..A1-5 (A1 final). Checked by me: cluster kwin_ship/148 status=OK PASS_19/19
  (xorshift s1 never failed: A1-1 OVERSTATED); gsplit.py:187 / 310 HALF = GSPLIT_PERIOD/2 vs :608 gs_half from the measured
  period; :389 the fixed-point loop. Evidence audit/t272/a1/ (852 KB). A1-A4 all final; running: f (formal Signoff Lean),
  h (Dynamatic hold pin classes).
### progress 16:5x (T273)
- New on-call ask (research/ONCALL/audit.md at 6006ff58f3, 15:57 UTC): T273 = B1 ixrow v2 vs formal A116, B2 B_v34 = the
  sizer's stop rule, B3 benchclk, B4 collect_rejudge fix + P/4 revert. Research acted on T272 (P/4 reverted c29edb7bd8,
  collect_rejudge route-row check 44d9dd0b08, mkroutes_rj reads cpl). Worktrees /tmp/bot/t273/{rs,b1,b2,b3}/rs at research
  2f6cb8163e. Helpers: A1 helper resumed on B3 (out /tmp/bot/t273/b3/out); new helper on B2 (/tmp/bot/t273/b2/out). B1
  waits for a slot (f and h still running; 4 max). Updated my cluster worktree /tmp/bot/t272/cl to 5df2f010a4.
- B4 done by me (audit/t273/b4/neg_b4.sh, .out): byte-identical on 292 rows; M1 / M2 caught; M3-M5 (a result judged on
  another route of the same task/kernel/seed/form) stay CLEAN: the check never compares sdf= with the spec's SDF=. Revert:
  code clean, but dynbuf_altr / dynbuf_f20ar still "waiting" on the farm, picked up at P/4 commits; deletion = cancel is
  not documented.
### progress 17:0x (container restarted again)
- At ~17:00 UTC the session restarted in a fresh container (Slurm job now ends 2026-12-24T16:57:37Z): helpers f, h, b2,
  b3 and all /tmp scratch lost. f's and h's interim READMEs survive in audit/t272/{f,h}/ (pushed 7263b43d71). Lock taken
  (it already named this session id). Heads: research 3b2977bb53, formal 700651f058 (A118 DivIx.lean, new), cluster
  e66a4d1cf5. toolchain.sh rc 0 (6e5d224472232d5d). Account 67 % at 17:00 UTC; owner aims 90 % at the 23:00 UTC reset;
  PROGRAM 21:40 allows 4 helpers until 23:00 UTC.
- Research since 2f6cb8163e: already acted on B4-3 (82f02dd95a: sdf= / fasm= must equal the spec's); benchclk v2 recorded
  (f320777b39); land34 stack v3 (6a5246b64d, rule_code c52cb4fbabec); ctlfix landed (26ab27ce75); dynfair items landed.
- 17:0x: 4 helpers launched: b1 (ixrow v2 vs A116 / A118 Q-IX2), b2 (B_v34 vs the sizer), b3 (benchclk v1 + v2 as
  landed in land34), f2 (formal A118 DivIx.lean: build, axioms, statements, witnesses, mutations, INITs). Worktrees
  /tmp/bot/t273/{rs/rs,b1/rs,b2/rs,b3/rs} at research 3b2977bb53, /tmp/bot/t273/fm formal 700651f058, /tmp/bot/t273/cl.
  Interim ~19:15, final ~21:30 UTC. Mine meanwhile: f / h interim rows into REPORT after spot checks.
### progress 17:0x (b)
- f / h interim rows into REPORT (T272 subsections). Checked by me: prjxray CLBLM_R / CLBLL_R HOLD DIN groups (262 / 241 /
  225 are per BEL class), hold_fast.py:120-123, DS187 Table 62 -1C (TAH 0.18 / TCKDI 0.26), recount474 tally (417 of 474
  settled, all FAIL; 57 not rebuilt), formal's check_pairs_out ties (11, not 7). H-1 REFUTES my own A4-5 reading (262 is
  not the bypass value; 225 is not a LUT-fed value); A4-5 annotated.
- B4-5: research's 82f02dd95a fix re-tested with my unchanged neg_b4.sh: M3-M5 now NO-CHECK, byte-identical on 293 lines.
  Residual: 213 / 244 specs have FASM=00000000, so only the SDF is compared there (INIT-only differences not covered).
### progress 17:3x (F2 final)
- f2 helper reported (17:3x): rows D1-D24 -> REPORT F2 (T273 section). Checked by me: settle_walk's hdead (DivIx.lean:116)
  needs the dead arc's SOURCE constant; uhold_arc_dead (:142) proves the SINK o5 constant; formal's docstring :24-29 and
  FOR-RESEARCH :56-57 compose them anyway; the helper's w_dead_arc_no_gain / w_masked_src statements; W_DivIx axioms clean
  (80 constants). D8 REFUTED as composed (gap, repairable under unstated conditions), D11 / D20 OVERSTATED, D12 UNVERIFIED.
  Evidence audit/t273/f2/ (136 KB). The helper built one extra module (Mathlib.Tactic.Cases) into the shared mathlib-src.
- 17:3x: 4th slot -> helper rr: re-check research's answers to T272, ctlfix 26ab27ce75 (A3-1 / A3-2, with my A3 NEG harness
  re-run, DYN38_STOP=0 and the vvp path) and dynfair 57e5edfc96 (A4-6c edge rule, port B, refused rows; old vs new picks).
  Out /tmp/bot/t273/rr/out, final ~21:30 UTC. Running: b1, b2, b3, rr. Watcher bukahmwlt (ONCALL change, to ~18:01).
### progress 17:4x (B2 final)
- b2 helper reported (17:4x): rows B2-1..B2-9 (final). Checked by me: signoff_verdict.sh's header in the landed tree ("NOT
  HERE ... the C-element return gate and the latch-fed steer race (RULE=clean)"), suite_one.sh:292-293 (both corners CLEAN
  AND RULE=clean); the row-class table's file:line refs for race (size_step.sh:43-61) / ceret (auto_size.sh:200-205).
  B2-2 OVERSTATED (wording; suite safe), B2-9 plumbing check. Evidence audit/t273/b2/ (132 KB). T273 status block rewritten.
- 17:4x: research LANDED v34 at 5b6a08845e (rule code 8775aff33888; landing.patch d84ec212 = 11 parts + F4-F6), then
  1aa177f1d4 (rule_code.sh LC_ALL=C: en_US.UTF-8 gave another code). 4th slot -> helper v34: composition and rule code,
  rulefast's EXACT claim (own differential on routes research did not test), racemc_sd0, a115_raw, F4 / F5, the 7-route
  tally. Out /tmp/bot/t273/v34/out, final ~22:00 UTC. Running: b1, b3, rr, v34.
### progress 17:5x (B3 final)
- b3 helper reported: rows B3-1..B3-14 (final). Checked by me at research 193647d4e1: benchclk REPORT.md:70 ("How to land" 4),
  fullstack_bands.sh:48/60/64 +FCLK_PS=12000 via p_corner.sh:30 / suite_one.sh:368, `latmin * 12` in single_loop /
  twophase / unroll_collatz gls.sh and edge_task.sh:183-189, whole_rejudge.sh:18. B3-4 REFUTED, B3-10 latent blind spot,
  B3-5 tail moves. Evidence audit/t273/b3/ (1.6 MB).
### progress 18:00 (B1 final)
- b1 helper reported: rows B1-1..B1-6 (final). Checked by me: own_neg_test.py re-run at research HEAD 9f82a687d8 (v34
  landed): ORFALL / STEERFALL MISS (+1420 vs about -1680), the other 6 fall back. B1-4 REFUTED as coded (premise (d) not
  checked), B1-6 OVERSTATED (if_loop_3's 2 rows ride the gap). Evidence audit/t273/b1/ (296 KB). Running: rr, v34.
### progress 18:33 (RR final)
- rr helper reported: rows RR-1..RR-24 (final). Checked by me: dyn_ctl.sh:32-34 at 9f82a687d8 (the "with or without the
  host's stop rule" comment) and real_negs_mxhi.txt (lo16 judge ok / ok at STOP=0 on a circuit wrong only in bits 31:16;
  the real judge FAILs it). RR-5 REFUTED, RR-10 / RR-17 / RR-19 OVERSTATED, the rest CONFIRMED; no pick changes.
  Evidence audit/t273/rr/ (524 KB). Running: v34 only.
### progress 18:35 (T274)
- New on-call ask (research/ONCALL/audit.md at 9fe13b205c, 18:33 UTC): T274 = C1 suitejoin3 + complete validation table,
  C2 prime s2 Dynamatic xpin, C3 CARRY4 DI arcs (fail-open?), C4 Q-PORT output port, C5 selab judge / selinit. Research
  adopted B1-4's strict_fall_subset.patch as v34.1 part 3; posted F2 to formal as Q-DIV1c/d, Q-IX2b. Steer 18:32: target
  100 % at the reset; audit up to 6 helpers until 23:00 UTC, then 2. Worktrees /tmp/bot/t274/c1..c5/rs at research
  9fe13b205c; cluster worktree /tmp/bot/t273/cl moved to 4a0286d5ff. 5 helpers launched (c1..c5), + v34 still running = 6.
  Interim ~20:00, final ~22:00 UTC. REPORT T274 section opened (INTERIM).
### progress 18:46 (V34 interim)
- v34 helper interim (18:45): rows V-1..V-16 -> REPORT T273 "V34" (INTERIM). Checked by me: ceret_gate.py:41-47 (--signoff
  defaults to CERET_SIGNOFF=1; band form otherwise) and its callers rejudge_rule.sh:86 / auto_size.sh:258 without it.
  V-14 OVERSTATED (Q gate still band form under v34), V-8 / V-9 / V-13 OVERSTATED, rulefast exact on the landed stack
  (5 routes J + 4 S, NEGs caught). Queued in the helper: xorshift, share_test_2, edn_fir; B on mul / prime.
### progress 18:51 (C1 final)
- c1 helper reported: rows C1-1..C1-14 (final). Checked by me: validation README.md:221-237 (no corner / fraction / model
  error beside the headline). C1-14 OVERSTATED (label), the numbers CONFIRMED by own recomputation. Evidence audit/t274/c1/.
### progress 20:19 (C4 final)
- c4 helper reported: rows C4-1..C4-9 (final). Checked by me: corner_audit.py:156-167 (CA_BENCHCAP event = 2 x 10000 - 1000
  ps); spec census 1569 / 2310 with CA_BENCHCAP=1, board/v28 152 / 152, board/v16 0 / 219. C4-1 / C4-5 / C4-8 OVERSTATED,
  C4-3 REFUTED (shipped bench captures on the 2nd sync edge), C4-4 checked where CA_BENCHCAP=1. Evidence audit/t274/c4/.
### progress 20:23 (V-14 measured)
- Mine: ceret_gate.py (research 9f82a687d8) band vs --signoff on the v34 helper's 8 shipped routes: band stricter on 8 / 8
  (worst guarded 139-285 vs 286-460 ps; share_test_2 s3 band NEG -77 at slow_max vs corner +174). V-14 = label only,
  fail-safe. Evidence audit/t273/v34/ceret/. Running: c2, c3, c5, v34. Watcher re-armed.
### progress 20:36 (V34 final)
- v34 helper final: 8 routes J + S SAME, B on mul / prime SAME 77 / 77; CPU S n=8 mean 0.80; its V-17 (Q gate band form,
  band stricter by 141-252 ps) = my V-14 measurement. T273 complete (B1-B4, F2, RR, V34 final). Evidence audit/t273/v34/.
  The helper ran a git checkout on two of its own scratch worktrees (restored, nothing committed). Running: c2, c3, c5.
- 20:36: research PROGRAM steer 19:10 (9b7ccf9e39): audit at most 3 helpers until the reset (was 6 at 18:32). I
  read it at 20:36; from 19:10 to 21:0x I had 4 running (c2, c3, c5 + v34, all launched before the steer). Now 3. No new
  helpers. Since T274 research recorded v34.1b parts (racehole, rev2fix P1-P4, divack4 with formal A119, carrydi DI) and
  table3 v2 (duplicate (kernel, seed) refused: C1-11's latent gap): audit items for the next on-call ask.
### progress 20:59 (C5 final)
- c5 helper reported: rows C5-1..C5-11 (final). Checked by me: sel_judge.py:86-147 (pairs i / i+1 by dir number; undecided
  if < 4 kwin pairs; ok needs no undecided) and tasks.txt's last two lines (twoloops x4 start-test, in no request): DEFAULT
  impossible as committed. C5-2 / C5-7 / C5-8 OVERSTATED. Evidence audit/t274/c5/. Running: c2, c3.
### progress 21:05 (C3 final)
- c3 helper reported: rows C3-1..C3-13 (final). Checked by me: tighten.py:518-528 (edges only from IOPATH), prims.v
  TDI*=100 (:571-574 / :616-619), and my own parse of prime_s1's xray.sdf (CARRY4 from-pins S0-S3 / CIN only, 0 DI, 0
  CYINIT). C3-4 FAIL-OPEN CONFIRMED (prime / fold64 sign changes; hold side too), no verdict flips today (all NOT-CLEAN),
  GLS unchanged on prime. Evidence audit/t274/c3/ (520 KB). Running: c2.

## Session 2026-12-23T23:08Z (cluster-audit-34264555-1; job ends 2026-12-24T23:03Z)
Same Slurm job as the 14:45Z session, new container (wrapper restart): /tmp/bot/t274 was gone, the c2 helper with it.
Lock taken (it named this session id). Heads: research 1411481167, formal 8db9318517, cluster 1ff954d3cb, npnr c8f39f41dc.
ONCALL unchanged since 9fe13b205c (T274). C1, C3, C4, C5 are final; C2 (prime s2 cross-pin) is the open item. The
PROGRAM 21:40 allowance (4 helpers) ended at 23:00 UTC; from now on at most 1 helper (quota 11-20). toolchain.sh rc 0
(6e5d224472232d5d). Repaired a garbled line in the 20:36 entry (shell output had replaced a backquoted git command).
### progress 23:1x (C2 by me)
- Old-pin vvp results for prime s1 / s3 / s4 are on claude/cluster (val_dyn_pr2/2, /53, val_dyn_pr4/36: sweep_sorted.tsv
  60 / 60 / 63 rows), s2's on val_dyn_pr5/19 (current pin). Launched research's vdyn.sh body uninterrupted (no
  DYN38_RESUME) at the current pin for s1 / s3 / s4 locally (audit/t274/c2/tools/run_newpin.sh, J=5 each), to compare
  EDGE / FIRST_FAIL and every shared (period, META) verdict with the old pin's: the cross-pin check on all 4 seeds, not 1.
### progress 23:1x (C2, b)
- New-pin rebuilds of prime s1 / s3 / s4: all five STA columns equal the old pin's farm rows (s1 14430.0 14431.0 18019.0
  10279.7 10314.3; s3 ... 10757.1; s4 ... 9994.8), so same routes and same xray.sdf critical path; bit md5s differ (the bit
  is not reproducible byte for byte: st5 8034cdfb vs farm pr5 04cf870b on one route id). Edge searches running (J=5).
- Old pin finished by me: research's old body (vdyn.sh at 77c16037c9, worktree at 8acc13adfc, vvp) on prime s2 with the 61
  saved rows as DYN38_SEED_ROWS (accepted only if the STA columns match); route id rebuilt = 523301d3 / 28487198, the saved
  state's. It runs only the missing rows (9 META-2 rows at 6745-6940, the ones that decide EDGE), J=9, ~2-3 h of vvp.
- Own xpin_cmp.py on s2 (vvp 61 rows vs farm val_dyn_pr5/19 = st5 in cols 1-12): 0 verdict differences; 7 FAIL rows differ in
  the calls-run columns, all consistent with a stop at the first wrong call (same kind: cycles / hang / result+cycles, and
  vvp's right count allows the same first wrong call); the vvp log p6510_m0 shows call 6 wrong (cycles 23236 vs 22459), the
  call the generator stopped at. EDGE 6745 / FF 6720 from both tables, but 6745-6940 META 2 are generator-only.
- Q3 NEG (audit/t274/c2/tools/neg_stop.sh, judge38.py at the pin): a vvp FAIL log cut at its first wrong call + stopped=1 ->
  FAIL with the generator's exact row; cut at a right call (B) or a PASS log cut (C) + stopped=1 -> GENSIM-FAILED exit 2;
  plain abort (D) -> FAIL; full log (E) -> FAIL ran=12. Shadow vvp checks never run on prime (every run > SHADOW_MAX_S:
  shadow=skipped:6), so prime_s2_xpin is the only vvp cross-check on prime at this pin.
### progress 23:3x (C2 interim)
- New-pin runs done (23:21-23:22Z): s1 / s3 / s4 EDGE / FF = 6700 / 6675, 6770 / 6745, 5875 / 5850, the old pin's farm values;
  0 verdict differences on 181 shared keys; negctl / flip as before. REPORT T274 C2 rows C2-1..C2-7 (INTERIM; C2-3 waits
  for the old-pin s2 completion, /tmp/bot/t274/c2/old_s2, 9 vvp rows at J=9, ETA ~01:30-02:30Z).
- 23:4x: own per-call check (tools/gen_s2_keys.sh, dynres_cmp.sh): s2 rebuilt at the current pin (route id = the saved
  state's), generator with DYN38_STOP=0 on 13 keys: every DYNRES / DYNSUMMARY line incl. t= byte-identical to vvp's logs.
  REPORT row C2-2b. Old-pin s2 vvp rows (9 x META 2) still running.
### progress 02:0x (C2 final; T274 complete)
- Old-pin s2 completion done 01:52Z: the 9 META-2 rows ran in vvp (8127-9189 s each), all PASS. Old pin EDGE 6745 / FF 6720,
  negctl FAIL, flip ok, runs=70 (61 cached + 9 run): the farm's val_dyn_pr5 row, field for field. Same 70 keys, 0 verdict
  differences; the 9 logs byte-identical per call (t= included) to the generator's (DYN38_STOP=0). C2-3 CONFIRMED by my
  completion (as written it was ahead of its evidence). REPORT T274 status FINAL: C1-C5 all final.
- State of play: T274 answered in full. No new ONCALL ask (research/ONCALL/audit.md still 9fe13b205c). Per PROGRAM's
  on-call rule the session ends after this push. Scratch under /tmp/bot/t274/c2 (old-pin vvp build, run dirs) is not needed again.

## Session 2026-12-24T03:27Z (cluster-audit-34371122-1; job ends 2026-12-25T03:23Z)
New Slurm job. Lock taken (the previous lock named cluster-audit-34264555-1, this wrapper's last session). Heads: research
dba9dde94e, formal 452cc7d249 ("on call, nothing owed"), npnr f1b6c77d9b (m11 filed), cluster 7c8bfd2dc8.
### progress 03:3x (nothing owed; session ends)
- research/ONCALL/audit.md unchanged since 9fe13b205c (T274), and T274 is answered FINAL (C1-C5, e0c9358f02, 01:54Z).
  None of research's commits since 01:50Z (5) asks the audit anything; only ONCALL/formal.md changed.
- Noted for the next ask, not started (on call: no self-chosen work): owner steer 12-24 02:45 UTC (research PROGRAM
  0d1f236bed, item 8) makes npnr's C++ sizing round (m11 = m10 + v341b at c2d4f478bc) the farm's shipped path as soon as
  m11 lands, with the Python kept as a reference on a sample. That is a READY-style adoption that PROGRAM (11-29) names
  as the npnr claim that matters most to audit: rows equal on the suite, not only the 12 rounds / 10 routes quoted.
- Per PROGRAM's on-call rule (12-02) the session ends after this push. No scratch, no helpers.
