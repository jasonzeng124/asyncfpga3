# Memory ordering without a full LSQ, step 1: coverage (PROGRAM, owner 2026-12-03 23:00 UTC)

## PREDICTION (written 2026-12-03, before the bdc change, before any emission with it and before any simulation)

What I had looked at when I wrote this: the force-mc fixtures of the 39 LSQ tests (research/tools/memorder/survey.sh:
research/tools/suite/dyn_forcemc.sh, unchanged), every `handshake.deps` list in them, and what today's bdc/emit.py says
on each (no flag, `--no-top --host-mem`). Nothing simulated.

**The set is 35, not 25.** "lsq is the only blocker of 25" is the 2026-11-17 triage (JOURNAL 23:00); after the
load-first lowering (JOURNAL 2026-11-18, "lsq needed by 39, the only blocker of 35") it is 35. I compile all 35.

**Prediction: 7 of the 35 emit under the new rule, and all 7 pass RTL against the C (0 and 500 ps per arc, the default
emission and the flow's BDC_AUTO=1 + flow v18 knobs). The other 28 are refused, with a reason. Against the owner's
25: 7.** Why:

- 14 have a controller with more than two accessors under force-mc (cnn, gaussian, gemver, insertion_sort,
  jacobi_1d_imper, matrix_power, pivot, polyn_mult, test_memory_5 / 6 / 7 / 8 / 11, triangular): refused as today
  (`mc:>2`, bd_arbiter takes two requesters). Nothing in step 1 changes that.
- 3 put a store before a load on one controller (kernel_2mm, kernel_3mm, test_memory_4): refused as today (the store's
  completion would have to fork into the load's token and the block's completion join: not built).
- 18 emit TODAY, with the deps list silently ignored -- bdc has no deps check; only the opt-in knobs (_mc_marked) look
  at it. That is the first finding: a force-mc fixture whose dependence crosses blocks is emitted with nothing but the
  dataflow and the per-block completion join between the two accesses. Of the 18, every deps list names a load and a
  store of one controller; the rule below accepts the pair only when bdc chains it, i.e. both in ONE basic block:
  - accepted (7): atax (y), bicg (s), divergent_paths (a), loop_array (c), test_memory_9 (a), test_smallbound (x),
    while_loop_1 (a);
  - refused (11): load and store in different blocks, so bdc builds two plain stations with no token between them
    (the load-first chain is one-block only: binary_search deadlocked across blocks): nested_conditionals_1 / 2,
    test_memory_3, 13, 14, 15, 16, 17, threshold, while_loop_2, wrap_if.
- Why the 7 should pass: on a chained load-store pair the load's completion is forked into the store's token, the
  store acknowledges its operands (that token included) only at its own port-quiet (bdc/mem.py `hold`), and the load
  station takes its next address only after its own acknowledge. So the controller serves load(k), store(k),
  load(k+1), store(k+1), ... -- program order, every distance, RAW, WAR and WAW alike -- and the flow's decoupling
  knobs (TOKLINK, OPLINK, 2PORT, =2) all refuse a controller with a deps list, so they cannot undo it.
- Risks: a default-flow deadlock on a nest (atax and bicg are nests with inner loops; sobel / stencil_2d deadlocked in
  the default flow before hangs' token floor), which would show as a HANG, not wrong values; RTL wall time on the
  20x20 / 30x30 arrays.

**Negative control (predicted):** loop_array (`c[i] = k + c[i-1]`: the stored value feeds nothing else in the loop,
rawdep2's shape) with its one deps list stripped, under the flow's decoupling knobs and port B's setup line slowed
(rawdep2's recipe, research/data/twoport/README.md): with the token latch (the chain broken, TOKLINK) it FAILS on every
call with n >= 3; with the same decoupling but the chain intact (TOKLINK off) it PASSES. If the chain-intact arm also
fails, the chain is not what orders the dependence and the rule is wrong.

## RESULT (2026-12-03, after the prediction above)

**7 of 35 emit; 6 PASS RTL in every mode; the seventh (bicg) emits but its bench does not compile, on a port-name
collision that has nothing to do with memory order. The prediction said 7 emit and 7 pass: one miss, not an ordering
failure. Negative control: the chain-intact arm PASSES, the chain-broken arm FAILS (stale reads), on both kernels.**

### The bdc change (bdc/emit.py only; cells/ untouched)

`_check_deps_on_chain`, called at the end of `_resolve_mem_accessors` (after the existing `mc:>2` and store-first
refusals, so their messages are unchanged), and `_acc_name`. The rule: a `handshake.deps` list is accepted only when
every access it names (the access that carries it and each `dstAccess`, active or not) is on ONE program-order chain:
the accessors of one mem_controller that are a single station, or two stations in one basic block (bdc chains those).
Anything else is refused, naming each pair: two blocks (two plain stations, no token between them), two controllers, or
an access no controller has. Accepted lists are logged (`emit: deps: ...`). Before this change bdc had NO deps check: it
emitted all 18 force-mc fixtures whose controllers have at most two accessors, deps lists silently ignored; only the opt-in
knobs (`_mc_marked`) looked at them.

Why the chain orders every dependence it covers: the second station's token is the first's completion (a bd_fork of the
load's z into its consumer and the store's c), and a station acknowledges its operands, the token included, only at its
own port-quiet (bdc/mem.py `hold`). So the store of execution j cannot take its token before the load of j has read,
and the load of j+1 cannot take its address before the store of j has written: the controller serves L1 S1 L2 S2 ...,
program order at every distance, RAW, WAR and WAW alike. Flow v18's decoupling knobs (TOKLINK, OPLINK, 2PORT,
STORE_LOOPTOKEN=2) give exactly that order up and all refuse a controller with any deps list (`_mc_marked`; checked in
every flow emission below: "no latch", "per-block join kept", "one port"). On a force-mc fixture an MC marking with no
deps on ANY accessor of its memref is the analysis's own (atax's tmp and bicg's q are MC in the default fixtures too), so
the knobs' condition stays sound there.

Byte-identity (research/tools/memorder/emitcheck.sh): every fixture in build/frontend (Dynamatic's default output; the
41 that carry deps lists all carry an `lsq` too, and are refused for it either way), `--no-top --host-mem`, HEAD's bdc/
against this one: 65 identical, 46 refused by both (the same message), 0 differ; the 7 accepted force-mc fixtures emit
byte-identically to HEAD's silent emission too. The rule only refuses.

### Coverage (research/data/memorder/emitcheck.txt, rtl/coverage.txt)

RTL = research/tools/suite/rtl_bench.sh (the bench's own Verilog, cells/sim arcs, the gate's PS model and verdict, every
array read back after every call against oracle_mem.sh's C; ORACLE_RUNS = GATE_NRUNS). plain: no knob, 0 ps/arc, 1 run
per call; flow: BDC_AUTO=1 + flow v18's BDC_ knobs, 0 ps, 2 runs; flow500: the same at 500 ps/arc, 1 run. Every vector
file passed ORACLE_UBCHECK=1 at 1 and 2 runs; every call but the zero-trip edges changes words (non-degeneracy count in
rtl/coverage.txt). The RAM is the RAMB18E1 primitive in cells/rtl/bd_mem.v (and optin/bd_mem2p.v): no yosys-inferred
memory anywhere in the kernels (no `reg x [..]` arrays), so the sync-read hazard of CLAUDE.md does not apply.

| test | deps pairs (blocks) | bdc at HEAD | with the rule | RTL plain | RTL flow | RTL flow500 |
|---|---|---|---|---|---|---|
| atax | store5 -> load3 (y; 4/4) | emits (silently) | **emits** | PASS 3/3 | PASS 3/3 | PASS 3/3 |
| bicg | store4 -> load2 (s; 2/2) | emits (silently) | **emits** | bench COMPILE FAILED (`p_end_req` declared twice); with portname.patch PASS 3/3 | with the patch PASS 3/3 (GATE_NRUNS=1; =2 trips the repeatability latch, see below) | with the patch PASS 3/3 |
| divergent_paths | load0 <-> store1 (a; 1/1) | emits (silently) | **emits** | PASS 3/3 | PASS 3/3 | PASS 3/3 |
| loop_array | store1 -> load0 (c; 1/1) | emits (silently) | **emits** | PASS 7/7 | PASS 7/7 | PASS 7/7 |
| test_memory_9 | store1 -> load0 (a; 1/1) | emits (silently) | **emits** | PASS 7/7 | PASS 7/7 | PASS 7/7 |
| test_smallbound | store2 -> load1 (x; 2/2) | emits (silently) | **emits** | PASS 4/4 | PASS 4/4 | PASS 4/4 |
| while_loop_1 | load0 <-> store2 (a; 1/1) | emits (silently) | **emits** | PASS 4/4 | PASS 4/4 | PASS 4/4 |
| nested_conditionals_1 | load0 <-> store1 (1/4) | emits (silently) | refused: two blocks | - | - | - |
| nested_conditionals_2 | load0 <-> store1 (1/4) | emits (silently) | refused: two blocks | - | - | - |
| test_memory_3 | load0 <-> store1 (1/2) | emits (silently) | refused: two blocks | - | - | - |
| test_memory_13 | load0 <-> store3 (1/3), load1 <-> store2 (1/2) | emits (silently) | refused: two blocks | - | - | - |
| test_memory_14 | as test_memory_13 | emits (silently) | refused: two blocks | - | - | - |
| test_memory_15 | load0 <-> store3 (1/4), load1 <-> store2 (1/2) | emits (silently) | refused: two blocks | - | - | - |
| test_memory_16 | load0 <-> store1 (1/2), load2 <-> store3 (3/4) | emits (silently) | refused: two blocks | - | - | - |
| test_memory_17 | load0 <-> store1 (1/2) | emits (silently) | refused: two blocks | - | - | - |
| threshold | load0/1/2 <-> store3/4/5 (1/2, three controllers) | emits (silently) | refused: two blocks | - | - | - |
| while_loop_2 | load0 -> store1 (1/2) | emits (silently) | refused: two blocks | - | - | - |
| wrap_if | load0 <-> store2 (1/3) | emits (silently) | refused: two blocks | - | - | - |
| kernel_2mm, kernel_3mm, test_memory_4 | store before load on one controller | refused | refused (as before: store-first chain not built) | - | - | - |
| cnn, gaussian, gemver, insertion_sort, jacobi_1d_imper, matrix_power, pivot, polyn_mult, test_memory_5 / 6 / 7 / 8 / 11, triangular | | refused | refused (as before: a controller with 3-5 accessors; jacobi_1d_imper's first message is its store-first controller) | - | - | - |

**35 tests: 7 emit, 6 pass RTL in all three modes; 11 refused by the new rule (they emitted before, unordered by any
chain); 17 refused as before.** Outside the 35 (other blockers too): covariance and path_profiling (store-first; divsi /
remsi), kmp (5 accessors), trisolv (memref > 1024 words).

bicg: the frontend names the memref `p`, so its memEnd port is `p_end`; bdc/emit.py `portname()` (and cells/hw/
gen_bench.py line 174, the same rule) prefixes the reserved `end` result with `p_`, giving a second `p_end`. Independent
of memory order. **Fix drafted, not landed (bdc is flow code; it lands with emit_deps.patch, after v18's freeze):
`portname.patch`** (sha256 58b92249bd0e98e4, bdc/emit.py and cells/hw/gen_bench.py, +14 -2): portname() also prefixes
"p_" + a name that would itself take the prefix, so the rule is one-to-one (`end` -> p_end as before; bicg's `p_end`
-> p_p_end). No name any routed circuit had changes. Checked 2026-12-04 (/tmp/bot/pncheck, HEAD 7703e1619d vs HEAD +
the patch):
- every build/frontend fixture (111), emitted plain (top) and in the bench's mode (--no-top --host-mem), and its bench
  (gen_bench.py): byte-identical except bicg's bench (its memEnd wire / sink renamed). 65 emit, 46 refused by both
  with the same message; gen_bench fails on 4 kernels in both.
- bicg end to end, zero-delay RTL (rtl.sh's three modes on its force-mc fixture, with emit_deps.patch; expected
  values and arrays from oracle_mem.sh on the C): plain PASS 3/3, flow PASS 3/3, flow at 500 ps/arc PASS 3/3, all
  with GATE_NRUNS=1 (`rtl/bicg_portname.txt`).
- With rtl.sh's GATE_NRUNS=2 for flow, bicg is FAIL 0/3, and that is the harness, not the circuit: every array and the
  last run's result equal the C's two-run answer (00025ff0 after one run, 0002612f after two, call 0), but bicg
  returns a value built from arrays it writes, so its two runs differ and the bench's repeatability latch (mism_st bit
  0) rejects the batch. The other six pass flow with two runs, so their runs returned equal values. So bicg goes into
  memorder_cov only with GATE_NRUNS=1.

### The negative control (rtl/negctl.txt; rtl.sh's neg_* jobs)

rawdep2's recipe (research/data/twoport/README.md) on two of the accepted tests whose stored value feeds nothing else in
the loop, so only the memory order carries the read-after-write: loop_array (`c[i] = k + c[i-1]`) and test_memory_9
(`a[i] = 5 a[i-1]`). Flow v18's decoupling knobs (=2, FIFO=3, 2PORT, OPLINK=2, FASTFALL=2), port B's setup line slowed
to 400 elements (RTL_DEFS, rtl/negctl_strip.txt: a defect larger than anything the harness can hide), BDC_AUTO unset,
one run per call, arrays against the C:

| arm | loop_array 0 / 500 ps | test_memory_9 0 / 500 ps |
|---|---|---|
| keep: the fixture as is (the rule accepts, every knob refuses the deps controller) | PASS 7/7 / PASS 7/7 | PASS 7/7 / PASS 7/7 |
| chain: the deps list stripped (sed), so every knob decouples it -- per-block join, operand holds, one port -- but TOKLINK off: only the chain orders the RAW | PASS 7/7 / PASS 7/7 | PASS 7/7 / PASS 7/7 |
| nochain: the same with TOKLINK on, depth 2 (the chain broken: the load's completion no longer waits for the store) | **FAIL 4/7 / FAIL 4/7** | **FAIL 4/7 / FAIL 4/7** |

The failing calls are the long ones (loop_array n = 10: calls 0, 1, 5; test_memory_9 n = 4: calls 0, 1, 6); the n = 3
calls passed (the prediction said every call with n >= 3: wrong for n = 3, where the two-deep token has nothing to
overtake in time). The failure is the hazard itself: loop_array call 1 (k = -1, c = 5 everywhere) reads back
5,4,3,4,4,4,4,4,4,4 against the C's 5,4,3,2,1,0,-1,-2,-3,-4 -- from i = 3 on, c[i] = k + the OLD c[i-1]
(rtl/loop_array_nochain_0_benchmem.txt; the chain arm's dump, rtl/loop_array_chain_0_benchmem.txt, is the C's). So the
check can fail, the chain alone is enough for these dependences, and removing the chain alone breaks them.

### What claude/formal would need to prove (not attempted here)

A finite-state, speed-independent safety property, so model checking looks feasible. Model: two bdc stations (bdc/mem.py:
joined = C(operand requests); done = joined & (p_ack | done); p_req = joined & ~done; z_req = done; hold = ~rst & (z_ack |
hold & p_ack); every operand acknowledge = hold), the first station's z through bd_fork (req to both, ack = C-element) into
its consumer and the second station's token c, the port (bd_arbiter + bd_mem's claim, or a plain port with the host slot),
and a free environment that offers each station's operands as an ordered sequence (any delays, any order across channels).
Property: for every j, the second station's RAM access j starts after the first station's access j has completed, and
the first station's access j+1 starts after the second's access j has completed (equivalently the RAM sees A1 B1 A2 B2 ...).
Also, as a side condition read off bdc/emit.py: none of TOKLINK, OPLINK, 2PORT, STORE_LOOPTOKEN=2 applies to a controller
with a deps list (`_mc_marked`). The single-station case is trivial (one station serves its operands in order).

### The farm result (memorder_cov, filed 2026-12-05 05:49 UTC at 9ee1e949a7 on flow v19, done 10:51 UTC)

**24 of 24 PASS: every task's 4 m50 draws PASS with every array right after every call (void kernels, "arrays only":
the gate's read-back against oracle_mem.sh's C), rule-CLEAN, bits EQUIVALENT, ffmux-clean, on nextpnr a18
(8eb763d9512916cd).** Predicted 24 / 24 build and every draw right, at most 2 lost to non-ordering causes: 0 lost.
Every deps-list controller kept the program-order chain (deps.txt: "every access its list names is on this
controller's one program-order chain").

| kernel | LUTs (s1..s4) | call latency sum, ns (s1..s4) |
|---|---|---|
| atax | 2286 2283 2258 2275 | 37344 35736 34854 35712 |
| divergent_paths | 610 613 615 612 | 9312 8922 9168 8952 |
| loop_array | 1311 1316 1312 1311 | 1650 1662 1698 1692 |
| test_memory_9 | 1039 1035 1025 1035 | 870 840 852 828 |
| test_smallbound | 697 681 687 689 | 792 768 786 816 |
| while_loop_1 | 693 692 694 691 | 930 912 1008 954 |

Not shown: a Dynamatic ratio (its default build of these six has an LSQ, which the vendored tree cannot export; below);
silicon. The negative control is RTL's (above): removing the chain alone breaks loop_array / test_memory_9.

### The farm request (research/cluster/requests/memorder_cov.sh, filed 2026-12-05)

The six that pass RTL x placer seeds 1-4 = 24 tasks, 2 cores, 32G, 720 min each (flow v18's values): flow v18's body and
environment unchanged except (a) the force-mc fixture copied over build/frontend/K/comp/ in the task's own checkout,
(b) AUTO_PROVED_RW unset (cache_v11.tsv has no memo for these fixtures; md5s: atax 78d0a4f24ef41d0a565ef3268af5a0d7,
divergent_paths 438b4d885b46e2d78c565caf2233d115, loop_array e0e1cdf699cf6d64f3a52d3a844b1331, test_memory_9
2204ddaa9d1effea854b78fa55f9e751, test_smallbound 62d2d0eb986a774918f6a7205d5fd720, while_loop_1
19e766ad4443a42dc80efbe5f2d7d7e2), (c) its own state dir. It refuses to run if bdc/emit.py lacks the rule. Needs committed
with it: bdc/emit.py, research/data/memorder/fixtures/, research/data/suite/vec/{K}.hex, research/data/suite/dynsrc/{K}/.

### Joining the suite against Dynamatic with its LSQ

bdc's side is ready once the farm's routed GLS passes: kernels.txt rows, the force-mc fixture as the kernel's frontend
fixture (the request's copy step, or an opt-in fixture override in suite_one.sh), vectors and C as above. Dynamatic's
side is not: by default these six get an LSQ, and research/tools/suite/dynamatic_est.py refuses `lsq` ("LSQ kernels ...
are not simulated"), dyn_export.py exports no generator entry for it, and Dynamatic's rtl-config builds it with
tools/backend/lsq-generator-python (VHDL), which the vendored tree does not carry. Needed, in order: that generator at the
vendored build's commit; dyn_export.py calling it for `handshake.lsq`; a VHDL path (ghdl/nvc for dyn_vsim.py, a VHDL
front end for yosys in dyn_route.sh) or a checked Verilog translation; and the LSQ's cycles, either modelled in
dynamatic_est.py or taken from the simulation. Then dyn_all.sh's rows as for every other kernel. Not a substitute:
Dynamatic's own force-mc circuit (it is not what Dynamatic builds, and its MC does not order a read-after-write across
iterations, so loop_array / test_memory_9 could compute wrong values there).

### What bears on steps 2 and 3 (not done)

- Every deps list in these 39 fixtures has `loopDepth : 0, distance : 0`; only `isActive` varies. This build's analysis
  says WHICH pairs may conflict, not at what distance, so step 3 can use the absence of a pair, never a distance.
- Where a one-entry store buffer pays: atax's y and bicg's s are read-modify-written once per inner iteration at a new
  index (the RAW is carried by the outer loop), so the load of k+1 and the store of k almost never share an address --
  the buffer would let them overlap. loop_array and test_memory_9 are distance-1 recurrences: the addresses are equal on
  every iteration, so the buffer must forward every time or it buys nothing.
- The chain makes a block's accesses to one controller mutually exclusive by construction; for the 14 `mc:>2` tests, a
  program-order chain over all of a block's accessors would need no N-way arbiter among them (only the host slot and
  other blocks' accessors). And the 11 tests refused by the rule need the chain across blocks (a memory token steered and
  merged with the control flow; the naive cross-block chain deadlocked on binary_search). Both are coverage levers larger
  than the store buffer.

### image_resize, step 2's named candidate: the store buffer is not its lever (2026-12-05, one route's graph)
image_resize is 1.84x Dynamatic in the headline (flow v16, GLS edge); v19 / v20 do not change it (v20 s1 = v18's route,
bq_image_resize_1, sdf 24458c60). Full-stack dump at the band column + eventgraph.py: **P = 21443 ps, CHECK PASS, critical
cycle 48 arcs, 1 token.** The cycle (cycdecomp.py, cycle_wire.py --hops, whatif.py report; rise / fall ps):
uaddi0 (the four fused adds of the LOAD's address, 4709 / 1995) -> n64 -> uload0 -> the port's read for slot s0 (7301 / 0;
the fall is already off the cycle, memfastfall 0) -> z -> the fork uload0_uztok (470 / 470) -> ulink_n_dataResult captures
(943 / 943) -> the load's hold rises (its net is n54_ack: uaddi0 passes its z_ack to its inputs) -> ulink_n61 (1053 / 1053)
-> uaddi0. That is the load's own four-phase ring with the address computation on it. **The store is not on it:** with
BDC_MEM_TOKLINK the store already takes the load's token through a latch (ulink_uload0_toklink), and Dynamatic gives
image_resize plain controllers (no deps), so a load of k+1 already issues while the store of k waits. Step 2 would add
nothing here.
What the graph says about storage (search.py --all-sites --sd 3 --dack 1, 71 modelled sites; whatif.py):
- a stage between uaddi0 and the load's address (n64; no bdc knob builds one: a BDC_STORE_OPLINK for loads) 20174 (-5.9 %);
  then a stage on the store loop-token ring's mux output (n_slt_mux_mem_controller1) 18980 (-11.5 % in all); the next
  gains < 300 ps. depth:ulink_n_dataResult:2 alone 20801 (-3.0 %).
- every falling arc free (the two-phase bound) 18692 (-12.8 %); R-only floor 10850 (the loop control ring), F-only 8907.
So no set of storage stages reaches 1.5x (about -18.5 % at the same per-call cost); the best is -11.5 %. What would: taking
the RAM round trip (7.3 ns, a third of P) off the per-iteration ring, i.e. two loads in flight -- unrolling with both loads on
one RAM port and both stores on the other (four accessors: refused today, bdc's port takes two) or a load station that
accepts its next address while its access is in flight (a new cell). Not built; one route's graph, not a claim at the
evidence standard. Files: research/tools/eventgraph on /tmp's dump (not kept: 2.3 GB).

### Step 3: the chain across blocks (BDC_MEM_XBLOCK, opt-in prototype, 2026-12-07)
A program-order token per controller that follows the control flow (mux at each block's entry, steer at its exit).
24 force-mc tests that bdc refused now emit, and pass 437 / 437 memtb runs. The negative control as briefed cannot fail,
because the per-block join and the station hold already order them; it fails on 4 kernels only once those are also
removed. No route. See xblock/README.md.

### Files

research/tools/memorder/survey.sh (fixtures + deps lists + today's emit), emitcheck.sh (the rule on every fixture +
byte-identity), vecs.sh (vectors, C copies, UB checks), rtl.sh (coverage + negative control); research/data/memorder/
fixtures/*.mlir (the seven accepted force-mc fixtures), emitcheck.txt, rtl/*.txt.
