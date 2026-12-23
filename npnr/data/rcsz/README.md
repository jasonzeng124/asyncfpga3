# rcsz / M1b: M1's delay layer inside the sizer's rounds

Milestone M1b of `npnr/PROGRAM.md`'s sizing-round lead (22:20 / 22:25 / 23:18 UTC 12-22): nextpnr's in-place sizer
(`NEXTPNR_SIZER`, `xilinx/line_size.cc`) writes, before each round's step command, the files the step's first command
(`xray_delay.py`, 12-25 s a round) would write -- `xray.sdf`, `arcs.tsv`, `xray.log` -- in-process, from M1's C++ port
(`npnr/data/rc/README.md`), with the arcs taken straight from the design (no SDF text) and the RC trees of nets whose
route did not change reused from the previous round.  research's `size_step.sh` skips `xray_delay.py` when nextpnr says
it wrote them (a minimal patch).

Code: nextpnr branch `npnr-rcsz` (local, not pushed) = `npnr-rc` (M1, 0cf44eb3) + 4 commits, head f1581f16.
Patch: `npnr/patches/rcsz/npnr-async-timing.patch` (`git diff e79c6b16 npnr-rcsz`); research's side:
`npnr/patches/rc/size_step.patch`.  Toolchain `tc/rcsz` (nextpnr sha256 b56c095edb3d942c).

## Design

### 1. No SDF template: the arcs straight from the design (`xilinx/xray_rc.cc` `xray_rc_listing()`)

`xray_delay.py` reads nextpnr's own SDF (`Context::writeSDF`, 0.4 s countloop, 2.1 s horner x8, plus the file) as the
list of arcs it rewrites.  The listing produces the same list without the text:

- It runs `writeSDF`'s own loops (`common/sdf.cc`): cells sorted by IdString, each cell's ports in their map order,
  `getPortTimingClass` / `getCellDelay` / `getPortClockingInfo` exactly as there (IOPATHs, clock-to-Q, SETUPHOLD
  checks); nets sorted, each user, `getNetinfoRouteDelay`; the same delay conversions (float ns -> ps doubles).  The
  same Arch calls in the same order, so the same IdStrings get interned as by `writeSDF` (an IdString nextpnr would not
  have made shifts every later index and with it the hash order of the cell / net maps the router walks); the M1
  layer itself interns nothing (`XrayDesign` now looks `NEXTPNR_BEL` up instead of interning it).
- Each line goes to an `xray_rc::Listing` in `writeSDF`'s order: INTERCONNECT / IOPATH lines as fields (the escaped and
  plain names, the user cell, the six numbers as doubles), every other line (header, CELL / CELLTYPE / INSTANCE,
  TIMINGCHECK, parentheses) as text.  The `Listing` is the template path's own per-line processor
  (`XrayRc::Impl::Pass`, which `run()` now also uses) with the regex skipped: an arc line goes to the same branch code
  (`Pass::ic` / `Pass::io`) with the fields RE_IC / RE_IO would have extracted.
- Why it is the same: for an arc line whose names are plain (`plainName()`: printable ASCII without white space, `"`,
  `(`, `)`, `\`; a port also without `/`) the regex extracts exactly `escape_name(name)`, `unesc` gives the name back
  and the cell found by name is the user cell; the six numbers are printed with `%g` (as `ostream` prints them;
  memoised by bit pattern) and must be all digits as `\d+` requires.  An arc line with another name, or numbers that
  are not all digits, goes as text through the same parser.  A design whose names are not all printable ASCII (the
  text would split into other lines for Python), or whose cell types / RAMB18E1 instance names are not plain (the RAM
  pre-scan), takes the template path (`writeSDF` + `run()`) whole.
- Found on the way: countloop has 92 yosys cells named `$flatten\bridge_i....`.  `xray_delay.py` unescapes by deleting
  every backslash, so it never finds those cells (their INTERCONNECT arcs are `nocell`, their IOPATH lines get no row);
  the listing sends their lines as text and so does the same.
- Checks (`NEXTPNR_XRAY_CHECK=1` in M1's hook, `NEXTPNR_SIZER_XRAY_CHECK=1` in the sizer): the listing rendered as text
  equals `writeSDF`'s text byte for byte; `run()` on `writeSDF`'s text (a fresh `XrayRc`) gives the same SDF text,
  arcs.tsv (rounded and unrounded) and xray.log.

### 2. Rounds: the RC trees of unchanged routes reused (`XrayRc` passes)

- `XrayRc` keeps each net's RC tree (`NetRc`) with the key of the route it was built from:
  `DesignView::netRouteKey()`, which `XrayDesign` gives as the (wire, pip) sequence of `net->wires` in its iteration
  order, as integers (the wire / pip names `netRoute()` lists, the ROUTING string, are a function of it).
- Each pass (one `run()` or one `Listing`) reuses a tree whose key equals the net's current key and builds the others;
  trees no pass used (nets gone, unrouted) are dropped at its end.  Each tree keeps its own stats and examples; a pass
  sums those of the nets it used, in first-use order, examples capped as `NetRc` caps them, so `xray.log` is what a
  fresh pass writes.  Nothing else is cached: cells, IOPATHs and the text are made anew each pass.
- **How changed nets are found:** by comparing each net's route with the one its tree was built from, not from the
  sizer's rip list.  Besides the nets the sizer rips (`rip`) and prunes (`prune`), router2 rips other nets to resolve
  congestion, `routeVcc` re-lays the constant nets, and a net ripped and laid again on the same wires gets them in
  another order in `net->wires` (an unordered_map) -- the order of the ROUTING string `xray_delay.py` reads, which can
  move a float sum's last bit -- so it counts as changed.  The comparison is integer vectors, ~ms per round.
- Cross-check (`route_diff.py` on the baseline's per-round routed.json, Python, independent of the C++): nets whose
  ROUTING string differs from the previous round's or is new, rounds 2-5 of countloop: 5223, 84, 41, 12 = the C++'s
  "rebuilt" counts exactly.  Of round 2's 5223, 4682 are the same (wire, pip) pairs in another order, 51 new, 490
  changed (round 1's edit: -238 / +51 elements).
- Every round with `NEXTPNR_SIZER_XRAY_CHECK=1`: the incremental result equals a from-scratch pass (a fresh `XrayRc`)
  and the template path, byte for byte (SDF, arcs rounded and unrounded, log); else nextpnr stops with an ERROR.

### 3. In the sizer (`xilinx/line_size.cc`, `SizerXray`)

- `sizerWrite(dir, write_xray)` calls the writer at the place `writeSDF` had (after routed.json, the LUT pin
  permutation applied).  It removes the round dir's old xray files (an earlier process's or attempt's), writes
  `xray.sdf`, `arcs.tsv`, `xray.log` (each by temp file + rename), then `xray.stamp` = `<nonce> <bytes of the three>`
  last; the nonce is `npnr-<pid>-a<attempt>-r<round>-<steady clock ns>`.  nextpnr then runs the step with
  `NEXTPNR_XRAY_STAMP=<nonce>` (set for that `system()` only).
- `nextpnr.sdf` is written only when the in-process write did not happen (for the step's `xray_delay.py`), or with
  `NEXTPNR_SIZER_SDF=1`.
- A failed in-process write (database, I/O, anything thrown) removes the partial files, logs a warning, sets no stamp,
  writes nextpnr.sdf: the step runs `xray_delay.py` as before.  `NEXTPNR_SIZER_XRAY=0` turns it off.
- Test hooks (to remove at adoption): `NEXTPNR_SIZER_XRAY_CHECK=1` (above), `NEXTPNR_SIZER_XRAY_KEEP=1` (a hard link
  `xray.inproc.sdf`: the step deletes `xray.sdf`), `NEXTPNR_SIZER_XRAY_NEGCTL=stale:R|skip:R` (below).
- Memory: prjxray-db's node model and the cached trees stay in nextpnr while the step runs (see Times).

### 4. `size_step.sh` (research's): `npnr/patches/rc/size_step.patch`

With `NEXTPNR_XRAY_STAMP` set, the step skips `xray_delay.py` only if `DIR/xray.stamp`'s nonce equals it and its three
byte counts equal the files' sizes; else it stops: `size_step: in-process xray files are not this round's` (exit 1).
Without it (an older nextpnr, a failed in-process write, the step run by hand as rung_search.sh / trim_rungs.sh do),
`xray_delay.py` runs as before.  Chosen over "files newer than routed.json": mtimes are coarse (jiffies) and say
nothing about which process wrote a file; the nonce is set by this process for this round only, the files of other
rounds / processes are removed before the write and the stamp is written last.

## Results

Predictions written before the runs: `scratch/rcsz/PREDICT.txt`.  Bulk in `runs/rcsz/` (not backed up).
Binaries: (a) `tc/rc` b293539a; (b) lanes, horner replays, `cl_rp_off`, negative control: `tc/rcsz` b56c095e (head
f1581f16); `cl_rp_chk` / `cl_rp_prod` ran 605a82c5 (23574b2a: the same code but for an unused field and a comment).

### Bit-exactness of the listing (M1's hook, bare P&R, `scratch/rcsz/bare_sz.sh`, NEXTPNR_XRAY_CHECK=1)

| run | arcs | xray.sdf / arcs.tsv / stats vs xray_delay.py | listing text vs writeSDF | listing (1st pass) | 2nd pass (all reused) | writeSDF | xray_delay.py |
|---|---|---|---|---|---|---|---|
| countloop s1 (`dev_cl`) | 96,819 | IDENTICAL x3 | == (13,940,924 B) | 1.53 s | 0.66 s | 0.50 s | 14-16 s |
| horner x8 s2 (`dev_hn`) | 460,760 | IDENTICAL x3 | == (38,509,948 B) | 2.55 s | 1.58 s | 2.08 s | 20.9 s |

### countloop s1, in place (seed 1, 83 MHz, research 08a7630309)

- **(a) baseline `cl_a`**: `tc/rc` (b293539a) + research's size_step.sh unpatched (`runs/rcsz/res`), the flow's lane
  (`scratch/rcsz/lane_sz.sh` = `rebuild_variant_ip.sh` INPLACE, under scratch/arm.lock).  Final SDF 254909f6, FASM
  e4aa7797 = the spec's (`repo/npnr/data/cyc/specs/countloop_s1.spec`): the baseline is a21's route.  5 rounds (short
  47, 9, 36, 2, clean 0), 509 elements, bench 91.15 MHz, 1851 s.
- **Replays of `cl_a`'s proposals** (`scratch/rcsz/replay.sh`: nextpnr `tc/rcsz` with the same netlist and seed, its
  sizer running a stand-in step that hands back `cl_a`'s chains.tsv / status.txt round by round, so the rule's 5 x
  ~300 s are not re-run; the route of every round is nextpnr's own):

  | replay | config | final SDF / routed | per-round check (`check_rounds.py` vs cl_a, xray_delay.py re-run on each cl_a round) |
  |---|---|---|---|
  | `cl_rp_chk` | CHECK, KEEP, SDF | 254909f6 / 02521783 = cl_a | 5/5 rounds: routed.json ==, nextpnr.sdf ==, in-process xray.sdf == ref, arcs.tsv == ref, stats ==; incremental == scratch, listing == writeSDF, template == (nextpnr's own check) |
  | `cl_rp_prod` | production (no check, no nextpnr.sdf) | 254909f6 / 02521783 | 5/5 rounds all ==; VERDICT SAME |
  | `cl_rp_off` | NEXTPNR_SIZER_XRAY=0 | 254909f6 / 02521783 | nextpnr.sdf written, no stamp, the step is told nothing (xray_delay.py's path) |

  Per round (production `cl_rp_prod`): xray_delay.py re-run 14.7 / 15.4 / 15.3 / 16.0 / 14.4 s (load ~6); in-process
  1.78 / 1.30 / 0.62 / 0.65 / 0.64 s (RC trees rebuilt / reused 12314/0, 5223/6904, 84/12013, 41/12071, 12/12101);
  nextpnr.sdf (0.5 s and 14 MB a round) no longer written.  **Per build: 75.7 s -> 5.0 s.**
- **(b) `cl_b`**: `tc/rcsz` + size_step.sh patched (`runs/rcsz/resb`), the flow's lane, CHECK + KEEP + SDF: final SDF 254909f6, routed.untrimmed 02521783, FASM
  e4aa7797 = cl_a.  Same 5 rounds (47, 9, 36, 2, clean 0; 509 elements; bench 91.15 MHz).  The patched step took the
  in-process files every round (`size_step: xray.sdf / arcs.tsv from nextpnr in-process (stamp
  npnr-<pid>-a1-r<N>-...)` in each r<N>/sizer.log).  `check_rounds.py` vs cl_a (`runs/rcsz/check_cl_b.txt`): 5/5
  rounds routed.json ==, nextpnr.sdf ==, cl_a's arcs.tsv == xray_delay.py re-run == cl_b's in-process arcs.tsv, cl_b's
  in-process xray.sdf == the re-run's, stats ==, chains / status ==; nextpnr's own check all == every round; summary
  and final chains ==.  VERDICT SAME.  In-process 2.37 / 0.81 / 0.74 / 0.50 / 0.66 s (5.1 s a build) vs xray_delay.py
  14.4-16.0 s (75.7 s).

### horner x8 s2, in place (`horner_s2.spec`, u8s1)

- **(a) baseline `hn_a`**: `tc/rc` + unpatched step, the flow's lane: final SDF 5378bc4f, FASM d6e347d7 = the spec's
  (`runs/rcsz/specs/horner_s2.spec`, a copy of research's u8s1 `horner_s2.spec`); routed.untrimmed 5517ee3a.
  5 rounds (short 47, 11, 32, 4, clean 0), 690 elements, bench 83.47 MHz, 6501 s (rounds 1524 / 1026 / 1203 / 1117 /
  986 s under load 8-12).
- **Replay `hn_rp_chk`** (tc/rcsz, CHECK + KEEP + SDF, `--seed 2 --freq 83`): final SDF 5378bc4f, routed 5517ee3a =
  hn_a.  `check_rounds.py` (`runs/rcsz/check_hn_rp_chk.txt`): 5/5 rounds routed.json ==, nextpnr.sdf ==, in-process
  xray.sdf == xray_delay.py's re-run, arcs.tsv ==, stats ==, chains / status ==; nextpnr's own check every round:
  incremental == from scratch, listing text == writeSDF's (38.4-38.5 MB), template path ==.  VERDICT SAME.
  In-process per round (wall / CPU, load 10-12): 8.18 / 3.54, 5.26 / 2.77, 3.94 / 2.14, 2.99 / 2.12, 3.50 / 2.21 s;
  RC trees rebuilt / reused 15207/0, 5944/9053, 118/14840, 56/14918, 9/14966 (= `route_diff.py`'s count of changed
  ROUTING strings, every round).  xray_delay.py re-run: 29.6 / 17.4 / 16.9 / 21.2 / 58.8 s (load 11).
  **Per build: 143.8 s -> 23.9 s** (under load; 20.9 s a round for xray_delay.py at load ~6 in `dev_hn`).
- **Replays `hn_rp_prod`** (production: no check, no nextpnr.sdf) **and `hn_rp_off`** (NEXTPNR_SIZER_XRAY=0), both at
  nice 19 under load 10-12: final SDF 5378bc4f, routed 5517ee3a, both = hn_a.  Production in-process per round: CPU
  2.94 / 2.73 / 2.03 / 2.09 / 2.20 s; wall 4.3 / 13.6 / 3.0 / 20.7 / 20.7 s (wall at nice 19 is the scheduler's,
  not the work's).  maxrss 1.62 GB vs 0.68 GB with the in-process write off.
- **(b) `hn_b`**: `tc/rcsz` + patched step (`runs/rcsz/resb`), the flow's lane, CHECK + KEEP + SDF: final SDF 5378bc4f,
  routed.untrimmed 5517ee3a, FASM d6e347d7 = hn_a.  Same 5 rounds (47, 11, 32, 4, clean 0; 690 elements; 83.47 MHz).
  The patched step took the in-process files every round.  `check_rounds.py` vs hn_a (`runs/rcsz/check_hn_b.txt`):
  5/5 rounds all ==; nextpnr's own check all == every round; summary and final chains ==.  VERDICT SAME.
  In-process 4.35 / 2.36 / 1.90 / 3.18 / 4.10 s wall (CPU 3.12 / 1.80 / 1.31 / 2.09 / 2.31 s), 15.9 s a build, vs
  xray_delay.py 17-59 s a round (143.8 s a build, its re-run under load 8-11).

### The predictions (`PREDICT.txt`) against the outcome

- P1 (final routes identical): held, both kernels (sdf, routed.untrimmed, fasm, summary).
- P2 (per round byte-identical to xray_delay.py and to (a)): held, every round of all four comparisons.
- P3 (incremental == scratch, listing == template; under 10 % rebuilt after round 1): the equalities held every round.
  The fraction did not: round 2 rebuilt 42 % (countloop, 5223 of 12127) and 40 % (horner, 5944 of 14997), most of
  them (4682 / 5325) the same wires in another order after round 1's large edit (-238 / -261 elements) re-routed
  around them; rounds 3-5 rebuilt 0.1-0.8 %.
- P4 (times): xray_delay.py 14-30 s a round, in range except the loaded outliers (59 s); in-process countloop 0.5-2.4 s
  (round 1 over the 1.5 s predicted at load 8-12), horner 1.9-4.4 s wall in the real lane (rounds 1 and 5 over 4 s
  under load; CPU 1.3-3.1 s).  Saved per round ~14 s countloop, ~15-25 s horner; per build ~70 s countloop, ~120 s
  horner (5 rounds each), against builds of 30-40 min (countloop) and 1.8-2 h (horner) whose rounds are the rule's
  300-1900 s.
- P5 (negative control): held (stale: the step stops before the rule, exit 1, nextpnr logs the failure; no stamp:
  xray_delay.py runs).

### Negative control

1. **nextpnr + the patched step, stale files** (`scratch/rcsz/negctl.sh negctl_stale stale:2`, countloop s1, the
   real rule): round 1 in-process as usual; in round 2 nextpnr plants round 1's four files in r2 (xray.sdf, arcs.tsv,
   xray.log, xray.stamp), writes nothing, and runs the step with a fresh round-2 stamp.  The step:
   `size_step: in-process xray files are not this round's (NEXTPNR_XRAY_STAMP npnr-526958-a1-r2-..., xray.stamp
   npnr-526958-a1-r1-...)`, exit 1, before the rule (no ca/, chains.tsv or status.txt); nextpnr: `sizer: round 2:
   ... size_step.sh failed (rc 256); the route stays as it is`, summary `round 2 sizer failed rc 256`.  (That is the
   sizer's handling of any failed step: the route of the last good round is kept and written; the build does not
   silently use round 1's delays.)
2. **The step by hand on a planted dir** (`scratch/rcsz/negctl_step.sh`, `runs/rcsz/negctl_step/out.txt`): cl_a's
   round-2 routed.json + nextpnr.sdf with round 1's in-process files planted.  With a round-2 NEXTPNR_XRAY_STAMP: the
   same stop, exit 1, files untouched.  With no NEXTPNR_XRAY_STAMP (an older nextpnr, a failed write, or a hand run as
   rung_search.sh / trim_rungs.sh do): xray_delay.py runs over the planted files, arcs.tsv == xray_delay.py's on round
   2, status `short 9` and chains.tsv == cl_a's round 2 (330 s).
3. `skip:R` (no stamp in the environment, round R-1's files planted): case 2's second half, the step's own path.
4. More stamp cases by hand on cl_b round 3's own files and stamp (`runs/rcsz/negctl_step/out_more.txt`): arcs.tsv one
   byte short, xray.stamp missing, xray.sdf missing: each stops with the same message, exit 1.

## Times

- In-process per round: countloop 0.5-2.4 s, horner x8 2.0-3.5 s CPU (3-8 s wall at nice 10, load 10-12); xray_delay.py 14-16 s countloop, ~21 s horner (both under
  load ~6-12 on the shared desktop).  Round 1 includes prjxray-db's load (0.4 s) and builds every tree; later rounds
  rebuild 0.1-40 % of the trees and spend most of the pass on cells' IOPATHs and the text.
- nextpnr's memory (maxrss): countloop 0.89 GB production vs 0.61 GB with the in-process write off; horner x8 1.62 GB
  vs 0.68 GB (+0.94 GB); with the checks 3.4 GB.  prjxray-db's node model and the cached trees stay in nextpnr while
  the step runs; hn_b's nextpnr (checks on) held 1.85 GB RSS during round 1's rule step.  On a desktop where each x8
  rule fork takes ~4.4 GB this is about a fifth of one fork more per flow.

## What is left

- The per-cell cache: a cell whose ports' delays did not change gives the same IOPATH lines and rows; caching them
  would take later rounds from ~0.6 s (countloop) / ~1.6 s (horner) to the RC part alone.  Not needed for the step's
  time (the rule is 300+ s a round).
- At adoption: drop the test hooks (`NEXTPNR_SIZER_XRAY_CHECK`, `_KEEP`, `_NEGCTL`, M1's `NEXTPNR_XRAY_SDF` hook),
  keep `NEXTPNR_SIZER_XRAY=0` and `NEXTPNR_SIZER_SDF=1`; research applies size_step.patch (it is backwards compatible:
  without NEXTPNR_XRAY_STAMP the step runs as today).
- Memory: `malloc_trim(0)` after each round's write (the pass's text and rows are freed but kept by malloc), or
  dropping the node model between rounds (0.4 s to reload from its /tmp cache), would take back part of the +0.9 GB.
- The template path (`writeSDF` + `run()`) stays as the fallback for designs with non-printable names; none seen.
- trim_rungs.sh / rung_search.sh call the step by hand and keep running xray_delay.py (no stamp).
- Retention: `runs/rcsz/` (worktrees res, resb and the lanes' vb_lane) goes once the main session has the results.

## Files

- `scratch/rcsz/`: `lane_sz.sh` (a lane: rebuild_variant_ip.sh INPLACE under the lock, info.txt), `queue_b.sh` (runs
  (b)), `replay.sh` + `replay_step.sh` (nextpnr's sizer with a finished run's proposals), `check_rounds.py` (per-round
  comparison, xray_delay.py re-run on A's rounds, cached as A/rN/ref_*), `route_diff.py` (changed ROUTING strings per
  round), `negctl.sh` / `negctl_step.sh` (negative controls), `bare_sz.sh` (M1's hook + checks on a bare P&R),
  `mk_tc_rcsz.sh` (tc/rcsz from build/dev), `PREDICT.txt`.
- `runs/rcsz/` (15 GB, of it the four lanes' sizer dirs and worktrees): lanes cl_a, hn_a, cl_b, hn_b (each with its lane worktree `lane/wt/vb_lane`), worktrees `res`
  (research 08a7630309, unpatched) and `resb` (the same, size_step.sh patched), replays, negative controls,
  check_*.txt.  Delete when M1b lands or is dropped (`git worktree remove --force` for the worktrees).

**Superseded detail (12-23, npnr/data/hold2):** from npnr-hold2 on, nextpnr.sdf is written in every sizer round and the
NEXTPNR_SIZER_SDF knob is gone, so research's unpatched size_step.sh works with the binary (it runs xray_delay.py on
nextpnr.sdf as before); with size_step.patch the step takes the in-process files.
