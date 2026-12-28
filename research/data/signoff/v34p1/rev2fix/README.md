# rev2fix REPORT: npnr review2's four shared findings, fixed in our Python rule (v34.1b)

Helper rev2fix, restarted after the 19:32Z requeue. Work ran 19:40Z-20:05Z (times from date -u). Everything is in
keep/: patches/ (4 patches), tests/ (NEG wrappers and unit tests), results/ (rows, diffs, logs), tools/ (runners),
PREDICTION.txt (stamped 19:08:53Z before any result; outcome appended 20:01:54Z).

## Setup (what every number below rests on)
- Routes: $SHARED/rcache entries test_memory_12 s1 (tm12, ..._36c65f86_..._da1afd23), digitdiv s1 (dd1,
  ..._e41f29c3_..._50c468f6) and countloop s1 (cl1, ..._7f018892_00000000_..._0e5bda42). All routed by nextpnr a18,
  sha256 8eb763d9512916cd. toolchain.sh with BD_NPNR_REQUIRE=a18 gave rc 0. No route was built here.
- xray.sdf remade with 8cca605's cells/gls/fid (md5 4d515ddf1a17e92b). The entries had ea6410d1b51a93e5, and tm12's
  carried no FAST_MAX comments.
- The rule: signoff_size.py --no-size at SLOW and FAST, with auto_size.sh rule()'s knobs, CA_BENCHCAP=1 and CA_JOBS=1,
  on CPUs 30, 94, 57 and 121.
  - One run per route and corner: 6 runs per arm.
  - Arms: HEAD, each patch alone, and the stack of all four.
- P2's band check: corner_audit.py --band 0.20 / 0.31 --inst-rx chains:0.20 (the pre-v34 rule()).

## The patches
All four pass `git apply --check` at 8cca605118d and on land341b n6, individually and stacked.
- n6 = a3d7f8da28 + stacks/n6/landing.patch.
- n6 touches none of these files, and the files are identical at a3d7f8da28 and at 8cca605.

### P1 P1_unread_cut_gate.patch (md5 1e19f9f4e855a35d144da3600385e7ae)
- **Where (patched tree):**
  - tighten.py:424-425: UNREAD and CUT;
  - tighten.py:552-553: parse_sdf records every IOPATH / INTERCONNECT line no regex reads;
  - tighten.py:1015: starts_reaching records a cone it stopped with pins still left to visit;
  - tighten.py:2064: a header line;
  - corner_audit.py:252: label "sdf" exempt from the prefix filter;
  - corner_audit.py:1050-1056: gap_triage adds GATE rows "G G-sdf sdf" and "G S-cut <instance>".
- **NEG1, an unreadable line** (tests/mk_neg1_sdf.sh): one arc line written (-1:-1:-1). It is the latch data arc of
  tm12's worst row (A'j ucmpi0), ucmpi0.uz_n31/O6 -> ulink_n25_folink.lat.odd.u/A5.
  - HEAD at SLOW: A'j -176 -> +77, and the verdict goes NOT CLEAN -> CLEAN with no gate row.
  - HEAD at FAST: 3 -> 2 sized rows.
  - P1: "G G-sdf sdf" GATE at both corners.
- **Cone NEG** (tests/neg_cut.py): the pin limit is forced from 20000 to 20.
  - At limit 200 nothing was cut on tm12 (its largest tighten cone is 61 pins), so that first run was not a NEG.
  - HEAD at limit 20 stays silent: at FAST, rule B goes -208 -> +483 and -95 -> +832 (3 -> 1 sized rows).
  - P1: 4 "G S-cut" GATE rows at both corners.
- **Unmodified routes:** verdict, negative_sized and signoff_rows byte-identical to HEAD on 6/6 runs.

### P2 P2_ixclose_early.patch (md5 37d2481b6c155fb3fdb05ae8be07d029)
- **Where:** corner_audit.py:816-817. rule_i_cross reads the close through latch_enables(later=True) and tighten.arc_later
  on the latch LUT arc, as tighten's rule I and station_row's rule S already do.
- **Test** (tests/test_ixclose.py): with arc_later = w/2, every close must drop and the data must not move.
  - HEAD FAIL: tm12 6/6 and dd1 33/33 closes unchanged. That HEAD run is the NEG.
  - P2 PASS: 6/6 and 33/33.
- **Rows that move: Ix only.**
  - 176/176 Ix rows move, all down. None crosses 0, and all stay COVERED (minimum Ix margin 691 ps).
  - SLOW: -69..-177 ps (mean -134 / -108 / -105 on tm12 / dd1 / cl1).
  - FAST: -29..-74 ps (mean -55 / -45 / -43).
- **Rows that do not move:** every other row, rule S included, is byte-identical. Under the band rule (tm12 and dd1,
  band 0.20 and 0.31), verdict, negative_sized, sizes and lines are byte-identical too.

### P3 P3_minmax_sort.patch (md5 56fffed1d2e5a6792548b84bfddcc245)
- **Where:**
  - signoff_audit.py:66-109: write_corner reads an arc with MIN > MAX as [min, max] at both sides and counts it as
    swapped_<kind>;
  - signoff_audit.py:138-144: install_twin clamps the MIN twin to <= MAX and counts CR["inverted"];
  - signoff_size.py:97-98 and :168-170: both counts go into signoff.txt.
- **Test** (tests/test_twin_order.py): credit = MAX - twin MIN must be >= 0 on every arc. At FAST:
  - HEAD FAIL: 3 / 7 / 4 arcs negative (worst -53 / -57 / -61 ps). That HEAD run is the NEG.
  - P3 PASS: 0 / 0 / 0, with 3 / 7 / 4 swapped.
  - The clamp alone (HEAD's write_corner with P3's twin) also passes: clamped 3 on tm12 and 7 on dd1.
- **Rows:** 0 verdict or margin changes.
  - At tm12 FAST, rule B replays more pairs (114 -> 115 and 132 -> 134): the CAP pruning now runs with credit >= 0.
    Its (b) values are unchanged.
  - SLOW corner SDFs are byte-identical. At FAST only the 3 / 7 / 4 inverted lines differ.
- **Source: prjxray-db data, not xray_delay.py's model.**
  - In $XRAY_DB (zynq7), all 14 pips of tile type BRKH_INT (BRKH_INT_NL1BEG*->>*_SLOW) carry FAST [0.202, 0.105] ns.
    It is the only inverted speed-model entry in the tile_type files (results/source/dbscan.txt).
  - Every inverted arc on the 3 routes (3 / 7 / 4 at FAST, 0 at SLOW) holds exactly one inverted element: that pip's
    Buffer (202, 105, 231, 312) (results/source/xray_dbg_*.txt). xray_delay.py passes it through unchanged.
  - A source-side repair already exists as an opt-in: XRAY_DB_ORDER in
    research/data/static/patches/dynsta/xray_delay.patch (Dynamatic STA side).
  - P3 is rule-side and does not touch xray_delay.py, so it has no conflict with land341b's xray_delay edits. It also
    covers inverted pairs that do not come from one line (the twin clamp).

### P4 P4_minmiss_gate.patch (md5 c46763b19fa5edb96669968bead8e769)
- **Where:**
  - corner_audit.py:263-267: verdict_rows adds the GATE row "X signoff twin: N arc read(s) with no MIN value" when
    base["twin_miss"] > 0;
  - signoff_size.py:148: the base run sets twin_miss from SO.CR["miss"];
  - signoff_audit.py:604-605: B's b_gate passes tw["miss"].
- **NEG4** (tests/neg4.py): 12 arc lines into ulink_n25_folink.ctl.u.u are dropped from signoff_min.sdf only, which
  gives 78 MIN-map misses.
  - HEAD counts them and nothing else: A'j goes -176 -> -61 (SLOW) and -53 -> -6 (FAST), with no gate row.
  - P4: the X GATE row at both corners.
- **Unmodified routes:** miss = 0 on all 6 runs, so every output is byte-identical to HEAD.

## Results across the four patches
- **The stack:** its difference from HEAD is exactly P2's verdict.tsv change plus P3's tm12 FAST signoff_rows text
  (results/diffs/byte_compare.txt).
  - negative_sized.tsv is byte-identical to HEAD in every arm. No route's status changes.
- **Unit tests:** land34's run_unit.sh, copied with CPU 30 (tools/run_unit_r2f.sh), with test files from HEAD.
  - Exit codes equal v34p1/landing_a/unit_v341a.txt on 45/45, at HEAD and on the stack.
  - test_collect_rejudge.sh exits 1 at both arms in my rsync copies (no .git). In the git worktree, with
    research/data/{reaudit,tripfuse} checked out, it exits 0 at both arms (8/8 PASS).
  - No test is moved by the patches.

## What this does NOT show
- **No real case of either P1 condition was seen.** No route had an unreadable line or a cone above 20000 pins. P1's
  gates are proved only by injected defects.
- **Cut cones are recorded only in the base run** (gap_triage runs there). A starts_reaching call made only in a forked
  sensitivity run would not be reported. None is expected with the same topology, but this is not checked.
- **This is rule-code checking, not a timing result.** No GLS, no board, n = 1 route per kernel.
- **The GLS sign-off vertices are not fixed.** corner_tri.py still reads inverted arcs as given; it is not the rule.
- **The C++ (rulec) is untouched.** Its equality with the Python changes where Ix rows exist (P2) and where gate rows
  appear (P1, P4).

## To land (main session)
- These files are memo-key / rule-code files: corner_audit.py, tighten.py, signoff_audit.py, signoff_size.py. Landing
  any of them changes the rule code (rule_code.sh). Do not land while AUTO_CKPT flows are in flight.
- Apply P1-P4 in any order: they are independent and stack cleanly. Then rerun run_unit.sh and expect 45/45 the same.
- Post to npnr via FOR-NPNR.md. The Python side's row keys and readings, for the C++ to match:
  - P1: "G G-sdf sdf" and "G S-cut <inst>" (the "sdf" label is exempt from the prefix filter);
  - P2: the close is read at EARLY;
  - P3: arcs are read as [min, max], and the twin is clamped;
  - P4: "X signoff twin: N arc read(s) with no MIN value".
- Nothing is deferred to v34.1c: all four are ready.
