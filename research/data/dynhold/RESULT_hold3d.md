# dynbuf_hold3d (dynbuf_hold3da): hold3's repair on the held-out routes of the 9 picks held out after hold3 was drafted

Collected by main (cluster-research-34200543-1), 2026-12-25T03:02Z. The PREDICTION was written before any route ran:
research/data/dynhold/PREDICTION_hold3d.txt (2026-12-24T23:22:24Z). Static sign-off and GLS with prjxray delays only;
nothing here was measured on silicon.

## Inputs and command

- **Request:** dynbuf_hold3da: 5 tasks x 8 rows, 1 core, 16G. Filed f6abc602063, done 02:59:30Z, tasks 9:32-30:20.
- **nextpnr:** hold3 079adeacdd19dff4 with NEXTPNR_HOLD_FIX=1 on all 36 rows.
- **Command** (top of a checkout; results/ = origin/claude/cluster's results/dynbuf_hold3da, 0a0257a2ea; RQ = request
  files + research/data/dynbuf/withdrawn):

      python3 research/tools/dynbuf/collect_hold.py --results results --src research/data/dynhold/hold3d_src.tsv \
          --src-requests RQ results/dynbuf_hold3da > cols_hold3d.tsv

- **stderr:** `supersede.py: 36 routes rows, 0 replaced, 0 filled, 0 reruns pending`; `collect_hold.py: 36 rows;
  FAIL->PASS 26, PASS->PASS 10, status OK 36; sta_so_slow hold3/a21 min 1.0000 max 1.0000, 36 of 36 exactly 1.0000`.
  Task 5's pack.txt lists rows 37-40 ABSENT (past the last row).
- **Output:** cols_hold3d.tsv (md5 98e31685b395). Task 3 (rows 17-24) gives the start test's fasm on 8 / 8 rows
  (start_test_hold3d.txt).

## Against the PREDICTION

| predicted | measured | verdict |
|---|---|---|
| hold FAIL -> PASS on >= 23 of the 26 a21 FAIL rows; PASS -> FAIL 0 | 26 / 26; 0 | HOLDS |
| sta_so_slow / sta_so_crpr_u exactly a21's on every OK row | 36 / 36 | HOLDS |
| fasm / npsdf = a21's on >= 9 of the 10 a21 hold-PASS rows | **3 / 10** | **MISSED** |
| status OK 36 / 36 (at most 1 row-timeout) | 36 / 36 | HOLDS |
| the 9 GLS rows PASS at P, FAIL at P/2 | 9 / 9 | HOLDS |
| repair <= 30 s per route | max 3.7 s | HOLDS |
| every geomean kernel whose 4 repaired routes PASS keeps its a21 figure | the hold-repaired line equals the a21 line on its 40 kernels | HOLDS |

- **The fasm miss:** the 7 detoured a21-hold-PASS rows are all ROLLED-form port-B picks (form rolled, WRAP38_PORTB=1):
  - image_resize s2: 5 detours;
  - mul_example s2 / s4: 20 / 7;
  - vector_rescale s3 / s4 / s5: 16 / 24 / 20;
  - video_filter s2: 36.

  On each, dynsta's fast-corner hold passed on a21, but nextpnr's own hold analysis found failing endpoints and
  detoured them. dynsta's hold and both sign-off figures are unchanged after.
  - Non-rolled port-B rows mostly kept a21's fasm: hold3 14 of 15 (its one detoured PASS row was single_loop x2 s4,
    port B, 4 detours), and test_memory_10 x2 s3 here.
  - The 3 rows with fasm equal (countloop x4 s2 / s4, test_memory_10 s3) had nothing to repair (hfix_before 0).
  - hold3's 12 rolled rows (fill, horner, ipow) were all a21 hold FAIL and none port B, so there is no rolled hold-PASS
    row to compare. Every rolled row here is port B. The disagreement between the two hold models sits on rolled
    port-B routes; whether rolled or port B drives it cannot be separated here. Which model is right was not checked:
    no fast-corner GLS of the hold paths.

## The kernel table (mk_kernel_table.sh at origin/claude/cluster 0a0257a2ea)

Both hold tables are read: cols_hold3.tsv (hold3a / b / c) and cols_hold3d.tsv. This is the first run with two files.
mk_kernel_table.sh now passes every research/data/dynhold/cols_hold3*.tsv; inputs.txt lists both. With one file the
output was identical (b3fab73e766).

> Hold-repaired 4.2: ... **1.658 over 40 kernels; the same kernels at their a21 setup figure: 1.658 over 40 kernels.**
> Left out: varshift (4 OK of 4, 1 FAIL hold); if_loop_3 (4 OK of 4, 1 FAIL hold).

HEADLINE there (v34c 4 tasks short; lfsrfind in): ours SLOW_MAX / Dynamatic 4.2 = **1.669 over 42 kernels**. The 37:
1.508 over 32; validation 2.311 over 10.

**So, over 40 of the 42 headline kernels, Dynamatic's 4.2 figure under our hold rule equals its setup figure.** Every
repaired route's sign-off is bit-identical to a21's. The ratio does not move.

## What this does not show

- Hold is checked by dynsta's fast-corner check and nextpnr's model, not by fast-corner GLS of the repaired routes.
- varshift x4 s5 (-3 ps) and if_loop_3 x2 s4 (-26 ps) still FAIL hold after the repair: no detourable arc is left
  (hold3).
