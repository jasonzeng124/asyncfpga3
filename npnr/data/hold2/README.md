# hold2: the hold binary made safe for the current flow (nextpnr.sdf every sizer round)

## The problem

`npnr-rcsz` (M1b, `npnr/data/rcsz`), and so `npnr-hold` on top of it, stopped writing `<round>/nextpnr.sdf` in the
in-place sizer whenever its in-process xray write succeeded (`xilinx/line_size.cc` `sizerWrite()`: written only if the
write failed or with `NEXTPNR_SIZER_SDF=1`). research's `size_step.sh` as it stands (unpatched; research lands
`npnr/patches/rc/size_step.patch` only together with M5) ignores `NEXTPNR_XRAY_STAMP` and runs
`xray_delay.py --sdf <round>/nextpnr.sdf`, which then does not exist: the step fails, and with it every sized build.
So any binary with rcsz in it broke the current flow.

## The change

nextpnr local branch `npnr-hold2` = `npnr-hold` (74a3471c) + one commit, **6948f601** (2 files, +11 / -9):

- `xilinx/line_size.cc` `sizerWrite()`: after the in-process xray files (when the writer is set), `nextpnr.sdf` is
  written every round, in the order `NEXTPNR_SIZER_SDF=1` had (`write_xray()` then `writeSDF()`); the
  `NEXTPNR_SIZER_SDF` knob and the `remove_file(nextpnr.sdf)` branch are gone. The file's header comment says so.
- `xilinx/arch.h`: `sizerWrite`'s declaration comment (it said nextpnr.sdf was not needed after a write).

Nothing else changes. With the unpatched step, `xray_delay.py` runs as before and rewrites `xray.sdf` / `arcs.tsv` /
`xray.log` over nextpnr's in-process ones (the same arcs: M1b's checks); `xray.stamp` is left in the round dir and
`NEXTPNR_XRAY_STAMP` is set for the step, both ignored. With the patched step, `xray_delay.py` is skipped as in M1b.
The order is the one M1b's `cl_b` / `hn_b` / `cl_rp_chk` / `hn_rp_chk` ran (all with `NEXTPNR_SIZER_SDF=1`), whose
routes equal a21's: the listing pass interns the same IdStrings `writeSDF` does, so the second pass adds none.

Cost: with the unpatched step the in-process write is pure overhead (0.5-2.4 s a round on countloop, 2-8 s on horner
x8, +0.3-0.9 GB RSS while the step runs; M1b README "Times"); `NEXTPNR_SIZER_XRAY=0` turns it off (route unchanged,
M1b's `cl_rp_off`). With the patched step the round still saves ~14 s (countloop) minus 0.5 s for nextpnr.sdf.
research's tip (1d10bad24f) `size_step.sh` differs from 08a7630309's (the one run here) only in the race step's failure
handling; it still runs `xray_delay.py --sdf nextpnr.sdf` unconditionally, and `size_step.patch` applies to it.

- Patch: `repo/npnr/patches/hold2/npnr-async-timing.patch` = `git diff e79c6b16 npnr-hold2` (a21 + M1 + M1b + hold +
  this), 22 files, +8609 / -15, sha256 `c0b7f2cd27c0f5eda3e88770a5eefc0ed0b0a76baee52f3c26038c89170c1c7d`.
  The farm's source path checked locally: upstream bfdeaf7c + `patches/nextpnr-xilinx-*.patch` in the request's order +
  this patch = `npnr-hold2`'s tree, all 1037 files identical (`diff -r`).
- Build: `build/dev` incremental (`build/dev-npnr-hold2.log`, 41 objects, 4m51s at -j2); `tc/hold2` made by
  `mk_tc_hold2.sh` (a copy of `scratch/hold/mk_tc_hold.sh`). nextpnr sha256
  `98f599d9970042e93f9aa3f1c4fc62cf24c1c102213e4ea8cdc13923ec893b5c`.
  Its version string reads `0.9.2-153-gf1581f16` (as tc/hold's: build/dev's cmake was configured at npnr-rcsz's head
  and not re-run), so a routed JSON's `"creator"` line differs from tc/rc's / tc/a21's; route md5s below of routed
  JSONs written by other binaries are taken without that line (`sed 2d`).

## Checks

Predictions first (`PREDICT.txt`). All local, nice 10, each flow under `scratch/arm.lock`; countloop s1 =
`npnr/data/cyc/specs/countloop_s1.spec` (INPLACE=1) built by `npnr/data/cyc/rebuild_variant_ip.sh`, as M1b's `cl_a`
was.

**Binary.** `TC=~/dev2/proj/afpga-npnr/tc/hold2 cells/verify/toolchain.sh` (from `wt/v29`): 10 ok, 0 MISSING, rc 0.
Hold literal `hold_fix: same-clock flop hold repaired by an INT-tile detour` (`strings -a | grep -cF`): tc/hold2 1,
tc/a21 (10a41c44) 0, the installed binary (6460a077) 0. `NEXTPNR_SIZER_SDF`: in tc/hold 1, in tc/hold2 0.

**Lanes** (research 08a7630309; reference `cl_a` = a21's lane, `runs/rcsz/cl_a`: sdf 254909f6, routed.untrimmed
02521783 (3c593165 without its creator line), fasm e4aa7797):

| lane | step | env | rc, wall | rounds | final sdf | routed.untrimmed (w/o creator) | fasm |
|---|---|---|---|---|---|---|---|
| `h2_off` | unpatched (7a3c4ff0) | - | 0, 1548 s | short 47, 9, 36, 2, clean 0; 509 elements; 91.15 MHz | 254909f6 | 76e14a0a (3c593165) | e4aa7797 |
| `h2_fix` | unpatched | NEXTPNR_HOLD_FIX=1 | 0, 1399 s | the same | f3055d1b | 38a03805 | 7372a3a0 |
| `h2_pat` | patched (8e72a380) | - | 0, 1324 s | the same | 254909f6 | 76e14a0a (3c593165) | e4aa7797 |

- `h2_off` = a21's route: final sdf and fasm = cl_a's, routed JSON = cl_a's but for the version line. nextpnr wrote
  the xray files in-process every round (`sizer: round N: xray in-process ...`, 3.7 s for the 5 rounds) and
  nextpnr.sdf; the unpatched step ignored the stamp and ran `xray_delay.py` (no "in-process" line in any sizer.log);
  each round's arcs.tsv (xray_delay.py's) == cl_a's, and r1's nextpnr.sdf == cl_a's r1.
- `h2_pat` = `h2_off` to the byte (routed JSON whole-file equal; every round's nextpnr.sdf equal). The patched step
  took nextpnr's in-process files every round (`size_step: xray.sdf / arcs.tsv from nextpnr in-process (stamp ...)` in
  each r<N>/sizer.log); those in-process arcs.tsv == cl_a's xray_delay.py arcs.tsv, every round.
- `h2_fix`: the same 5 sizer rounds (arcs.tsv == cl_a's every round), then the repair: `hold_fix: 1 failing endpoints
  before, 0 after; 1 detours on 1 nets [bridge_i.sync_o_reql[0]]; nextpnr bench clock 91.15 -> 91.15 MHz; 2.6 s`.
  The failing pair `slice$10491/D <- slice$10490/Q` -33.0 ps (data 798, hold 262, capture clock 545/604/621); the arc
  to LUT A5: FAST_MIN 87 -> 228 ps (need +33), SLOW_MAX 275 -> 694 (+419), other sinks +0, 1 -> 4 pips. Final route =
  the hold helper's replay `runs/hold/clA_fix2` to the byte (sdf f3055d1b, routed 38a03805, fasm 7372a3a0; same
  version line).
- **hold_fast.py** (`scratch/hold/ref_hold.sh`: xray_delay.py with XRAY_DB_ORDER=1 -> clock_crpr.py -> hold_fast.py
  --crpr, U = 0): `h2_off` 1 of 3585 < 0, worst -33.0 ps at `slice$10491/D` <- `slice$10490/Q`, FAIL; `h2_fix` 0 of
  3585 < 0, worst +14.0 ps (`slice$10356/D`), PASS.
- **Only the detour differs** (`scratch/hold/route_cmp.py`, `runs/hold2/route_cmp_off_fix.txt`): `h2_off` vs `h2_fix`:
  13508 nets, 1 route differs as element sets (0 under bridge_i.udut.), 0 cells differ; `bridge_i.sync_o_reql[0]`: -1
  element (`INT_L_X12Y28/LOGIC_OUTS_L0->IMUX_L8`) +4 (`LOGIC_OUTS_L0 -> INT_L_X12Y29/NE2A0 -> INT_R_X13Y29/SL1BEG0 ->
  INT_L_X12Y27/WL1END3 -> INT_L_X12Y28/IMUX_L8`). `clA_fix2` vs `h2_fix`: 0 nets differ.
- nextpnr's in-flow report against hold_fast.py endpoint by endpoint (`scratch/hold/hold_dump.py` +
  `cmp_report.py`, `runs/hold2/cmp_before.txt` / `cmp_after.txt`): before (vs `h2_off`'s route) and after (vs
  `h2_fix`'s): 3585 endpoints each, 0 values differ in any column, max |diff| 0 ps, same failing set (1 / 0).

**The farm gate, locally** (the request's proof: `research/tools/suite/board_rebuild.sh
research/data/suite/board/v14_1b/binary_search.spec` with TC=tc/hold2, from a claude/npnr checkout at 2e3d37d14e):
`board_rebuild: sdf 27c6fabb, not 49bac850: NOT the route judged (do not use it)` -- the line the request's
gate greps for (a18's desktop route; board_rebuild exits 1 by design, the spec's SDF being the v14 farm route), bench
clock 91.02 MHz (a18 / x34: 91.02); board_rebuild checks `cells/verify/toolchain.sh` first and went on.
`runs/hold2/gate_repro.txt`; it ran after another session's lane released the lock (07:27-07:37 UTC).

**Predictions against the outcome:** P0 right (41 objects in 4m51s, faster than the 10-15 min guessed). P1 right but
for one md5: routed.untrimmed is 76e14a0a, not 02521783, only because of the binary's version line in the JSON's
`creator` (without it 3c593165 = cl_a's); sdf, fasm, rounds, per-round arcs.tsv as predicted; 1548 s. P2 right in
every number (the repair took 2.6 s). P3 right (the same version-line caveat). P4 right.

## Files

- `PREDICT.txt` (written before the runs), `README.md`.
- `mk_tc_hold2.sh` makes tc/hold2; `lane_h2.sh SPEC NAME TC RES [VAR=VALUE...]` = `scratch/rcsz/lane_sz.sh` with its
  bulk in `runs/hold2/NAME` plus a per-round table (files, arcs.tsv vs cl_a's, the step's in-process line);
  `queue.sh` the runs above, one after the other, each flow under `scratch/arm.lock`, nice 10.
- `np_build_hold2.sh`: the farm build request draft (not filed).
- Bulk in `runs/hold2/` (not backed up; delete when hold2 lands or is dropped; remove its worktrees with
  `git worktree remove --force`): `res` (research 08a7630309, unpatched step), `resb` (the same + size_step.patch),
  `gate` (claude/npnr 2e3d37d14e, for the gate run), each a git worktree with `build/frontend` copied in;
  lane dirs `h2_off`, `h2_fix`, `h2_pat` (each with a lane worktree `lane/wt/vb_lane`), `ref_off`, `ref_fix`,
  `gate_runs` (worktree `wt/bq`), `gate_repro.txt`, `queue.log`, `route_cmp_*.txt`, `cmp_before.txt` /
  `cmp_after.txt`. `queue.log.failed1`: the first start failed in seconds (the new checkouts lacked `build/frontend`,
  which lane2.sh copies; copied from `runs/rcsz/res` / `resb`, identical to cl_a's); its stale lane worktree entries
  were removed with `git worktree remove --force`, and `lane_h2.sh` / `queue.sh` now remove a NAME's old worktree
  that way before `rm -rf`.

## The farm request draft (`scratch/hold2/np_build_hold2.sh`) against `np_build_sel2.sh`

Not filed (not in `npnr/cluster/requests/`, not pushed). Everything else is `np_build_sel2.sh` unchanged (the same
source path, patches/ order, cmake flags, shadow toolchain layout, scrub, the binary_search proof gate and its
`rm -rf $DST` on a miss). Differences:

- header: what hold2 is, `NEXTPNR_HOLD_FIX` / `NEXTPNR_HOLD_CHECK` unset = a21's routes, the hold fingerprint,
  branch npnr-hold2 6948f601, patch sha256 c0b7f2cd27c0f5ed, desktop tc/hold2 98f599d9970042e9 and the local checks;
- `V=hold2`; the patch path `npnr/patches/hold2/npnr-async-timing.patch` (apply and log);
- a new gate after toolchain.sh: the hold literal in the built binary (`strings -a | grep -qF`), else
  `hold fingerprint MISSING`, `rm -rf $DST`, exit 1; on success `hold fingerprint: ok` in summary.txt.

Before filing: commit `npnr/patches/hold2/npnr-async-timing.patch` (sha256 above) and this README as
`npnr/data/hold2/README.md` (the header points there), then copy the draft into `npnr/cluster/requests/`.
The farm's source path was rebuilt locally and gives npnr-hold2's tree (see The change).

```diff
--- npnr/cluster/requests/np_build_sel2.sh
+++ scratch/hold2/np_build_hold2.sh (draft)
@@ -1,21 +1,26 @@
 #!/bin/bash
 #CLUSTER array=1 cores=8 mem=16G time=90
-# npnr: build nextpnr sel2 on the farm image, as a shadow toolchain $SHARED/npnr/tc/sel2 (the image's toolchain as
-# symlinks, this binary in place of nextpnr-xilinx, its own export.sh). sel2 = a21 + the selecting cycle pass, with an
-# independent review's fixes (npnr/data/cyc/sel/REVIEW.md). With NEXTPNR_CYCLE=<cmd> (npnr/data/cyc/cycle_step.sh),
-# after the in-place sizer nextpnr times its route (p_corner worst), re-places on the same seed with that route's
-# critical-cycle nets at weight 8, routes, sizes and times again. It ships pass 2 iff its sizer ends with fewer short
-# rows, or as many and a lower P; pass 1 ships on a tie, on any pass-2 failure or exception, and when 2.2 x the time
-# so far exceeds the flow's PNR_TIMEOUT. A non-EQUIVALENT route is never measured as good. Each step's files and the
-# losing pass's sizer files are deleted (cyc/ ~0.5 MB per build). Unset, sel2 is a21. It serves np_sel_a/b (fixed v29
-# specs) and np_self_a/b (the full v29 flow). It supersedes np_build_sel (filed before the review; never used).
-# nextpnr branch npnr-sel2 c113f55a, patch npnr/patches/sel2/npnr-async-timing.patch sha256 839ff0f52607c14f.
-# Desktop tc/sel2 3a9fabc4ffbf6eaa: countloop s1 ships pass 2 = cw8's route to the byte; bare tests of every path
-# (npnr/data/cyc/sel/README.md).
-# Proof (gates "ready"): every toolchain.sh fingerprint, and flow v14's binary_search s1 rebuilt with the sizer off
-# giving a18's route to the byte (np_build_a18's gate: the desktop x34 route, sdf 27c6fabb, bench clock 91.02 MHz).
+# npnr: build nextpnr hold2 on the farm image, as a shadow toolchain $SHARED/npnr/tc/hold2 (the image's toolchain as
+# symlinks, this binary in place of nextpnr-xilinx, its own export.sh). hold2 = a21 + M1 (prjxray's RC delays in C++,
+# npnr/data/rc) + M1b (each in-place sizer round's xray.sdf / arcs.tsv / xray.log written in-process, npnr/data/rcsz)
+# + the opt-in post-route hold repair (research's ask, FOR-NPNR 12-23 03:41; npnr/data/hold) + one compat change:
+# nextpnr.sdf is written every sizer round, so research's current size_step.sh (unpatched: it ignores
+# NEXTPNR_XRAY_STAMP) runs xray_delay.py on it as before; with npnr/patches/rc/size_step.patch the step takes the
+# in-process files instead. No sel2 in it.
+# NEXTPNR_HOLD_FIX and NEXTPNR_HOLD_CHECK unset = a21's routes (the hold code is not entered). NEXTPNR_HOLD_FIX=1: after
+# routing (after the sizer's last round), every same-clock flop -> flop / RAM pair failing hold at the fast corner
+# (hold_fast.py's numbers: FAST_MIN data, CRPR, U = 0) gets an INT-tile detour on its last routed arc; nothing else is
+# re-routed. Fingerprint literal, logged first: "hold_fix: same-clock flop hold repaired by an INT-tile detour".
+# nextpnr branch npnr-hold2 6948f601, patch npnr/patches/hold2/npnr-async-timing.patch sha256 c0b7f2cd27c0f5ed.
+# Desktop tc/hold2 98f599d9970042e9 (npnr/data/hold2/README.md): countloop s1 in the flow's in-place lane with
+# research's unpatched size_step.sh gives a21's route (sdf 254909f6, fasm e4aa7797); with NEXTPNR_HOLD_FIX=1 one
+# detour on one net (no kernel net), hold_fast.py 1 FAIL (-33 ps) -> 0 (worst +14 ps), bench clock 91.15 MHz both;
+# with the patched step a21's route again.
+# Proof (gates "ready"): every toolchain.sh fingerprint, the hold fingerprint in the binary, and flow v14's
+# binary_search s1 rebuilt with the sizer off giving a18's route to the byte (np_build_a18's gate: the desktop x34
+# route, sdf 27c6fabb, bench clock 91.02 MHz).
 set -uo pipefail
-V=sel2
+V=hold2
 DST=$SHARED/npnr/tc/$V
 R=$(pwd)
 J=${JOBS:-8}
@@ -54,8 +59,8 @@
 else
   log "no git tree at $NS: cannot make a pristine source"; exit 1
 fi
-(cd "$SRC" && git apply --whitespace=nowarn "$R/npnr/patches/sel2/npnr-async-timing.patch") || { log "npnr patch FAILED"; exit 1; }
-log "npnr patch applied ($(sha256sum < "$R/npnr/patches/sel2/npnr-async-timing.patch" | cut -c1-16))"
+(cd "$SRC" && git apply --whitespace=nowarn "$R/npnr/patches/hold2/npnr-async-timing.patch") || { log "npnr patch FAILED"; exit 1; }
+log "npnr patch applied ($(sha256sum < "$R/npnr/patches/hold2/npnr-async-timing.patch" | cut -c1-16))"
 sed -i 's/foreach (PyVer 3 36 37 38 39 310 311 312)/foreach (PyVer 3 36 37 38 39 310 311 312 313 314)/' "$SRC/CMakeLists.txt"
 PYPIN=""
 BPY=$(ls /usr/lib/*/libboost_python3*.so 2>/dev/null | head -1 | sed -E 's/.*libboost_python3([0-9]+)\.so$/\1/')
@@ -83,6 +88,10 @@
 TC=$DST BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1; rc=$?
 log "toolchain.sh rc $rc: $(grep -c '^  ok' "$OUT/toolchain.txt") ok, $(grep -c MISSING "$OUT/toolchain.txt") missing"
 [ $rc -eq 0 ] || exit 1
+# the hold repair is in this binary (its fingerprint literal: not in a21, nor in the unpatched toolchain)
+HFP="hold_fix: same-clock flop hold repaired by an INT-tile detour"
+strings -a "$DST/openxc7/bin/nextpnr-xilinx" | grep -qF -- "$HFP" || { log "hold fingerprint MISSING: do not use $V"; rm -rf "$DST"; exit 1; }
+log "hold fingerprint: ok"
 # the proof: the desktop's route on this tree, to the byte
 export BQ_RUNS=$RUNS/bq BQ_LANE=bq
 TC=$DST ALLOW_SLOW=1 research/tools/suite/board_rebuild.sh research/data/suite/board/v14_1b/binary_search.spec > "$OUT/repro.txt" 2>&1
```
