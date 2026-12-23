# clocked: which npnr nextpnr changes act on a clocked (Dynamatic) netlist

The owner's program (npnr/PROGRAM.md, 2026-12-22 23:18, last bullet): "Research will route Dynamatic with npnr_a18 too;
when it asks, say which of your patches could act on a clocked netlist, and how to check they do nothing there."
Research now routes Dynamatic's clocked kernels with npnr_a21 (about 1500 routes) and will A/B v34 next.

Predictions: `PREDICT.txt`, written before any route. All of them came out as written (see the end).

## Short answer for research

1. **a21 is not neutral on a clocked netlist.** With no `NEXTPNR_*` variable set, four of its parts act on every
   design, Dynamatic's included. So a21's Dynamatic routes are different routes from the image's: different placement
   and different routing.
   - **A, the placers' delay estimate.** `predictDelay` returns the judge-fitted `async_wire_estimate`. That changes
     the SA refinement after HeAP, and so the placement. Off with `NEXTPNR_ASYNC_PREDICT=0`.
   - **B, router2's crit_weight.** Critical arcs route for delay. Off with `NEXTPNR_ROUTER_CRITW=0`.
   - **C, the LUT input pins' site-pin delays in the router's costs.** There is no off switch.
   - **D, the pre-route A6 pass, run on the clocked STA's criticalities.** On mul_example s2 it moved 253 inputs to
     A6 and swapped 28, out of 470 lone LUT6s. On share_test_2 s1 it moved 338 and swapped 48, out of 915. There is
     no off switch.
   - **E, report only.** nextpnr's printed Fmax now includes the pin delays. So the "nextpnr Fmax" that build38.sh
     writes into route.txt on an a21 route cannot be compared with an image route's.
     - Example: the base route of mul_example s2 reads 140.83 MHz pin-blind and 112.51 MHz pin-inclusive.
2. **Checked on two Dynamatic routes:** mul_example s2 x2, with 12 DSP48E1 and 2 RAMB18, and share_test_2 s1 x2,
   with 9 registered DSP48E1 and 2 RAMB18.
   - The installed binary gives the same route as tc/base, and its Fmax equals the image route's record.
   - a21 differs from base.
   - The a21 build with A-D switched off by env gives base's route byte for byte, FASM and SDF. So A-D are the whole
     difference.
   - Each of the four, alone on base, changes the route. B, C and D leave the placement as it is (identical placer
     logs) and change only the routing; A changes the placement.
3. **Nothing else in a21 acts there.**
   - Template-free DPATH and the handshake criticality touch only nets whose driver is named `bridge_i.udut.*`; the
     log prints all counts 0.
   - The event-graph parts need `NEXTPNR_ASYNC_GRAPH`, the sizer needs `NEXTPNR_SIZER`, and the other knobs need their
     own env vars.
   - Re-place in process, and the strict legaliser's chain fallback, run only where the image's binary would have
     stopped with an ERROR.
4. **v34 and v34b with no env give a21's route byte for byte** on both routes, which are also the farm's a21 rows.
   - **hold3 is the only v34 part meant to act on a clocked netlist,** and it needs `NEXTPNR_HOLD_FIX=1`.
     `NEXTPNR_HOLD_CHECK=1` only checks.
   - Everything else v34 adds needs `NEXTPNR_SIZER`, `NEXTPNR_CYCLE` or `NEXTPNR_NET_WEIGHTS`: the in-process C++
     round, the C++ race check, rc / rcsz, and sel2's cycle pass.
5. **How research can check a route.**
   - **v34 with no env:** fasm_md5 and npsdf_md5 equal the a21 row, and nextpnr's log has no `hold_fix`, `sizer:`,
     `cycle:`, `cw:` or `re-place:` line.
   - **a21's own effect on a route:** the log lines in the table below. The `LUT A6:` counts show D, and
     `router2: critical arcs route for delay` shows B. C is always there, and A has no line.
6. **Research's "a18off" arm (critw=0, predict=0) is not the image's route,** because C and D stay on.
   - Checked: the a21 build with only A and B off reproduces research's r174_a18off Fmax, 91.71 MHz, on
     share_test_2 s1, and its route is neither base's nor a21's.
   - To route Dynamatic the way the image does, use the image's binary. An a21 build would need two more env
     off-switches (the bisect build's 12 lines, `a21k.diff`) to reproduce it; on both routes that gives base byte for
     byte.

**Intended or a side effect?**
- **C and D are intended.** They are model fixes the owner fixed as constants in a17/a18 ("a fix is just fixed").
  - The site-pin delays are real on any design, and dyn_sta charges them.
  - On a clocked netlist they make the router pin-aware and put each lone LUT6's most critical input on A6.
- **A and B are on for Dynamatic by side effect.**
  - Their own comments say "by default with an event-graph template". c5000ecf (a18) made the template-free mode the
    default for every design without a template. With it, `async_timing_requested()`, the default for both knobs,
    became true on Dynamatic.
  - The async flow saw no change, because it already set `NEXTPNR_ASYNC_DPATH` / `_DPATH_ALL`, which turned the same
    mode on.
  - A's estimate was fitted on async kernels' control arcs. B is upstream router2's crit_weight form, applied here to
    the clocked criticality. Neither was chosen for clocked netlists.
- **The evidence on what A+B do to Dynamatic** is research's own a18 vs a18off routes
  (research/data/static/evidence/ab_a18_routes.txt).
- **nextpnr's own pin-inclusive figures** for the two routes here: base 112.51 / 88.28 MHz, a21 121.91 / 94.21 MHz.
  These are one seed and nextpnr's own model; research's dyn_sta columns are the measure.

## The changes, part by part

"Base" is the installed binary's source: nextpnr e79c6b16 = upstream bfdeaf7c + asyncfpga3's patches/.
- Those patches are DSP48E1 constant pins and AREG, the LUT pin map, LUT permutation sinks, const sinks, FF timing,
  PLACE_WEIGHT, RLOC groups and the Python bindings.
- They are in the installed binary, the image's and a21 alike, so they are not a difference here. The DSP48E1 encoding
  fixes are among them.

a21 and v34:
- a21 is 47 commits on e79c6b16 (`git log e79c6b16..npnr-a21`; patches/a21 = `git diff e79c6b16 npnr-a21`).
- a18 is c5000ecf, and a21 = a18 + 30f037cb.
- v34 adds 30 commits (`git log npnr-a21..npnr-v34`): rc, rcsz, rulec, m5, m6, hold, hold2, hold3, cyc, sel, sel2 and
  c25046da.
- File:line references are to the branch named in the row.

"Acts on clocked?" asks this: with research's environment and a Dynamatic netlist, can the part change the placement,
the route, the FASM or the SDF?
- **Research's environment:** no NEXTPNR_* variable set. dynsta_route.sh unsets NEXTPNR_ROUTER_CRITW and
  NEXTPNR_ASYNC_PREDICT unless an arm sets them.
- **No Dynamatic cell is named `bridge_i.udut.*`.** wrap38.py's top is `dynsil_top`, and no exported Verilog file
  contains `bridge_i` or `udut`.
- **Dynamatic has no delay lines** (`.chain.g[`).

### a21 (e79c6b16..30f037cb): parts that act on every design

| part | commits (first patch set) | what it does | trigger | acts on clocked? (code) | how to check it does nothing | checked on the two Dynamatic routes |
|---|---|---|---|---|---|---|
| **A** placement delay estimate | 03601c87 (a11 chain), fit in async_wire_estimate; default-on for every design since c5000ecf (a18) | `Arch::predictDelay` returns the judge-fitted estimate (prjxray Elmore at the flow column, fitted on async kernels' control arcs) for every slice-to-slice connection, instead of nextpnr's own; the pre-route criticalities and the SA refinement's timing cost read it (on both routes here HeAP's own iterations logged the same figures; the refinement differed) | `NEXTPNR_ASYNC_PREDICT`, default `async_timing_requested()`, which is true whenever `NEXTPNR_ASYNC_GRAPH` is unset because `tf_on()` is | **YES.** xilinx/arch.cc:829-835 (default from async_timing_requested()), common/async_timing.cc:125-132 (tf_on() = no template), :991-995, :1188-1228 (any net with both ends on slices) | no log line. `NEXTPNR_ASYNC_PREDICT=0` restores the native estimate | acts: "A only" != base on both routes; it changes placement (the SA refinement after HeAP) |
| **B** router2 crit_weight | 155cafb6 (a11 chain); default-on for every design since c5000ecf | congestion, history and own-net reuse costs of an arc scale by max(0.05, 1 - crit^2): critical arcs route for delay | `NEXTPNR_ROUTER_CRITW`, default `timing_driven && async_timing_requested()` (true, as for A) | **YES.** common/router2.cc:1565-1566; crit = the clocked STA's criticality | log `router2: critical arcs route for delay (crit_weight = ...)` absent. `NEXTPNR_ROUTER_CRITW=0` turns it off | line present on a21 / v34 / v34b; "B only" != base on both routes |
| **C** LUT input pin delays in the router | 39fdab6f (env, a11 chain); constant since c5000ecf | while router2 runs, the site wire of physical pin A1..A6 carries its prjxray site-pin delay (516, 507, 344, 284, 112, 5 ps), so the router picks cheap physical pins | none: `lutPinDelayOn()` returns true (xilinx/arch.h:1435) | **YES**, every design. xilinx/arch.cc:2735-2736 (setupLutPinWires before routing), :2784 (lut_pin_routing = true around router2), xilinx/arch.h:1058-1071 (getWireDelay) | log `LUT pin delays: N LUT input pin wires ...` is always there; no off switch in a21 / v34 | line present (192 LUT input pin wires per tile type, 0 nodal); "C only" != base on both routes |
| C' A6 closed to used 5LUT sites | 39fdab6f; constant since c5000ecf | a permutation pip from physical A6 to another logical pin is unavailable when the slot's 5LUT is used | `lutPinDelayOn()` | **no**: the chipdb has no permutation pip from physical A6 (xilinx/arch.h:1237) | the same log line ends `0 permutation pips from A6 to another pin` | `0 permutation pips from A6 to another pin` on every a21-family run: the rule never applies |
| **D** A6 pass | 39fdab6f (env); constant since c5000ecf | before routing, each LUT alone in its LUT6 slot gets its most critical input (crit > 0.05, from get_criticalities: the clocked STA here) on A6, moved or swapped; X_ORIG_PORT moves with it, so the INIT is the same function | none (xilinx/arch.cc:2737, assignCriticalA6 at :2564) | **YES** when any lone LUT6 has an input above 0.05 that is not already on A6 | log `LUT A6: N LUTs alone ...; moved to A6 on M, swapped with A6's on K`: nothing only if M = K = 0 | mul_example 470 / 253 / 28, share_test_2 915 / 338 / 48 (alone / moved / swapped); "D only" != base on both routes |
| **E** pin-inclusive final report | f356a8ab, 982fb685 (a15); knob gone in 89755ec3 | the final timing analysis charges the pin delays of C | every router2 run | report only: FASM and SDF unchanged by it (lut_pin_routing is reset before the writers; xilinx/arch.cc:2814-2823). But pnr.log's `Max frequency for clock 'clk'` is pin-inclusive, and build38.sh copies it into route.txt as "nextpnr Fmax" | log `Final timing analysis: each LUT input pin's site-pin delay charged` | line present. The same route (base) reads 140.83 pin-blind (base binary) and 112.51 pin-inclusive (a21k, A-D off); share_test_2 112.65 / 88.28 |

### a21: parts gated by an env var, a name pattern, or an ERROR the base binary would have stopped on

| part | commits | what it does | trigger | acts on clocked? (code) | how to check it does nothing | checked |
|---|---|---|---|---|---|---|
| template-free DPATH and handshake criticality | defe8207, dbfd4466, 99e8ed9f, cafcc117, 4906393e, 206b95d7, 81a905ad, 59cc851b; constants (k 1, all lines, ctrl 0.95) since c5000ecf | every delay line's data cone timed; connections on the path that sets a line's length, and every handshake connection, get criticality | runs on every get_criticalities() call when no template is given (common/timing.cc:1150, async_timing.cc:1287-1290) | **no**: it touches only nets whose driver is named `bridge_i.udut.*` (async_timing.cc:116-120, :934-942, :952-975) and units with a `.chain.g[` line (:902-923); data_path_crit returns at :553 with no such cell | log `async-dpath: template-free: call 1: 0 units with a delay line, data closure 0 cells, 0 data-path connections at 1.00 x 1.00, 0 handshake connections at 0.95` (all counts 0) | every call on every a21-family run: all counts 0 (180 lines on 32 runs) |
| event-graph template timing | 03601c87, 155cafb6 (ASYNC_REFINE, ASYNC_DATA), e7b174e6 (RDISC), 256fd35d, d6da94be (ARCDUMP); 68d8714c reverted by e1d7901a | cycle-time criticality from a timed event graph; refinement pass; arc dumps | `NEXTPNR_ASYNC_GRAPH=file` (and NEXTPNR_ASYNC_REFINE / _DATA / _RDISC / _ARCDUMP with it) | no: load() fails without the variable (async_timing.cc:134-141); async_refine and async_period return (:1451-1454, :1230-1233) | no `async-timing:` / `async-refine:` line | no such line on any arm |
| direct pips, EST2 | 3fe4fce4, 405b84ea, b4d1e1c7, fc82a628 (a12, a13) | direct LOGIC_OUTS -> IMUX pips in the estimate and the A6 pass; SA moves onto them; a refitted estimate | `NEXTPNR_DIRECT`, `NEXTPNR_DIRECT_MOVES`, `NEXTPNR_EST2` | no (direct_on() / est2_on() read the variables; direct_report returns at async_timing.cc:1132-1133) | no `direct pips (NEXTPNR_DIRECT)` / `SA refinement: direct-pip moves` line | none |
| NO_LUT5 | bb83b57b | the tile check rejects an O6-driving LUT on a 5LUT bel | `NEXTPNR_NO_LUT5>0` | no (xilinx/arch_place.cc:429) | no `post-place repair: ... (NEXTPNR_NO_LUT5` line | none |
| placer knobs | 51bd0af4, 81a905ad; arch.cc's HeAP knobs | NEXTPNR_PLACER, NEXTPNR_REFINE_TEMP, NEXTPNR_REFINE_LAMBDA / _CRIT_EXP, NEXTPNR_HEAP_CRIT_EXP / _TIMING_WEIGHT | each its variable | no (xilinx/arch.cc:876-889; common/placer1.cc:343-366) | no `SA refinement annealed` / `SA refinement: lambda` line | none |
| in-place delay-line sizer | 9b987322, 5e5902c5, 11d4b2de, 09f8e865, 2f8a7396, 880d0b4d, f88248b8, 89755ec3 (a15-a17) | sizes the kernel's delay lines after routing and re-routes the touched nets; router2 keep_routed; fixupRouting(lut_perm_only) | `NEXTPNR_SIZER` or `NEXTPNR_SIZE_SET` (xilinx/arch.cc:2801); keep_routed is set only by the sizer | no (and a Dynamatic netlist has no lines to size) | no `sizer:` line | none |
| f862cdc1 router2 route_net | f862cdc1 | a comment and braces on the "already legally routed" test | - | no: no behaviour change | - | - |
| NEXTPNR_R2_BINDLOG | 11d4b2de | logs a failed bind | the variable | no: log only | - | - |
| re-place in process | ba582277, 52fa1bb4, 89755ec3 | the whole run starts again from the input netlist on seed S + 100k (k = 1..7) | a `replace_request_exception`: the sizer's bench-clock miss, or placer1's post-placement validity check that base turns into an ERROR (common/placer1.cc:541-547, common/command.cc:425-447) | only where the base binary would have stopped with `post-placement validity check failed` (ERROR); a21 then routes seed S+100 instead | no `re-place:` line | no `re-place:` line on any run |
| strict legaliser chain fallback | 30f037cb (a21) | a chain the random legaliser cannot fit takes the nearest free fit, else every chain of its type is packed column by column | only where base stops with `Unable to find legal placement` (common/placer_heap.cc:1183-1193) | only where base would have failed (DSP cascades). Caveat: A can change a21's placement, so in principle a21 can enter it where base would not, and its first stage (scan) logs nothing | the compaction logs `legaliser: no free fit for chain`; the scan has no line (a gap: a log line would make it checkable) | no `legaliser:` or `Unable to find legal` line on any run; base placed both routes |
| router pin knobs | c79e2f00, reverted by 61f0d8b1 | - | - | not in a21 | - | - |
| plumbing | timing_analysis(fmax_out), Python initialised once (command.cc) | - | - | no | - | - |

### v34 (npnr-a21..npnr-v34): what it adds

| part | commits | what it does | trigger | acts on clocked? (code) | how to check it does nothing | checked |
|---|---|---|---|---|---|---|
| **hold repair** (hold, hold2, hold3) | 69ac3555, 74a3471c, 6948f601, c60657e0, 22b20282 | after fixupRouting, a fast-corner hold check (prjxray RC model, registered DSP48E1 arcs, exact CRPR); with FIX, failing endpoints get detours on INT wires | `Arch::holdFix()` returns unless `NEXTPNR_HOLD_FIX` or `NEXTPNR_HOLD_CHECK` is set and not "0" (xilinx/hold_fix.cc:1543-1547, called at xilinx/arch.cc:2809) | **YES, by design, with NEXTPNR_HOLD_FIX=1.** NEXTPNR_HOLD_CHECK=1 alone only checks and logs (hold_fix.cc:1434-1435) | off: no `hold_fix` line. On: `hold_fix: N failing endpoints before, 0 after; D detours on D nets`; nothing failing: `hold_fix: nothing to repair` and the FASM is a21's (data/holddyn: share_test_2 s1) | off: no `hold_fix` line (v34, v34b); CHECK: route = a21, mul_example 13 < 0 (worst -186.0 ps), share_test_2 0; FIX: mul_example 13 detours (fasm 4c9d7a44fa27 = data/v34 (d)), share_test_2 `nothing to repair` (route = a21) |
| prjxray RC model in C++ (rc, rcsz) | 68ec3a01, 0cf44eb3, 4a0e2c53, 23574b2a, f1581f16 | xray_delay.py ported (xilinx/xray_rc*.cc); the sizer writes its xray files in-process | called by the sizer round and hold_fix only; main.cc's NEXTPNR_XRAY_SDF hook exists only in a test build (NPNR_TEST_HOOKS) | no | - | - |
| rule and races in C++, in-process round (rulec M2-M4, m5, m6, c25046da) | 43f3161c ... a3cf0df5, 76ddd9b2, b9b49184, f5d7eda6, 685ce2e9, f59f67fc, c25046da | the sizer's round in-process (always, inside the sizer) | `NEXTPNR_SIZER` (xilinx/line_size.cc:860; route() at xilinx/arch.cc:2801) | no | no `sizer:` line | none |
| cycle pass (cyc, sel, sel2) and named net weights | 7a8bcf0b, e1068723, c113f55a | after the sizer, re-place with the critical cycle's nets weighted and ship the better of two routes (a fork); NEXTPNR_NET_WEIGHTS reader | `NEXTPNR_CYCLE=<cmd>` (xilinx/arch.cc:2805-2806, line_size.cc:1263-1266); `NEXTPNR_NET_WEIGHTS` (common/place_common.cc:59) | no | no `cycle:` / `cw:` / `net weights:` line | none |
| test hooks | c25046da | forced failures, negative controls | compiled only with -DNPNR_TEST_HOOKS=ON (xilinx/family.cmake); the flow build reads none of those variables | no | - | - |

v34b (npnr-v34..npnr-v34b: M5b merge, racemc_sd0, residue tolerance, NEXTPNR_NET_WEIGHTS removed) changes only the
sizer's round and removes the weights reader. Not in v34 or v34b: m5c / m5c2 / m5d (sosize), m7 (rule speed), cw,
dpen, spr (springs, scratch), a19, a20.

## Route comparisons

Every route below is nextpnr alone on build38.sh's synthesized netlist of the route (one netlist per kernel, made with
tc/a21), with build38.sh's arguments: `--ignore-loops --seed S --freq 250 --timing-allow-fail`.
- **fasm / SDF:** md5 prefixes of nextpnr's output.
- **npsdf:** the SDF with the task directory replaced by `OUT`, as dynsta_route.sh computes it, so it compares with the
  farm's dynsta_a21 rows.
- **Fmax:** nextpnr's last `Max frequency for clock 'clk'`. It is pin-blind on base and the installed binary, and
  pin-inclusive (E) on every a21-family binary.
- **A6:** the `LUT A6:` line's three counts.
- **Bisect arms:** "a21k, X only" has the other three parts off by env; "a21k, X off" turns off only X.

**Harness:** build38.sh itself with tc/a21 gives the farm's a21 rows on both routes.
- mul_example s2: fasm e71f3953af2f, npsdf cae4c5558502 (results/dynsta_a21b/152).
- share_test_2 s1: fasm b5eb1f6247fe, npsdf e4fb5c8d1ef6 (results/dynsta_a21b/174).
- Lines: `build38_152.txt`, `build38_174.txt`.

**mul_example s2 x2 (task 152)**

| arm | nextpnr sha256 | env | fasm | SDF | npsdf | Fmax (last report) | LUT A6 alone/moved/swapped | same as |
|---|---|---|---|---|---|---|---|---|
| tc/base (e79c6b16) | 5d295050dc255e6c | - | 78bb191138de | a6c587535d4b | 537d74115a0b | 140.83 | - | != a21; Fmax = image record |
| installed binary | 6460a0773a673b7d | - | 78bb191138de | a6c587535d4b | 537d74115a0b | 140.83 | - | **= base**; != a21; Fmax = image record |
| tc/a21 | 10a41c442f07c798 | - | e71f3953af2f | f36add51cabf | cae4c5558502 | 121.91 | 470/253/28 | != base; farm a21 row: fasm =, npsdf = |
| tc/v34 | 271b1f679c753ccf | - | e71f3953af2f | f36add51cabf | cae4c5558502 | 121.91 | 470/253/28 | != base; **= a21**; farm a21 row: fasm =, npsdf = |
| tc/v34b | c40156b7cee341a2 | - | e71f3953af2f | f36add51cabf | cae4c5558502 | 121.91 | 470/253/28 | != base; **= a21**; farm a21 row: fasm =, npsdf = |
| a21k | 724d77c3dd15ea17 | - | e71f3953af2f | f36add51cabf | cae4c5558502 | 121.91 | 470/253/28 | != base; **= a21**; farm a21 row: fasm =, npsdf = |
| a21k, A B C D off | 724d77c3dd15ea17 | ASYNC_PREDICT=0 ROUTER_CRITW=0 LUT_PIN_DELAY=0 LUT_A6=0 | 78bb191138de | a6c587535d4b | 537d74115a0b | 112.51 | off | **= base**; != a21 |
| a21k, A only | 724d77c3dd15ea17 | ROUTER_CRITW=0 LUT_PIN_DELAY=0 LUT_A6=0 | c9c3c0425e55 | 574d8c514500 | f8e2ae07757b | 112.99 | off | != base; != a21 |
| a21k, B only | 724d77c3dd15ea17 | ASYNC_PREDICT=0 LUT_PIN_DELAY=0 LUT_A6=0 | daaa1c945d98 | 69aa813235b7 | fb4692e291c1 | 116.06 | off | != base; != a21 |
| a21k, C only | 724d77c3dd15ea17 | ASYNC_PREDICT=0 ROUTER_CRITW=0 LUT_A6=0 | 4a1635be5f0c | 71728fa6f623 | 54f1dc40f575 | 108.54 | off | != base; != a21 |
| a21k, D only | 724d77c3dd15ea17 | ASYNC_PREDICT=0 ROUTER_CRITW=0 LUT_PIN_DELAY=0 | 4fa5dbeab900 | 19468780c450 | 7249f7cd22bf | 122.40 | 470/253/28 | != base; != a21 |
| a21k, A off | 724d77c3dd15ea17 | ASYNC_PREDICT=0 | be2f4c27a3b9 | 3edda46f974b | 2ad9c1fff17d | 128.50 | 470/253/28 | != base; != a21 |
| a21k, B off | 724d77c3dd15ea17 | ROUTER_CRITW=0 | 44383aef4020 | a5c8c952df65 | ce282dcd14dc | 119.18 | 470/253/28 | != base; != a21 |
| a21k, C off | 724d77c3dd15ea17 | LUT_PIN_DELAY=0 | bc6854226d96 | 7b279af2d965 | 7b9a44364bf3 | 115.96 | 470/253/28 | != base; != a21 |
| a21k, D off | 724d77c3dd15ea17 | LUT_A6=0 | cef97a804920 | d800917bc58e | d657505426c2 | 117.04 | off | != base; != a21 |
| a21k, A B off (= research's a18off) | 724d77c3dd15ea17 | ASYNC_PREDICT=0 ROUTER_CRITW=0 | 82d0be04cb32 | 4c5a637dbf59 | caa4bed725d4 | 116.10 | 470/253/28 | != base; != a21 |
| tc/v34, NEXTPNR_HOLD_CHECK=1 | 271b1f679c753ccf | HOLD_CHECK=1 | e71f3953af2f | f36add51cabf | cae4c5558502 | 121.91 | 470/253/28 | != base; **= a21**; farm a21 row: fasm =, npsdf = |
| tc/v34, NEXTPNR_HOLD_FIX=1 | 271b1f679c753ccf | HOLD_FIX=1 | 4c9d7a44fa27 | a0323e268b76 | 109ddf327078 | 121.91 | 470/253/28 | != base; != a21; farm a21 row: fasm !=, npsdf != |

**share_test_2 s1 x2 (task 174)**

| arm | nextpnr sha256 | env | fasm | SDF | npsdf | Fmax (last report) | LUT A6 alone/moved/swapped | same as |
|---|---|---|---|---|---|---|---|---|
| tc/base (e79c6b16) | 5d295050dc255e6c | - | 5670670bc3a9 | 7bd3f68e742d | 5ba435e712b1 | 112.65 | - | != a21; Fmax = image record |
| installed binary | 6460a0773a673b7d | - | 5670670bc3a9 | 7bd3f68e742d | 5ba435e712b1 | 112.65 | - | **= base**; != a21; Fmax = image record |
| tc/a21 | 10a41c442f07c798 | - | b5eb1f6247fe | bb8dcf5b6f2b | e4fb5c8d1ef6 | 94.21 | 915/338/48 | != base; farm a21 row: fasm =, npsdf = |
| tc/v34 | 271b1f679c753ccf | - | b5eb1f6247fe | bb8dcf5b6f2b | e4fb5c8d1ef6 | 94.21 | 915/338/48 | != base; **= a21**; farm a21 row: fasm =, npsdf = |
| tc/v34b | c40156b7cee341a2 | - | b5eb1f6247fe | bb8dcf5b6f2b | e4fb5c8d1ef6 | 94.21 | 915/338/48 | != base; **= a21**; farm a21 row: fasm =, npsdf = |
| a21k | 724d77c3dd15ea17 | - | b5eb1f6247fe | bb8dcf5b6f2b | e4fb5c8d1ef6 | 94.21 | 915/338/48 | != base; **= a21**; farm a21 row: fasm =, npsdf = |
| a21k, A B C D off | 724d77c3dd15ea17 | ASYNC_PREDICT=0 ROUTER_CRITW=0 LUT_PIN_DELAY=0 LUT_A6=0 | 5670670bc3a9 | 7bd3f68e742d | 5ba435e712b1 | 88.28 | off | **= base**; != a21 |
| a21k, A only | 724d77c3dd15ea17 | ROUTER_CRITW=0 LUT_PIN_DELAY=0 LUT_A6=0 | 267d3e530978 | d6ed8a3b5ae7 | ec4dd6740b74 | 80.37 | off | != base; != a21 |
| a21k, B only | 724d77c3dd15ea17 | ASYNC_PREDICT=0 LUT_PIN_DELAY=0 LUT_A6=0 | 49532812d2b2 | 969c823c2dcc | f43a026cf793 | 88.78 | off | != base; != a21 |
| a21k, C only | 724d77c3dd15ea17 | ASYNC_PREDICT=0 ROUTER_CRITW=0 LUT_A6=0 | 425ca0c225bc | 814a63dd6f70 | 1096388cbb14 | 84.03 | off | != base; != a21 |
| a21k, D only | 724d77c3dd15ea17 | ASYNC_PREDICT=0 ROUTER_CRITW=0 LUT_PIN_DELAY=0 | f3f1f2c421d8 | bc293e973891 | 7a8d6d1bec5f | 93.66 | 915/338/49 | != base; != a21 |
| a21k, A off | 724d77c3dd15ea17 | ASYNC_PREDICT=0 | d075c560a371 | 7c0584962e78 | 8f3aeed0fec2 | 98.10 | 915/338/49 | != base; != a21 |
| a21k, B off | 724d77c3dd15ea17 | ROUTER_CRITW=0 | 2462b0dff821 | 55955076d7be | beb4b345b8b8 | 87.31 | 915/338/48 | != base; != a21 |
| a21k, C off | 724d77c3dd15ea17 | LUT_PIN_DELAY=0 | c4b1db60f239 | 8a8f240b1d95 | 562ba4687944 | 93.40 | 915/338/48 | != base; != a21 |
| a21k, D off | 724d77c3dd15ea17 | LUT_A6=0 | 5eb02ccf7322 | 723da0501e5d | 5c080f7494ab | 86.01 | off | != base; != a21 |
| a21k, A B off (= research's a18off) | 724d77c3dd15ea17 | ASYNC_PREDICT=0 ROUTER_CRITW=0 | e842a06cde8b | 4623863159ae | 9f8c984d0752 | 91.71 | 915/338/49 | != base; != a21 |
| tc/v34, NEXTPNR_HOLD_CHECK=1 | 271b1f679c753ccf | HOLD_CHECK=1 | b5eb1f6247fe | bb8dcf5b6f2b | e4fb5c8d1ef6 | 94.21 | 915/338/48 | != base; **= a21**; farm a21 row: fasm =, npsdf = |
| tc/v34, NEXTPNR_HOLD_FIX=1 | 271b1f679c753ccf | HOLD_FIX=1 | b5eb1f6247fe | bb8dcf5b6f2b | e4fb5c8d1ef6 | 94.21 | 915/338/48 | != base; **= a21**; farm a21 row: fasm =, npsdf = |

**Notes on the tables.**
- **mul_example s2 with NEXTPNR_HOLD_FIX=1:** fasm 4c9d7a44fa27 and npsdf 109ddf327078. These equal data/v34's check
  (d) fix run and hold3's m152_h3.
  - Log: `13 failing endpoints before, 0 after; 13 detours on 13 nets`.
  - The fix changes the route, as designed. With CHECK only the route is a21's, and the log reports
    `before: 2135 hold checks timed ..., 13 < 0, worst exact slack -186.0 ps at mem_a_1/DIADI8`.
  - share_test_2 s1: `0 < 0, worst exact slack 2.0 ps`, then `hold_fix: nothing to repair`, and the route is a21's.
  - Lines: `hold_lines.txt`.
- **Placement.**
  - The placer logs of base and of "B only", "C only" and "D only" are identical: they change only the routing (D
    also the LUT pin assignment).
  - With A on, HeAP's iterations log the same figures, but the SA refinement after HeAP differs (its timing cost
    reads predictDelay): mul_example ends at wirelen 38995 / timing cost 59, base at 38572 / 70.
- **FASM lines that differ from base** (sorted diff, both sides):
  - mul_example: a21 35116, A only 34617, B only 10292, C only 12410, D only 11058.
  - share_test_2: a21 56541, A only 55572, B only 18403, C only 23678, D only 21757.
- **Absent on all 36 runs:** `re-place:`, `legaliser: no free fit`, `Unable to find legal`, `post-placement validity`,
  `sizer:`, `cycle:`, `cw: `, `net weights:`, `async-timing:`, `async-refine:`, `direct pips`, `NEXTPNR_NO_LUT5`,
  `SA refinement annealed`, `SA refinement: lambda`.
  - `hold_fix` appears only on the two HOLD arms.
  - Every `async-dpath: template-free` line, 180 of them on the 32 a21-family runs, reads "0 units ..., data
    closure 0 cells, 0 data-path connections ..., 0 handshake connections".
- **The a21 log lines,** copied in `a21_lines_152.txt` and `a21_lines_174.txt`:
  - `LUT pin delays: 192 LUT input pin wires (per tile type) and 0 nodal ones ...; 0 permutation pips from A6 to
    another pin`
  - `LUT A6: 470 LUTs alone in their LUT6 slot; most critical input moved to A6 on 253, swapped with A6's on 28`
    (share_test_2: 915 / 338 / 48)
  - `router2: critical arcs route for delay (crit_weight = max(0.05, 1 - crit^2))`
  - `Final timing analysis: each LUT input pin's site-pin delay charged`
- **Research's a18off arm** is "a21k, A B off" here. On share_test_2 s1 its Fmax, 91.71 MHz, is research's r174_a18off
  figure (research/data/static/evidence/ab_a18_routes.txt), and its route is neither base's nor a21's.
  - Research's a18 default arm reads 94.21 MHz, a21's value. That fits a21 = a18 + a legaliser change that this
    route never enters.

## Bisect

The a21 vs base difference is fully explained by A-D. On both routes the following hold:
- With all four off, the a21 build gives base's FASM and SDF byte for byte.
- With none off, it gives a21's FASM and SDF byte for byte.
- Each part alone, and each part removed alone, gives a route that is neither base's nor a21's.

Whether each part is intended is answered in the short answer: C and D are intended model fixes, A and B are side
effects of c5000ecf. None of them is a DSP or bitstream-correctness fix: those are in base.

## How the routes were made (scripts in this folder)

- `stage.sh`: data/holddyn/stage.sh cut to the two kernels. Research tree `runs/clocked/rtree` = a git worktree of the
  repo at ec1908c88c (dynsta_a21a's commit) + the 9 dynsta patches (patch-set md5 b52ce8af1757, C-locale order), the
  desktop's Dynamatic (read only; `DYNAMATIC_DIR` set, which the estimator needs), share_test_2's fixture from
  364c012d0b as in holddyn. Every manifest line checks except the two path-only ones (est.txt's `fixture:` line,
  mul_example's export.log), as in holddyn's P0.
- `queue.sh`: everything else, under one hold of scratch/arm.lock at nice 10, one job at a time.
  - build38.sh with TC=tc/a21 per route, laid out as dynsta_route.sh lays it out (`t152/dyn38/mul_example_s2`), so
    npsdf (nextpnr's SDF with the task directory replaced by `OUT`) is comparable with the farm's rows.
  - then nextpnr alone on build38's synthesized netlist (`route/dynsil_top.json`, `.xdc`), with build38.sh's
    arguments: `--ignore-loops --seed S --freq 250 --timing-allow-fail`, chipdb = tc/base's (the installed one).
    Every `NEXTPNR_*` variable is unset first; an arm's env is set only for its nextpnr.
  - one line per arm in `results.tsv` (copied here); `tables.py results.tsv` renders the route tables above.
- The bisect build `a21k`: `git archive npnr-a21` + two env off-switches in xilinx/arch.cc's route() (not committed
  anywhere; the diff is the 12 lines shown in `a21k.diff`), built with the installed build's cmake flags,
  `make -j2`, sha256 724d77c3dd15ea17. With no env it is a21 (checked above).

## Predictions against results (PREDICT.txt)

- **P1** (build38.sh with tc/a21 = the farm's a21 rows): right on both routes.
- **P2** (nextpnr alone with tc/a21 = build38.sh's a21 route): right.
- **P3** (installed = tc/base; Fmax = the image record, 140.83 / 112.65 MHz): right.
- **P4** (a21 != base, by parts A-D): right; A6 counts 253 + 28 and 338 + 48.
- **P5** (the log lines; DPATH counts 0; 0 A6 permutation pips; no re-place / legaliser / sizer / cw / cycle /
  hold_fix line): right.
- **P6** (v34 = v34b = a21 with no env): right on both routes.
- **P7** (a21k = a21; all four off = base; each alone and each removed differ): right.
- **P8-P10** were added after P1-P7 came out and before their runs:
  - P8, research's a18off = a21k A B off: right, 91.71 MHz on share_test_2 s1.
  - P9, HOLD_CHECK only checks: right.
  - P10, HOLD_FIX = v34 (d) on mul_example, nothing to repair on share_test_2: right.

## Storage

`runs/clocked` (not backed up) is about 0.9 GB.
- **The two route builds** (`t152`, `t174`) and the 36 nextpnr runs (`np/N/ARM`): their .json / .sdf / .bit files
  are deleted, with md5s and sizes kept in `runs/clocked/outputs.md5`. The pnr.log and np.fasm files stay.
- **`rtree`** (331 MB): a git worktree of the repo. Remove it with
  `git -C repo worktree remove --force runs/clocked/rtree`.
- **`build-a21k`** (451 MB, the bisect build) and **`src-a21k`**: delete them when this is landed.
