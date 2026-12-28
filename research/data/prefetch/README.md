# prefetch: a one-stage software pipeline of an early-exit loop's load (valslow2 F1 on ns_search; helper prefetch, 2026-12-22): PREPARED, not applied

## LANDED as flow v33 (2026-12-23, helper land4gh; research/data/v33/README.md)
- bdc/fe_prefetch.py + bdc/frontend.sh step 4g, ON, no knob: FE_PREFETCH is removed (unset or 1 passes, any other value
  exits 2); FE_PREFETCH_NEG=1 / =noguard stay the negative controls; FE_PREFETCH_DIAG is gone. With the landing fixes formal
  A109 asked for: the docstring says C0 < N is required (the code always refused C0 >= N), and a CSRC without a directory
  part no longer calls os.listdir(''). Emission is unchanged by them. fe_prefetch.patch stays as pf_ab measured it.
- Test: bdc/test_prefetch.py (10 cases: the ns_search rewrite and its NEG controls, the refusals A109 relies on, the knob).

fe_prefetch.patch (adds bdc/fe_prefetch.py and bdc/frontend.sh step 4g, after 4d / 4e; **opt-in, FE_PREFETCH=1**, while
it is a candidate; FE_PREFETCH_NEG=1 / =noguard are negative controls, FE_PREFETCH_DIAG=1 a scan-only report) applies at
HEAD (8e163a2a12 and d734a8a95e). MANIFEST.txt maps the files.

## Why (research/data/validation/trace/valslow2/REPORT.md, ns_search, MEASURED there)
ns_search's inner trip is 35.28 ns against Dynamatic's 22.05 (1.60x): header merge -> 8 muxes -> address -> ONE port
access (9.12 ns) -> compare against x (5.50) -> l steered by the found test -> l + 1 / loop test -> back edge -> the
header's select fork returns. The next trip's address waits for this trip's compare. valslow2's F1: let trip k + 1's
address and load overlap trip k's compare (ESTIMATE 35.3 -> 15-20 ns per trip, ns_search ~1.41 -> ~0.7-0.9 of
Dynamatic). Here it is built as a frontend IR rewrite (the place of the if-conversion, research/data/ifconv).

## The rewrite and its condition (bdc/fe_prefetch.py's docstring is exact)
In a loop `for (l = C0; l < N; l++) if (a[..][l] == x) return ...;` trip l loads a[..][l + 1] -- guarded by the loop's
own bound test (index = l + 1 < N ? l + 1 : l) -- and carries it into trip l + 1 in a phi; the first element is loaded
before the loop; the found path's reload of the same word takes the carried value. Taken only if, on the IR after 4d / 4e:
- K0 the kernel function has no store, call, fence, atomic, va_arg or volatile load (memory is read-only during the call);
- L1 the loop is two blocks, header H and latch T, one preheader P ending `br label %H`;
- L2 H's branch exits the loop on a test that reads the loop's one load (the early exit on the loaded value);
- L3 T's branch is the back edge on `icmp ult|slt (l + 1), N`, N a constant >= 1 as printed (LLVM prints constants
  signed; an unsigned bound >= 2^(W-1) prints negative and is refused), l a phi [C0 >= 0, P], [l + 1, T];
  T holds nothing but pure integer operations;
- L4 the loop's ONE load is in H, through a GEP in H on a pointer ARGUMENT, every index but the last loop-invariant,
  the last one l (or its zext / sext);
- B  the argument is declared in the C as `T a[d0]..[dk]` (integer or #define'd extents), the GEP indexes exactly those
  dimensions (its type = d1..dk, element = the load's type) and N <= dk; 0 <= C0 < N. [CORRECTED 2026-12-22 per formal
  A109: this line said "C0 >= N is allowed". The code REFUSES C0 >= N (fe_prefetch.py line 393), and the refusal is
  needed. With C0 = 2^(W-1) - 1 the in-H add C0 + 1 wraps (or is poison under nsw), the slt guard passes, and the
  prefetch reads outside %A where the original is defined.]
Then every load the rewritten loop issues addresses a[row][j] with j = C0 or j in [C0, N - 1] (subset of [0, dk)), in the row the
C's own trip-l load reads: in bounds (bdc's memory is the C shape flattened, a whole number of dk-word rows), and with
K0 it has no effect. The value carried into trip l + 1 is a[row][l + 1] (the back edge is taken only when the guard
holds), the word the C's trip-(l + 1) load reads. Anything else: unchanged, byte for byte, with the reason printed.

## Scan (125 kernels = research/data/ifconv/scan_out.txt's list; steps 1-8 with 4g, x2; scan_out.txt)
**One kernel changes: ns_search.** 71 are refused by K0 (they write memory or call), 5 have a two-block loop that is
refused (L3, not a +1 counted loop: binary_search's two loops, expint; L1, the latch has other predecessors: if_loop_3,
nest3, nested), 48 have no candidate loop. complexdiv and external_integration fail at translate-llvm-to-std with or
without the step (no committed fixture either). scan.sh ran the patch before FE_PREFETCH_DIAG and the ModuleID copy were
added (neither changes what is rewritten), and before the N >= 1 refusal (found at 13:00Z while writing the formal
question: `ult` with a bound printed negative passed N <= dk). That refusal can only turn a rewrite into a refusal, and
the one rewrite (ns_search) has N = 5. Checked: the control's ns_search IR with its four `icmp ult .., 5` set to -3 is
refused ("the latch bound N = -3 is not a positive constant") and written out byte for byte. scan_diag.txt: what L1-B alone would take in the 71 K0 kernels (FE_PREFETCH_DIAG=1).

## Fixtures (gen_fx.sh, gen_fx.txt)
ns_search x2 with 4g: handshake e278385d (made four times, the last with the final patch e91ca190: SAME); 4d's first
pass unrolls, criterion C refuses, the fallback pass (rolled) is the one 4g rewrites (as the control's). u4 / p8 forms =
x2 (ns_search has no other form in the control either). The patch with the knob OFF remakes the control fixture
c8f42261 byte for byte (x2, three times, the last with e91ca190; u4 / p8 = x2 agree).
Arm fixture: keys keeps 2 accessors (the preload in the k header bb3 and the prefetch in the l header bb4; the found
path's reload is gone), answer 1; one select more (the guarded index); no LSQ. (fixtures_x2/ns_search/clang.opt.ll
keeps a scratch ModuleID line from before the ModuleID copy; the final step writes the input's; the handshake is the same.)

## Correctness (zero-delay RTL, BDC_AUTO=1 as the flow emits; expected values from the C)
rtl_checks.sh (8 runs, rtl/rtl_checks.txt): rtl_addr.sh = research/tools/suite/rtl_bench.sh plus PFMON, an address
monitor in every emitted memory port (the largest address each port's RAM is clocked with, and OUT OF RANGE for one
>= 625 = keys' / answer's depth). Vectors: kvec = kernels/ns_search/vec.hex (13 calls; rtl/vec_c.exp = oracle_mem.sh's
answers from the C, identical to the committed vec.exp); ext = rtl/ext.hex (15 calls, rtl/ext.cmd: x at the first
element, the last, none; l = 0..4 in a row; the last row; duplicates in one row and across rows; all keys equal;
INT_MIN; keys distinct so an off-by-one answers something else). The fixtures of the two mutants are the patch with
FE_PREFETCH_NEG set (gen_fx.sh's recipe, kept in /tmp: 514805df, 0bf64d2f); their handshake differs from the arm's
in the guarded index only: no select, the index is l (NEG=1) or l + 1 (noguard).

| fixture | vector | verdict | PFMON (OUT OF RANGE lines print the first 5 per port) |
|---|---|---|---|
| arm (e278385d) | kvec | **PASS 13/13** (cycles 25106) | out of range 0; answer max 624; keys max 624 |
| arm (e278385d) | ext | **PASS 15/15** (cycles 26868) | out of range 0; answer max 624; keys max 624 |
| control (c8f42261) | kvec | **PASS 13/13** (cycles 29727) | out of range 0; answer max 624; keys max 624 |
| control (c8f42261) | ext | **PASS 15/15** (cycles 31828) | out of range 0; answer max 624; keys max 624 |
| NEG=1 (trip l + 1 compares a[l]) | kvec | **FAIL 8/13** (cycles 23780) | out of range 0; answer max 624; keys max 624 |
| NEG=1 (trip l + 1 compares a[l]) | ext | **FAIL 7/15** (cycles 29604) | out of range 0; answer max 624; keys max 624 |
| NEG=noguard (index l + 1, no guard) | kvec | **PASS 13/13** (cycles 24392) | out of range 5; answer max 624; keys max 625 |
| NEG=noguard (index l + 1, no guard) | ext | **PASS 15/15** (cycles 26110) | out of range 5; answer max 624; keys max 625 |

- The arm and the control answer every call right, and no port is ever clocked with an address >= 625. (The host's
  fill and dump clock every address below 625 too, so the 'max' column cannot tell kernel accesses apart; the OUT OF
  RANGE count can.) The ext calls with x in the last element of a row and of the array are the ones where the guard
  matters.
- NEG=1 must fail on answers (it compares the wrong word) and does. NEG=noguard answers RIGHT (the word it
  loads past the row is never used), so only the address monitor can catch it, and it does: keys' port is clocked with
  address 625, one past the array. Nothing else in the flow would flag it: the port's RAM has a 10-bit address (1024
  words), so address 625 reads a word that exists.
- Zero-delay RTL with BDC_AUTO's matched delays: no route, no SDF. The routed GLS of the pilot's route below answers
  call 6 right (odata 0xeb), and the pilot's gate runs all 13 calls of vec.hex routed.

## PREDICTION (written 2026-12-22 ~11:00 UTC, before the pilot's first route; the pilot started 10:54:08 UTC)
Ratio = arm / control lat_call_sum_ns of the shipped route. Pilot: ns_search s1 arm against v30's val_build_s1 task 11
(178620 ns, sdf e1f9d8ae; HEAD's bdc differs from v30's only by M3, which touches store trees, not ns_search).
- **Central 0.88, range 0.78-0.98** (lat_call_sum_ns ~157 k, 139-175 k on s1).
- Mechanism (from valslow2's hop table): the compare (5.50) and the l + 1 / loop test after the steer (2.83) leave the
  trip's cycle -- the found test now reads the word loaded in the previous trip and runs beside this trip's load. The
  LOAD DOES NOT: its word is a phi input of the next trip, and every mux of the header takes the ONE control_merge index
  through the select fork whose return waits for all of them (valslow2's 8-way fork, now 9-way), so the next trip starts
  when the word arrives. The address line also grows: in the arm's netlist the l + 1 / bound-test region feeds a select
  fused into the address region. Arm trip ~ header 5.4 + l + 1 / test 2.3 + link 0.5 + address with the select ~5.4 +
  port 9.1 + steer by the found test 1.3 + back-edge steer and links 3.2 + select-fork return 3.1 = **~30 ns (27-33)**
  against 35.28. Exit trip + row advance: the exit needs only the compare, but the next row's first trip waits for the
  preload (address 4.9 + port 9.1): ~41 ns against 43.6. Per row 4 x 30.3 + 41 = ~162 against 184.4 ns: **0.88**.
- valslow2's 15-20 ns per trip assumed the load leaves the cycle; I predict it does not (the value's mux is in lockstep
  with the index's). Below 0.75 would mean bdc overlaps the trips more than that lockstep allows; above 0.98, the longer
  address line + the preload per row eat what the compare gives back.
- Also: PASS 4/4 draws, bits EQUIVALENT, rule clean (v30 s1 control: clean, it 0); LUTs about the control's (3428).
- RTL crude predictor already seen when this was written (NOT speed): whole-bench cycles at zero wire delay 25106 arm /
  29727 control = 0.845.

## Local pilot (pf_ab.sh task 1 = ns_search s1, arm pf, as the farm runs it)
A fresh worktree at d734a8a95e + this directory committed locally (730b405362, never pushed), no build/frontend, then
`TASK=1 bash research/data/prefetch/pf_ab.sh` (pinned to 2 cores). Started 2026-12-22T10:54:08Z. task.txt: "flow at
2f8ffddaab = HEAD^ + fe_prefetch.patch 2ffe5c1a + the arm's fixtures, committed locally; fixture md5 e278385d; memo
research/data/prefetch/cache_pf.tsv; bdc fast fall v30; nextpnr 8eb763d9512916cd" (toolchain.txt: every patch check ok).
(2ffe5c1a is this patch before FE_PREFETCH_DIAG, the ModuleID copy and the N >= 1 refusal were added; the fixture is the same, gen_fx.txt's
lines 10-11 are the final patch e91ca190: e278385d SAME, knob off c8f42261 SAME.)
Route (su_ns_search_1_0): build_bench PASS; sizer clean at round 4 (11:26Z), sdf ad1a4e68, fasm 82b6e46b; auto rule
it 0: "clean as sized in place: the loop ends" (32 latch-fed steer races, weakest 10.22 sd, none below 4.5 sd; kappa
weakest 0.152, none below 0.13). Its lane-2 full-stack GLS (fullstack_dump.sh, all 13 calls of vec.hex, 12:55Z):
every answer = the C's (vec_c.exp), latmin sum 13488 aclk (per call 1911 / 9 / 1911 / 1912 / 771 / 1535 / 390 / 1153 /
784 / 230 / 1911 / 924 / 47); a second lane-2 run (suite_one.sh's own) 13:06-14:12Z; then the 4 draws of the delay
model (bench_gate.sh draw:10101-10104, m50, 2 at a time), started 14:12Z at an estimated ~80 min per draw (the first call took 12 min): **the result is due
~17:00Z, after this report.** When it lands, out1/result.txt's lat_call_sum_ns / 178620 (v30 val_build_s1 task 11) is
the pilot's ratio; collect_pilot.sh (helper's dir, PID 3065371) copies out1 and the draws to keep/pilot/ and appends a
PILOT DONE line with the ratio to the helper's REPORT.md.
Not the metric, but an indication seen after the PREDICTION: the lane-2 latmin sum (13488 aclk = 161.9 us) would be 0.906
of 178620 if v30's draws and this lane agreed. They need not: the draws use other delay-model points. The routed call-6
window ratio is 0.908 (below).

## The routed trace (GLS of the pilot's route; seen AFTER the PREDICTION) -- MEASURED, one route, one seed
The pilot's sized route (su_ns_search_1_0 at 11:26Z, after its sizer's clean round 4; sdf ad1a4e68, nextpnr
8eb763d9512916cd), valslow2's recipe (tools/meas_dump.sh at the edge judge's corner, fid model, prjxray SDF; ANNOTATE_DONE,
0 SDF warnings; the bitstream's netlist EQUIVALENT), call 6 of kernels/ns_search/vec.hex alone (x = 1, found at keys[1][0][0][0], 126 inner
trips), against valslow2's trace of v30's s1 SHIP (sdf e1f9d8ae spec), same recipe and vector. Files:
$SHARED/helpers/prefetch/keep/gls_pf_s1_r0/ (README.txt there).
- Same answer (odata 0xeb = answer + key = 234 + 1, the C's; sig 0x13d, as the control's). Kernel window **4468.3 ns vs
  4923.6 (0.908)**, latmin 376 vs 414 aclk (0.908).
- Mux l's output, 125 intervals by position in the row (sum 4408 vs 4855 ns): the trips from l = 1, 2, 3
  (75, back edges) **34.81 vs 36.76 ns** (-1.95 each, 146 ns); from l = 0 (25) 35.74 / 40.08 vs 36.41 (+29 ns in all); from
  l = 4, the row advance (25), **33.98 (k) / 39.5-48.0 (j, i) vs 44.85-45.14 / 55.8-65.7** (-11 to -18 each,
  -298 ns): the next row's first word is preloaded while the exit is decided. Most of the gain is the row advance.
- Whole call by hop kind (kinds.py): compute 1727 -> 771 ns (the compare left the chain), memory 1247 -> 1132, links
  1156 -> 926, merge/mux 293 -> 170, but steers 398 -> 869 and forks 102 -> 600; return-to-zero phases on the critical
  chain 221 ns -> 1444 ns (32 % of the call).
- One back-edge trip (trip_hops.txt, 34.81 ns): header select fork + merge return 3.0 -> the previous c's return through
  T's c fork (fork40), H's steer of c and c's fork (fork30) 3.0 -> c(t) through its links into the address region 2.4 ->
  select + address (uaddi6) 4.5 -> station + port 9.3 -> the word through H's steer by f(t) (cond_br17) and T's steer by
  c(t) (cond_br19) and its link 2.8 -> c's fork and f's fork (fork31) acknowledge 2.6 -> f(t) returns to zero (the
  word's link into the compare, the compare's fall) 2.0 -> the steers joined with f / c return to zero (H's steer of c,
  T's steer of a loop invariant and its link, H's steer of the invariant, its fork) 5.3 -> the index link 0.5.

So routed as in RTL: the compare is off the cycle (only its return to zero is on it), the load is ON it, and what puts it
there is bdc's 4-phase handshake: the found test f(t) and the latch test c(t) also steer the word prefetched for trip
t + 1 (cond_br17, cond_br19), so they -- and every steer joined with them, and through those the header's select fork --
return to zero only after that word has arrived; and the guarded index makes c(t) an operand of the address, so the
next address waits for c(t - 1) to clear its half-token links. What the rewrite removed (compare 5.5, l + 1 / test 2.8)
came back as steer and fork return-to-zero phases (~10 ns per trip).

## The RTL view: one trip's handshake walk and counterfactuals (seen AFTER the PREDICTION was written)
Zero-wire-delay RTL (rtl_addr.sh, BDC_AUTO=1, cells/sim arcs only: NOT routed, NOT speed), one call x = -5 (not found,
all 625 elements; rtl/nf.hex), VCD of the kernel instance; walk in rtl/trace_pf_walk.txt. Trip (mux l's output to the
next, median): **arm 33.87 ns, control 37.96**; mean per element with the row advances 33.87 against 40.15 (0.84; the
whole-bench cycles 0.845). The compare leaves the cycle (the found test fires 5 ns after the trip starts, beside the
load); **the load does not**. One arm trip, from l(t) leaving mux l (umux12):
- +5.0 l + 1 and the bound test c (ucmpi0); +24.3 the guarded address (uaddi6: select + the 4-D index; the region is
  ~19 ns of cells/sim arcs in both arms); +29.1 the word of trip t + 1 (uload1).
- +30.1 H's steer of that word (`bd_join {f(t), word}`) takes the found test f(t); only now does f's 13-way fork
  acknowledge (+30.6), f(t) return to zero (+31.0), and with it cond_br8 -- the steer of l by f, a join {f(t), l(t)} fed
  straight from mux l's output fork (n105__0, no link) -- (+31.4); mux l's output fork returns to zero (+31.5), mux l
  releases the back-edge link (+31.6), and l(t + 1) leaves mux l at +33.9.
- l(t + 1) itself was ready at +7.1: T's steer cond_br18 had put it in the back-edge link, which cannot present it while
  mux l still holds l(t).
- A parallel coupling: bdc_load_cap acknowledges its address only when its word is taken (a_ack follows z_ack, "the
  operands are released when the PORT is quiet"), so the address region holds l(t) on its input link until the word of
  t + 1 is in H's steer (+30.2).

**What in bdc serializes it:** the found test of trip t steers both l(t) and the word prefetched for trip t + 1, and a
4-phase fork returns to zero only when every output has acknowledged. So f(t) -- and l(t) at mux l, through cond_br8's
join -- is released only after the word of t + 1 has arrived and been steered: the ring l -> address -> load -> H's word
steer -> f's fork -> l's steer -> mux l still holds the whole load. (Same for c(t) in T: its 10-way fork includes
cond_br19, the word's steer, and the load's own address hold.) The rewrite moves the load's ISSUE earlier (overlapping
the compare), not its completion off the ring.

Against the PREDICTION: the load does stay on the cycle, and the header's select-fork return is on the routed trip, but
what holds the trip is the tests' coupling to the prefetched word's steers, not the muxes' lockstep. The predicted trip
(~30 ns, 27-33) was too short: 34.81 routed (control 36.76, same corner and vector). The row advance (predicted ~41) came
out at 34.0.

Counterfactuals (scratch emissions of the same fixtures, same RTL bench and vector; mux l's output rises over one call:
median interval and mean per element; NOT routed, NOT speed, NOT proposals -- they locate the coupling):

| emission | trip median (ns) | mean / element (ns) |
|---|---|---|
| arm as v30 / HEAD bdc emits it (BDC_AUTO=1) | 33.87 | 33.87 |
| arm + one link on every load's address (scratch hook PF_LOAD_ADDRLINK in a copy of bdc) | 33.99 | 34.00 |
| arm + links f -> H's word steer and c -> T's word steer (BDC_FORK_OUT_LINK, an existing knob) | 33.59 | 33.60 |
| arm, both of the above | **27.90** | 28.29 |
| arm, every bd_link a whole-token stage (-DBD_LINK_DC, cells/rtl/bd_link.v's own option) | 34.86 | 34.72 |
| arm, -DBD_LINK_DC + the f / c links | **28.69** | 29.01 |
| control as emitted | 37.96 | 40.15 |
| control + load-address link / with -DBD_LINK_DC | 38.08 / 37.96 | 40.27 / 40.15 |

Cutting one coupling alone changes nothing; the trip drops about 17 % only when both are cut: the found / latch tests
must not wait on the word's steer, AND the address region must be able to let go of l(t) before the load completes. Every
bdc link is a Muller stage that holds HALF a token (cells/rtl/bd_link.v; the flow does not define BD_LINK_DC), so a link
lets its producer acknowledge early but not return to zero before its consumer acknowledges. That is why one link on the
address did nothing. It is also why whole-token links alone did nothing: no link stands between f's fork and H's word
steer at all. With both cut, the remaining ring in this RTL model is l -> the address region's own matched delay -> its
input link's return (the walk: mux l's fork returns to zero 1.1 ns after the address is out). In the routed design that
region is ~5 ns, not 19. A bdc change that lets this rewrite pay would have to give the prefetched word's steers, and the
load's address, a whole token of slack. That is flow work (rule text, sizer, cells' use); it is not part of this
frontend step and was not attempted.

## The A/B (PREPARED, not filed): pf_ab.sh, tasks.txt, cache_pf.tsv; request text keep/pf_ab_request.sh (helper's keep)
- **Kernel:** ns_search, the only kernel of 125 whose fixture step 4g changes (scan_out.txt); validation set (set v).
- **Arm (pf):** flow v30's per-kernel step (suite_x4.sh; ns_search has only the x2 form, arm and control) on the fixture
  HEAD's frontend + fe_prefetch.patch with FE_PREFETCH=1 makes (fixtures_x2/ns_search, e278385d), seeds 1-4. The patch and
  the fixture are committed in a private worktree of the task (if_ab.sh's pattern), so every lane builds them.
- **Control (ctl):** tasks 5-8 = tasks 1-4 + 4, the same seed at the same checkout without the patch (fixture c8f42261,
  memo row 5b4c68912). v30's val_build records (178620 / 182988 / 175896 / 178524 ns) are a reproduction reference.
- **Memo:** cache_pf.tsv = cache_val.tsv + "e278385d... ns_search none - - prefetch" (no proved rewrite, as the control's row).
- cores=2 mem=16G time=720 (ns_search's val_build tasks: 4 h 05 - 5 h 07 on the farm; 3x is above the cap).
- **Decision rule (drafted before 11:15Z, before any routed arm number; only the zero-delay RTL 0.845 was known):** keep step 4g as a candidate for the next flow version's frontend
  (made default, the knob removed) only if (1) formal answers formal_question.md sound, (2) no seed loses PASS, bits
  EQUIVALENT or a clean rule against its ctl, and (3) the 4-seed geomean ratio (arm / ctl lat_call_sum_ns) is <= 0.97.
  The step ADDS work (a preload per row, a select, a speculative load per found element), so unlike ifconv a gain is
  required; 0.97 is above the 4-seed routing scatter of ns_search's v30 builds (175.9-183.0 k, +-2 %).
- Dry run (stub suite_x4.sh, no build): ctl tasks 5 / 6 read the control fixture c8f42261, memo ns_search/none/5b4c68912,
  no other form, vec kernels/ns_search/vec.hex, nextpnr 8eb763d9512916cd. The arm's path is the pilot's (above).

## Formal
formal_question.md: the exact rewrite (before / after IR), the condition K0-B, what to prove (same results with the
invariant %vv = M[addr(row, l)] on entry to H; every new load inside [C0, N - 1] of the trip's own row; the found path's
reload; optionally the two-accessor dataflow on read-only memory) and the two negative controls a proof must reject.
Not posted (the research agent posts it).

## Not shown
- Speed: no routed number of the arm beyond the pilot's (one seed, one route; the A/B's four seeds + same-checkout
  controls are what would decide). The RTL cycle counts and trips above are a crude predictor at zero wire delay.
- Correctness beyond the vectors: the RTL checks cover the committed 13-call vector and 15 extreme calls (first / last /
  no element, row boundaries, duplicates, INT_MIN, all-equal keys); the address monitor shows no load outside keys[625]
  on them. Soundness in general is the formal question. No GLS of the arm at the slow / fast corners.
- Kernels other than ns_search: none is changed; whether a looser condition (stores elsewhere in the function, other
  loop shapes) would be sound and profitable is not examined (DIAG: L1-B alone would take none of the 71 K0 kernels).
- The bdc counterfactuals are scratch emissions in RTL, not proposals; whether whole-token slack on the prefetched
  word's steers and the load address is legal for the rules / sizer, and what it costs routed, is not shown.

## Formal A109 (answered 12-22; read by research 17:30 UTC)
- **Sound for the condition the code checks; no counterexample.**
  - Lean, Formal/Rewrite/Prefetch.lean (12 theorems, no sorry, axioms clean):
    - `pfRun_sound`: same exit, index, word and registers, the same number of H runs, and no new UB.
    - `pfRun_reads_range`: the rewritten loop reads only a[row][C0 .. N-1].
    - `orig_e1_word` / `pf_e1_word`: E1's reload may be replaced.
  - The W-bit step is argued, not in Lean. It uses the refusals N < 1 and C0 >= N.
  - The controls are theorems: NEG=1, noguard, and N > dk each fail.
  - Differential pilot (seeds 1-400): 400 OK. NEG=1 MISMATCH on 66/71, the other 5 at 5000 calls. noguard FAULTs
    where a[row][N] lies outside the array. The main run (seeds 401-8000) was still running.
- **Text corrections asked, made here:**
  - The condition's "C0 >= N is allowed" line above is now CORRECTED.
  - fe_prefetch.py's L3 docstring says the same thing and is fixed AT LANDING. fe_prefetch.patch stays byte-identical
    (md5 e91ca190) while pf_ab, which runs it, is out. A docstring change does not change the emission.
  - Also at landing: `os.listdir('')` on a CSRC without a directory part. frontend.sh always passes one, so it is
    harmless in the flow; guard it anyway.
- Not shown, per formal: that the text rewriting produces the modelled form (opt-verify + the differential sample);
  Q4 (two accessors on one controller) is argued only; routes and timing.
- Coverage note from formal: the most common refusal is "the latch test is not icmp ult|slt". After indvars the latch is
  usually `icmp ne %ln, N` (LFTR). Accepting ne would widen 4g. Not pursued here.
