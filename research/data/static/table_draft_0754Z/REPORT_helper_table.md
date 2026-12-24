# helper table: REPORT (PROGRAM 5 item 3, the re-based static kernel-only table), 2026-12-23T07:56:25Z

Everything below is in $SHARED/helpers/table/keep/ (MANIFEST.txt lists each file with md5). ONE patch,
keep/table.patch, applies on origin/claude/research b8c5b8baaf. I checked that with git apply --check, then applied it in a
scratch worktree and the test passed there. Use plain `git apply`, NOT --whitespace=fix: the .ref files keep the
trailing space on their verdict lines, as every existing ref does.

## 1. Forms rule fix + test
- research/tools/static/forms_table.py has a new function pick_full. A form is a candidate for a kernel only with OK rows
  on the kernel's FULL seed set on that side, i.e. every seed on which any form of that kernel has an OK row. A seed with
  no OK row in any form is dropped for every form and named as "seeds out". Partial forms are listed as "(partial n/N)"
  and are never picked. "partial leads" flags a pick as provisional when a partial form is faster on its own seeds. The
  rule is stated in the tool's docstring, in its output and in the table header.
- research/tools/static/test_forms_table.sh runs three constructed cases on both sides:
  - lucky: x8 on 2 seeds beats x4 on 4 seeds.
  - mixed: x2 on s1, x4 on s2-4.
  - allout: s3 fails in every form.
  New tool: 3/3 ok, exit 0. Old tool (93dea84821): FAIL lucky (picked x8 on 2 seeds), FAIL mixed (picked x4 on 3
  seeds), exit 1. Output: keep/test_forms_table_out.txt.
- On recorded data, horner, ipow, iterative_sqrt, lfsrfind and branchloop now have no complete form; the old rule had
  picked partial forms for all five. See keep/forms_real_data_new_rule.txt.

## 2. Request drafts (NOT filed) + start-tests
- **kwin_ship_cmp** (research/data/kwin/requests_NOT_FILED/kwin_ship_cmp.sh; mkreq_cmp.py, routes_cmp.tsv, ref_cmp/).
  - 9 x2 complement routes:
    - branchloop s1, s2, s4
    - ipow s4
    - iterative_sqrt s1, s3
    - lfsrfind s2, s3, s4
  - Each has a spec in tripfuse/board_cutall and a reference made by mkref.py from tfedge_cut1/cut2.
  - Task 10 is a NEG: one ship trim changed, so it must come out NO-CHECK.
  - 2 cores, 16G, time 120. That is 3 x the 2212 s local wall of task 7; the farm history max was 1768 s.
  - Every other complement is a '-' row with its reason. None of them has a reference. Several also lack a spec, and
    some forms are BUILD-FAILED on some seeds. They are: lfsrfind x4 s1 and x8; iterative_sqrt x4 s2/s4 and x8; ipow p8
    (s3 BUILD-FAILED); branchloop p8 s3; horner x8 s1/s3 (built, PASS, slower, but no spec or ref); edn_fir u4 s2 and x2
    s1/s3/s4.
- **Start-test of kwin_ship_cmp**, 07:08-07:49Z, npnr_a18, **nextpnr 8eb763d9512916cd**. Predictions were written first.
  - Task 7 (lfsrfind s2 x2): OK, gs=SAME, lat 5856 reproduced, PASS 10/10 at both corners, kwin_meas 5416 ns, kwin_smax
    10641 ns. This was as predicted.
  - Task 10 (NEG): NO-CHECK, "rung ship bits fasm 64992fe8, the reference judged 3a80f462". This was as predicted.
- **dynsta_cmp** (research/data/static/requests_NOT_FILED/dynsta_cmp.sh; mkreq_dyncmp.py, dyn_routes_cmp.tsv).
  - 19 Dynamatic complement routes for horner, iterative_sqrt, lfsrfind and varshift. These are the kernels whose
    Dynamatic menu on a21 is partial and where the gap blocks or flags the pick.
  - Each route is an existing dyn_routes recipe with only the seed changed.
  - The body is dynsta_a21's, unchanged.
- **Start-test of dynsta_cmp**, task 12 (lfsrfind s2 x2, the GLS sample row), 07:49-07:53Z, npnr_a21, **nextpnr
  e5015ac1c00ecc25**: OK, cycles 699, sta_meas 6279 ps, sta_smax 11455 ps, GLS at P PASS and at P/2 FAIL. All of this was
  as predicted. Hold FAIL at -21 ps; hold was not predicted.
- kw_body.sh now also writes area.tsv: area.py on the ship rung's routed JSON. I added that after the start-test. I ran
  those exact lines on task 7's tree: kernel-only k_lut 1186 (157 of them delay-line), k_slices 289.

## 3. The assembler and the draft table
- `research/tools/static/mk_kernel_table.sh [OUTDIR]` is one command. It fetches claude/cluster and builds the table from
  whatever results exist (kwin_ship + r30, x8, cmp; dynsta a21/v32/cmp; dynbuf dirs). It writes kernel_table.md / .tsv:
  rows, geomeans, coverage, complements, model error, metrics and gaps.
- Draft: keep/kernel_table/, made 07:53:55Z with r30 28/32 and x8 11/24 done. 82 rows: 37 + 21 + the 24 other suite
  kernels. The 24 have no route on either side (NO-ROUTE).
  - **CLEAN 7**: collatz, countloop, digitdiv, bit_count, crcu8, fibcall, usqrt.
  - **PROVISIONAL 5**: iterative_division, sqrtsub (r30 seeds pending), quadrec, twoloops (x8 pending), varshift
    (Dynamatic's partial x2/x4 lead on their seeds).
  - **NOT-CLEAN 20**: every memory kernel with both sides. They are out of the geomean.
  - **WAITING 10**: branchloop, collatz64, fold64, horner, ipow, iterative_sqrt, lfsrfind, share_test_2, xorshift, prime.
  - **NO-REQUEST 9**:
    - The 8 kernels v32 changed. Their v30 routes do not rebuild at HEAD, and v32's routes have no reference. Only
      xbingcd of these is not a memory kernel.
    - edn_fir: its complements have no reference.
  - **REFUSED 7**: the 6 in refusals.txt, plus modul64 (Dynamatic refuses its i128 constant).
- **Draft geomeans (ours / Dynamatic; ours at SLOW_MAX vs Dynamatic at SLOW_MAX with an ideal clock), on CLEAN +
  PROVISIONAL kernels:**

  | Set | SLOW_MAX / SLOW_MAX | Ours SLOW_MAX / Dynamatic slow sign-off (CRPR, U 3 %) | Typical silicon (measured band / measured band) |
  |---|---|---|---|
  | 37 + 21 (12 kernels) | **1.003** | 0.970 | 0.950 |
  | The 37 alone (8 kernels) | **1.041** | 1.007 | 0.990 |
  | CLEAN only (7 kernels) | 0.887 | - | - |
  | Every kernel with both sides, memory kernels included (32) | 0.899 | - | - |

  These figures will move as r30, x8, cmp and dynsta_cmp land.
- Caveats on the geomeans:
  - Dynamatic's best clock (dynbuf) is a 5-kernel sample, routed on a18. Collatz alone moves 1.139 -> 1.376 with it.
  - Dynamatic FAILS fast-corner hold on 132 of its 188 picked routes (hold_fast.py exact CRPR; prjxray min/max read as variation, AUDIT_ASK Q17). That is shown per row; those routes are not removed.

## What the table does NOT show
- Silicon. The only model error measured on either side is collatz, on older routes:
  - Dynamatic on silicon ran at 1.32-1.49 x its static frequency, which puts the typical column up to ~1.4x against us.
  - Ours: the GLS edge was right on 2 seeds and one rung optimistic on 2.
  There is no per-kernel model-error column.
- No energy proxy. No tool produces toggle counts; gen_ffmon.py counts Dynamatic flop toggles only.
- No area for our routes until kwin_ship_cmp or later requests carry area.tsv.
- Dynamatic throughput counts no overlap between calls (it is a >= figure).
- The menus are not the full menu:
  - Dynamatic = forms routed on a21 only (the forms of u8ms/u8mbest and vals/valbest; no rolled C, which is estimated
    as a sensitivity).
  - Ours = the shipped forms (chosen per seed by the flow at build time) plus x8 and complements.
- For lfsrfind and iterative_sqrt, completing x2 will not make them CLEAN. x4 stays partial and faster on its seeds, so
  those rows stay PROVISIONAL until x4 gets a reference.

## Designs not implemented
- A **build-only reference mode** for kw_task / gs_task: a ref marker "rungmd5 ship build-only sdf X", the shadow SAME +
  PASS required, gs=BUILD-VVP. It would unlock v32's 32 routes, the x4 complements, edn_fir and horner x8. It needs its
  own NEG.
- Dynamatic rolled C on a21.

## Commands for research
```
cd <research worktree on claude/research>
git apply $SHARED/helpers/table/keep/table.patch          # plain apply; no --whitespace=fix
TMPDIR=/tmp/bot/tmp research/tools/static/test_forms_table.sh   # 3 x ok, exit 0
# (optional) the old tool must fail: git show 93dea84821:research/tools/static/forms_table.py > /tmp/bot/tmp/ft_old.py; research/tools/static/test_forms_table.sh /tmp/bot/tmp/ft_old.py   # exit 1
git add research/tools/static research/data/kwin research/data/static   # + research/LOCK per house rule
# commit; then FILE (after writing each PREDICTION line):
cp research/data/kwin/requests_NOT_FILED/kwin_ship_cmp.sh research/cluster/requests/kwin_ship_cmp.sh
cp research/data/static/requests_NOT_FILED/dynsta_cmp.sh research/cluster/requests/dynsta_cmp.sh
# when results land:
python3 research/tools/static/collect_cols.py results/dynsta_cmp > research/data/static/dyn_cols_cmp.tsv   # in the cluster checkout, as dynsta_v32
research/tools/static/mk_kernel_table.sh            # -> research/data/static/kernel_table/
```
