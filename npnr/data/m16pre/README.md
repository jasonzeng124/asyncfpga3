# m16pre: research's cov34 v2 pre-ported into the in-process sizing round (helper, 2026-12-25)

Research's note (origin/claude/research research/FOR-NPNR.md, "12-25 16:33 UTC"): cov34 is NOT landed and may still
change; "Tell us if any part cannot be ported within a day."

**Answer: every part ports within a day.** All six parts (D, A, B, C, SH, T) are ported. On every check run here, the
compat build gives the patched Python's rows, verdicts, sizes and texts exactly. One open item is not a port problem:
the landing must set REV to the landed tree, since this pre-build pins a TEST tree; see "Landing day" below.

- Research tree: `runs/m16pre/res`, which is 4132ded57d6 plus
  research/data/signoff/cov34/patches/cov34_on_v341d_alt.patch (v2, md5 5dc7740b). Rule code 95857d0dd750.
  Files moved: tighten.py, corner_audit.py, station_row.py and race_find.py.
- nextpnr: branch `npnr-m16` off npnr-m15 (c082ee83), in runs/m16pre/npnr. One local commit (never pushed).
  - Patch: repo/npnr/patches/m16pre/npnr-async-timing.patch (`git diff e79c6b16 npnr-m16`).
  - The pre-build pins the TEST tree with the define `RULEC_TEST_TREE_COV34`. In nextpnr it comes through
    RULEC_ROUND_DEFS, which family.cmake now applies to rulec_round.cc and race_pad.cc. The standalone drivers take
    `make RULEC_DEFS=-DRULEC_TEST_TREE_COV34`.
  - Without the define, REV is m15's. The farm build stays m15's.

## Per part

Line numbers:
- Python: runs/m16pre/res (4132ded57d6 + the patch).
- C++: runs/m16pre/npnr at the npnr-m16 commit; files are under xilinx/rulec/.

### D: muxn split decodes (tighten.py muxn_decode_sites)

| Python | C++ |
|---|---|
| cells/verify/tighten.py:2043 muxn_decode_sites | rulec_skew.cc:186 muxn_decode_sites |
| :2110 decode_cone | :297 |
| :2142 cone_eval | :326 |
| :2223 the one-hot refusal | :483 |
| the request-net intersection, the leaves (<= 10) check | in the same function |

- Unit cases (research's cov34_test.py MUXN, 3): the split decode gives 3 sites:
  - ($abc$t0 A5 [A2]), ($abc$t1 A3 [A2]), ($abc$t2 A6 [A2]).
  - NEG "sub_0 = ~s1": "two decodes can be high for one index value (not one-hot)".
  - NEG "ctl_req inside a sub-decode": "no single net masks every decode's top LUT and stays out of the ...".
  - C++ = Python, texts exact.
- Reviewed line by line against the patched Python.
- Rows: every check-2 round below (not attributed per part: the helper stopped before that step)
- Within a day: yes (about 3 hours here, most of it the cone walk and its texts).

### A: race_find.request_chain (research/tools/race_find.py)

| Python | C++ |
|---|---|
| race_find.py:89 (main: request_chain when no join reads the request) | race_find.cc:367-370 (route_waits only once a request line exists) |
| :110 _ps | :135 ps_of |
| :122 _waits | race.h:149 RouteWaits / :154 route_waits, rulec_verdict.cc:1131 RouteWaitsImpl (rulec_corner's Waits on the route's netlist) |
| :134 RE_SKIP | race_find.cc:114 re_skip |
| :137 request_chain | :164 ChainGraph::add, :184 request_chain (Dijkstra over (ps, name)) |
| :234 trace "; request chain ..." | :463 |
| :264 report "via %s \| " | :587 |

Also: race.h:123 Route::doc (race_mc.cc:190 sets it), and race_pad.cc:838 (check_race_rev knows the TEST tree's
race_find.py).

- Unit cases (CHAIN, 2):
  - found: the exact chain, rpin A3.
  - NEG "an OR for br10's half": "no waiting chain from x.ulink_L... (first refusal: x.ucond_br10.u$LUT6/A3: ...)".
  - C++ = Python.
- Check 2: every check-2 round below (not attributed per part: the helper stopped before that step)
- Within a day: yes (about 2 hours).

### B: station_row async SR -> Q hops and the done-through-join leg

| Python | C++ (rulec_verdict.cc) |
|---|---|
| research/tools/station_row.py:137 async_arcs | :144 Ctx::async_arcs |
| :81 _ed_to (extra arcs) | :175 Ctx::ed_to_x |
| :156 RE_CTL_SKIP, :169 skip_leg | :404 s_skip_leg |
| :238 the leg call | :408 |
| :240-243 "; through storage: %s" | :413 |
| :275 t_ctl = leg_t | :474 |
| :280-281 the L-close with extra=aa | :482 |
| corner_audit.py:1104 _station_leg | :1271 Ctx::station_leg |

- Unit cases (ASYNC 2, LEG 2):
  - SR -> Q only for FDCE / FDPE.
  - The walk through SR -> Q: 500, and None without the hop.
  - The leg: 900, certified.
  - NEG "an OR for the join": "rise leg enters j.u/A3: the output can rise while this pin has not (INIT 1110)".
  - C++ = Python.
- Check 2: every check-2 round below (not attributed per part: the helper stopped before that step)
- Within a day: yes (about 2 hours).

### C: Ix on tied pins (C1), the waits table (C2), A118 mode C at bd_mux (C3)

| Python | C++ (rulec_verdict.cc) |
|---|---|
| corner_audit.py:676 _waiting_pins; :761-801 tied pins, groups, ok() | :942-985 (tied, groups), :789 ok() |
| :771 "logical I%d is on more than one physical pin" | :955 |
| :838 or_others | :1086 |
| :863 _one_edge_all, :883 _or_certify | :1500 Ctx::or_certify |
| :1078 _or_status | :1449 Ctx::or_status |
| :1198-1201 rule_i_cross's OR block, :1209 / :1212 / :1247 ornote | :1719-1724, :1792 |
| :1347-1349 gap_triage or_ok | :2053 (once per triage, passed to rule_i_cross) |

- Unit cases:
  - TIED 4, including NEG "I0 | (I2 & I3)" refused and NEG "logical I2 on two pins".
  - ORFACT 6: plain certified at walk 1200; refused for status 'RULE_SH margin -1 < 0', for {} ("rule_sh_rows
    found no such mux"), for struct, and for modec_or; modec_lut1 certified.
  - C++ = Python, texts exact.
- Check 2: every check-2 round below (not attributed per part: the helper stopped before that step)
- Within a day: yes (about 3 hours).

### SH: the new GATE-ONLY row RULE_SH (formal A123)

| Python | C++ |
|---|---|
| corner_audit.py:966 rule_sh_rows | rulec_verdict.cc:1303 Ctx::rule_sh |
| :530 the worker call, out["sh_status"] | rulec_rules.cc:229 (after rule_s), rulec.h:637 Audit::sh_status |
| :215 GATE_ONLY = {J, Ch, F', SH} | rulec_size.cc:214 |
| research/tools/signoff_size.py:154 (gr) | rulec_signoff.cc:1081 |

- Unit cases (SH 5):
  - margin 1750 at both joins.
  - _or_status's steps.
  - NEG ctl_req +4800: -3910.
  - LATCH: 1290.
  - NEG bypass: -2410.
  - C++ = Python, texts exact.
- Check 2: every check-2 round below (not attributed per part: the helper stopped before that step)
- Within a day: yes (about 2 hours).

### T: starts_reaching without the 20000 limit

| Python | C++ |
|---|---|
| cells/verify/tighten.py:1174 starts_reaching(limit=None), :1180 the loop | rulec_walk.cc:109, :150 the loop; rulec.h:374 (limit = 0: none) |

- The M7 cache is used only when there is no limit.
- Unit cases (SCUT 2):
  - The exact start set through 30000 pins: "starts 1 st/O6 cut no".
  - NEG limit 20000: "starts 0 cut yes", the pin marked.
- Check 2: every check-2 round below (not attributed per part: the helper stopped before that step)
- Within a day: yes (under an hour).

### The pins (rulec_round.cc, race_pad.cc)

- rulec_round.cc:403-418 and :451-469:
  - With RULEC_TEST_TREE_COV34, RESEARCH_PIN / RESEARCH_PIN34 name "a TEST tree: 4132ded57d6 + cov34 v2".
  - REV_CA 0xfbe7a49563607e84 (corner_audit.py md5 45eae5a2).
  - REV_TI 0x184cce786c58388c (tighten.py 3bb570c7).
  - REV_SR 0xf4472f372d3341d0 (station_row.py 0bd73796).
- :479 REV34_E (which = 8):
  - It is 6b2bd388111 by name.
  - It refuses "... which has no cov34 (muxn split decodes, race_find's request chains, rule S's storage leg and async
    SR -> Q hops, Ix on tied pins and formal A118's bd_mux OR fact, RULE_SH): this build follows ...; npnr-m15 is the
    build for 6b2bd388111".
- race_pad.cc:838: check_race_rev knows "4132ded57d6 + cov34 v2 (TEST tree)" (the cov34 race_find.py hashes).

## Checks (run 12-25 16:43-20:53 UTC; the helper stopped on an API error at ~20:45, its runs had ended; written up by the main session)

- **Unit cases:** 26 cases (TIED 4, MUXN 3, SCUT 2, ASYNC 2, LEG 2, ORFACT 6, SH 5, CHAIN 2), C++ = research's
  cov34_test.py on every one, texts exact; research's own run of its tests: 26 lines, 0 FAIL (results/unit.txt).
- **Check 2 (rows):** 21 sizing rounds (19 whole rounds at both corners, 2 base runs only for the x8 routes
  iterative_sqrt u8 / varshift u8). Per round, research's patched Python at SLOW and FAST, then npnr-m16's compat
  rulec_size and npnr-m15's against it: **m16 SAME at both corners on 21 / 21; m15 SAME on 0 / 21** (every round
  moves under cov34, so every round exercises it). The rounds include m15's regression set (tm_r1-4, pr_r1-6, cl_r1/r4,
  lf_r1) and new lanes on iir, crcu8 u4, ns_search, fold64, xbingcd, prime (results/chk2/, chk2.log).
- **Check A (race):** prime x2 s1 rounds 1-5: race.txt m16 SAME as the Python (14 lines, 6 via a request chain, 0
  skipped), m15 DIFFER (skipped those 6); specs m16 SAME (results/chkA.log).
- **Refusals:** the TEST-tree build refuses every older tree with its literal (6b2bd388111, ea5c9fd7c4c, 203da2033c2,
  c2d4f478bc3, c100d8aad54) and runs on the test tree (results/refuse.txt).
- **Builds:** tc/m16pre 2f5eca58b59fdaf3, m16prec e0bbc63257f3cf00, m16pret dd0198a621aea5e9; toolchain.sh ok on
  every fingerprint (results/toolchain.txt). These are TEST-define builds, never for the farm.
- **Lanes on the full-precision build:** iirfb x2 s1 (7906 s) and iir16 x2 s1 (579 s) ran to the end, rc 0, on
  tc/m16pre (demo.log); not compared with anything: a smoke test only.

## Ambiguities resolved

- **or_certify's walk-mismatch message** formats the walk with ps_str. Python's `%s` of an int prints the same.
- **cone_eval** reads a missing value as 0. The Python would raise KeyError there, but the case cannot be reached: the
  cone's leaves are all given.
- **The station leg** passes s_skip_leg including ctl, where the Python passes `skip_leg - {ctl}`. This is
  equivalent: ctl is the leg's target and is never crossed.
- **The race request chain** is unconditional in the C++ (race_find.cc). On an older race-script tree, the C++ finds
  chains where that tree's race_find.py printed "skipped". This is harmless: race_cli's rev check refuses trees it
  does not know, and the new race_find.py is pinned (race_pad.cc:838).
- **A no-define npnr-m16 build** accepts 6b2bd388111 by m15's REV while computing cov34 rows, as m15pre did. It must
  never go to the farm. The landing sets REV / REV34 to the landed tree's hashes.
- **Python `%d` of a float** truncates; the C++ uses tr(). Heap ties pop by (t, pin name) through name_rank.
- **The unit driver** uses tighten's defaults a_frac 0.2 / a_min 200, as research's cov34_test.py does.

## Landing day

If research lands cov34 v2 unchanged:
1. Replace the `#ifdef RULEC_TEST_TREE_COV34` pins with the landed tree's sha and REV values. The md5s above stay if
   the files are unchanged.
2. Make REV34_E the refusal for 6b2bd388111.
3. Rebuild the farm toolchains.
4. Rerun check 1 / check 2 on the landed tree.

If cov34 changes, `git diff` research's new patch against v2 and port only the delta: every part's Python lines are
listed above.

## Open

- cov34 is research's and not landed; it may change. Landing = the steps above, then check 1 / check 2 on the landed
  tree, the full build, the gate, and deliver.sh.
