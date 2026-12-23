# Hold repair in nextpnr-xilinx (research's ask, FOR-NPNR 2026-12-23 03:41 UTC)

Opt-in post-route hold check and repair for same-clock flop -> flop (and flop -> RAM) connections at the fast corner.
Branch `npnr-hold` (local, never pushed) of the nextpnr worktree, from `npnr-rcsz` (f1581f16): commits 69ac3555 and
74a3471c. Patch for the repo: `repo/npnr/patches/hold/npnr-async-timing.patch` = `git diff e79c6b16 npnr-hold` (the
whole stack: a21 + M1 + M1b + hold). The hold part alone is `scratch/hold/hold-only.patch` (`git diff f1581f16
npnr-hold`, 6 files, +1420/-31). Shadow toolchain `tc/hold`: nextpnr sha256 `656ac2a91021a18d...`.

## How to use

| variable | effect |
|---|---|
| `NEXTPNR_HOLD_CHECK=1` | after routing (after the sizer's last round and `fixupRouting()`, on the route nextpnr writes) run the check and log it; the route is not touched |
| `NEXTPNR_HOLD_FIX=1` | the check, then the repair, then the check again |
| `NEXTPNR_HOLD_REPORT=<f>` | every endpoint as TSV: `<f>` (before), `<f>.after.tsv` (after the repair); same columns as `hold_dump.py` |
| `NEXTPNR_HOLD_PLANT_HOLD=<ps>` | negative control: every hold value read as `<ps>` |
| `NEXTPNR_HOLD_DB_ORDER=0` | the delay model without the ORDER rule (default on, as research runs `xray_delay.py` with `XRAY_DB_ORDER=1`) |
| `NEXTPNR_HOLD_MARGIN` (0 ps), `_DEPTH` (5 pips), `_BOX` (3 tiles), `_ROUNDS` (8), `_EXCLUDE=<net prefix>` | repair knobs |

Neither variable set: the code is not entered (the binary routes as `npnr-rcsz` does). The sizer's in-process
model keeps the default options (no ORDER rule); only the hold check and the M1 test hook (`NEXTPNR_XRAY_SDF` with
`XRAY_DB_ORDER=1`) use it. Fingerprint literal, logged
first: `hold_fix: same-clock flop hold repaired by an INT-tile detour`. Log lines: `hold_fix: before: ...`, one
`hold_fix:   FAIL ...` per failing endpoint, one `hold_fix: round N: ...` per detour (FAST_MIN / FAST_MAX / SLOW_MIN /
SLOW_MAX before -> after, the other sinks' SLOW_MAX change, old and new pips) or a `Warning: hold_fix: ...` when no
detour is found, `hold_fix: after round N: ...`, nextpnr's own Fmax before and after, and a summary line
`hold_fix: N failing endpoints before, M after; K detours on X nets [...]; nextpnr bench clock A -> B MHz; T s`.

## How paths and slack are computed (and where they match hold_fast.py)

The check is hold_fast.py's (research/tools/static at ec1908c88c + the dynsta patches), on the same numbers:

1. **Delays.** M1's in-process port of `xray_delay.py` (`xray_rc_core`) lists the route (the listing pass the sizer
   already uses), giving the `xray.sdf` text and the `arcs.tsv` rows. New here: `Options::db_order`, research's ORDER
   rule (`XRAY_DB_ORDER=1`: per corner sort min/max, then FAST capped by SLOW), applied to element intrinsics and to
   the timing SDF's IOPATH entries, not to routing-bel RBIC values, as the patched `xray_delay.py` does. The M1 test
   hook (`NEXTPNR_XRAY_SDF`) also honours `XRAY_DB_ORDER=1` now, which is how it was checked against Python.
2. **Parse.** The SDF text is parsed as hold_fast.py parses `xray.sdf` (dyn_sta.py's tokenizer, unescaping, pin
   split, its clock-pin set CK/CLK/C/CLKARDCLK/CLKBWRCLK): INTERCONNECT and IOPATH arcs at FAST_MIN, SETUPHOLD hold
   values, the launch arcs (clock pin -> Q).
3. **Clock.** The clock tree from PS7 FCLKCLK through the BUFGCTRL: per clock pin the FAST_MIN, "crpr" and FAST_MAX
   arrivals, with the FAST_MAX taken from the same pass's arcs rows, as hold_fast.py takes them from `arcs.tsv`.
4. **Common-path credit.** clock_crpr.py's: the element paths of the BUFGCTRL output net's RC tree
   (`NetRc::pathElements`, new), each element's spread = round(FAST_MAX x 1000) - round(FAST_MIN x 1000), credit of a
   (launch, capture) pair = the sum over their shared prefix.
5. **Slack.** Per capture pin: the earliest data arrival over launches (a Dijkstra on FAST_MIN), then hold_fast.py's
   `crpr_exact()`: a reverse search bounded by dist + leg spread finds the launch with the least exact slack;
   slack = data - (capture clock crpr arrival - credit(launch, capture) + hold + U), U = 0.

**Agreement, every endpoint, all columns** (exact, same, data, hold, the three clock arrivals): 0 values differ, max
|diff| 0 ps, same failing set, same worst launch, on every route compared:

| route | endpoints | failing | worst | compared with |
|---|---|---|---|---|
| horner x8 s2 (hn_a, sdf 5378bc4f), before | 3585 | 1 | -21.0 ps `slice$8920/D <- slice$8919/Q` | research's B_hold_txt (-21.0, FAIL) |
| horner, after repair | 3585 | 0 | +34.0 ps | hold_fast.py on the written route |
| countloop x4 s1 (cl_a, sdf 254909f6), before | 3585 | 1 | -33.0 ps `slice$10491/D <- slice$10490/Q` | hold_fast.py |
| countloop, after | 3585 | 0 | +14.0 ps | hold_fast.py |
| Dynamatic branchloop s1 (a21 route), before | 2970 | 2 | -32.0 ps `slice$5353/D <- slice$5011/Q`; -21.0 `slice$5195/D <- slice$5405/Q` | hold_fast.py, raw and sanitized names; census row 14 (-32.0, 2 pairs: 1 kernel->wrapper, 1 wrapper->kernel) |
| branchloop, after | 2970 | 0 | +1.0 ps (`slice$5352/D`, +1.0 before too) | hold_fast.py, raw and sanitized |

The ORDER-rule model is bit-exact with the patched `xray_delay.py` on horner: the hook's SDF and arcs.tsv are
byte-identical to research's (`compare.py`: 459962 arcs, all four corners equal). Without `db_order` the model still
equals the unpatched `xray_delay.py` (the sizer's per-round arcs.tsv of the replay are byte-identical to hn_a's).

## The repair

For each failing endpoint, the path the exact search found (launch Q -> ... -> capture D) is walked back to its last
routed arc whose route has an INT-tile pip; one arc per (net, sink) with the largest need. On that arc:

- T = the destination wire of the arc's last INT-tile routing pip (the IMUX feeding the pin);
- B = the first wire above T that other sinks share, or where the INT routing starts (a wire not driven by an INT-tile
  pip, e.g. LOGIC_OUTS from the CLB). Only the wires T..B (exclusive) are ripped; locked routing is refused.
- Candidates: an iterative-deepening backward search from T over free INT-tile wires (buffered tile-routing pips,
  `checkPipAvail`, not global, HLONG or VLONG, not reserved by another net, within 3 tiles of T), ending on any wire of
  the net's remaining tree. Each candidate is bound, timed exactly (M1's RC model of the whole net, four corners),
  unbound.
- Choice: the least SLOW_MAX among candidates with FAST_MIN >= old + need + margin (ties: FAST_MIN, then fewer pips).
  None: the original pips are put back and a warning is logged.
- Then the whole check runs again; up to 8 rounds.

Nothing else is re-routed: no other net is ripped, so other nets keep their routes by construction.

## Results (tc/hold 656ac2a9, local, nice 10, one flow at a time)

Each run below re-runs the flow's nextpnr on the shipped route's inputs: same netlist, seed, frequency; for horner and
countloop the in-place sizer replaying the lane's rounds (`replay_hold.sh` / `replay_hold_cl.sh`); for branchloop
research's build38/gls38 (rtree = ec1908c88c + 9 dynsta patches) with the local Dynamatic frontend. The replays
reproduce the shipped routes exactly (check-only horner: final SDF 5378bc4f, every net's route equal).

| design | detours | arc FAST_MIN | arc SLOW_MAX (setup cost) | other sinks' SLOW_MAX | hold after (hold_fast.py) | endpoints worse | nets changed | equivalence |
|---|---|---|---|---|---|---|---|---|
| horner x8 s2 | 1: bridge_i.sig[0] -> LUT A5 | 99 -> 215 ps (need +21) | 287 -> 618 (+331) | +1 ps | 0 FAIL, worst +34.0 | 0 (1 better: -21 -> +95) | 1 (0 kernel) | EQUIVALENT (fasm2net + fasm_equiv) |
| countloop x4 s1 | 1: bridge_i.sync_o_reql[0] -> LUT A5 | 87 -> 228 (need +33) | 275 -> 694 (+419) | +0 | 0 FAIL, worst +14.0 | 0 (1 better: -33 -> +108) | 1 (0 kernel) | EQUIVALENT |
| branchloop s1 | 2: v_start -> LUT A5 (wrapper); dut.buffer37.dataReg[3] -> LUT A5 (kernel) | 99 -> 212 (+21); 89 -> 202 (+32) | 287 -> 580 (+293); 282 -> 574 (+292) | +1; +0 | 0 FAIL, worst +1.0 | 0 (5 better) | 2 (1 kernel: the failing pair's own net) | EQUIVALENT (gls38), fasm_audit PASS |

The repair took 12.4 s (horner; 18.5 s in a run under a heavier load; two nextpnr timing reports included), 7.2 s
(countloop), 1.3 s (branchloop). One check
pass is SDF listing 0.3-4.4 s plus the check 0.1-2.9 s.

**Setup cost.** Every detour adds 290-420 ps SLOW_MAX on its arc (the smallest detours found that reach the need are
3-4 pips, +113-141 ps FAST_MIN, against needs of 21-33 ps; SLOW_MAX scales about 2.6x). None of these arcs is near
critical:
- nextpnr's own Fmax (LUT pin delays charged): horner 83.47 -> 83.47 MHz, countloop 91.15 -> 91.15, branchloop
  85.76 -> 85.76.
- branchloop, research's sign-off STA (`dyn_sta.py --signoff slow` on the sanitized SDF): period 13367.0 -> 13367.0 ps,
  with exact CRPR 13191.0 -> 13191.0 ps (= census row 14's sta_so_slow / sta_so_crpr).
- horner and countloop, the repaired path's own slow-corner setup slack (`setup_path.py`: launch clock + clk->Q +
  arcs at SLOW_MAX, capture clock SLOW_MIN, no CRPR, 12048 ps period): horner 11095 -> 10764 ps, countloop 11107 ->
  10688 ps. `dyn_sta.py` refuses these bench designs (the asynchronous kernel's DSP arcs lie on combinational cycles).

**Negative control.** `NEXTPNR_HOLD_CHECK=1 NEXTPNR_HOLD_PLANT_HOLD=0` on horner: 0 of 3585 fail (worst +241.0 ps at
the same endpoint, = -21 + 262), route unchanged (final SDF 5378bc4f). With the fix off the same check reports the
-21 ps pair (the "before" line of every run; check-only mode leaves the route untouched).

**Predictions** (`PREDICT.txt`, written first): P1 agreement, P2 ORDER bit-exact, P5 only the detoured net changes, P6
negative control: right. P3: one detour on bridge_i.sig[0] and 0 FAIL after, right; 4 pips and +116 ps, not the 2-3
pips and +21-60 ps predicted. P4: bench clock unchanged, right; the arc's SLOW_MAX grew by +331 ps, not 40-120. P7:
the check is 7 s per pass on horner, not 3-6.

## Limits and what is left

- **Granularity.** The smallest detour found is 3-4 pips (+113-141 ps FAST_MIN). A finer step (a single bounce through
  a BYP/FAN wire of the same tile, ~+30-50 ps) would cost less setup; the search allows it but did not find one that
  reached the need in these tiles. `NEXTPNR_HOLD_MARGIN` adds a margin on top of the need.
- **Registered DSPs.** The C++ model lacks the dynsta patch's registered-DSP arcs (`XRAY_DSP_REG`): on a design with
  registered DSP48E1s the check would miss DSP launch/capture pairs. Horner, countloop and branchloop have none.
- **Only INT-tile routing on the arc is changed.** An endpoint whose path has no INT pip (CLB-internal) cannot be
  repaired; it is logged ("no detourable arc left on its path"). Not seen here.
- **The detour can land the arc in a shared INT tile's congestion**; the search only takes free wires, so it never
  creates conflicts, but a full-device design may find fewer candidates.
- **Not done:** a farm run over the suite at four seeds; a board test of a repaired bitstream (never claim the board:
  research's queue would do it); per-endpoint margin policy (U > 0).

## Files (in `~/dev2/proj/afpga-npnr/scratch/hold/`)

- `PREDICT.txt` predictions; `README.md` this file; `hold-only.patch` the hold commits alone.
- `ref_hold.sh ROUTED SDF OUT` research's calculator (xray_delay.py with XRAY_DB_ORDER=1 -> clock_crpr.py ->
  hold_fast.py --crpr, U = 0); `hold_dump.py` its per-endpoint TSV in the C++ report's format; `cmp_report.py PY C`
  endpoint-by-endpoint comparison.
- `replay_hold.sh` / `replay_hold_cl.sh NAME [VAR=VALUE]` horner / countloop replays with tc/hold; `dyn_build.sh NAME
  TC [VAR=VALUE]` the Dynamatic branchloop build + gls38 gates + reference check; `equiv.sh` fasm2net + fasm_equiv;
  `route_cmp.py A B [PREFIX]` per-net route diff; `setup_path.py` one path's slow-corner setup slack; `mk_tc_hold.sh`.
- Bulk in `runs/hold/` (not backed up; delete when this lands or is dropped): `hnA_fix/` (horner, with `ref/` =
  hold_fast.py on the repaired route and `equiv/`), `hnA_fix2/` (the final binary's horner run: final SDF, FASM and
  routed JSON byte-identical to `hnA_fix/`'s, so its checks stand; logs and reports only), `clA_fix2/` (countloop, with
  `ref/` and `equiv/`), `dyn/dyn_fix2/` and `dyn/dyn_a21/` (branchloop repaired and the a21 baseline, each with `ref/`,
  `ref_san/`, gls38's gates and the sign-off STA), `hnB_negctl/` (negative control + the ORDER-model comparison),
  `ref_hn_a/`, `ref_cl_a/` (hold_fast.py on the shipped routes). `rtree/`, `ref/`, `dynfront/` are throwaway trees
  (research's tree at ec1908c88c + the dynsta patches; the local Dynamatic frontend's export of branchloop). The first
  binary (3fe0bcf0) repaired horner identically but found no detour on countloop and on one branchloop pair (a lone
  FF -> LUT arc with no fanout branch: it ripped up to the CLB output and found no INT path back); 74a3471c fixed that.
