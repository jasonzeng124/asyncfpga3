## 2026-12-03: item 65 -- our collatz at its knife edge on silicon: flow v16's four collatz routes with their delay lines trimmed by LUT INIT down a ladder, against the same routes as shipped (item 64's like-for-like)

Item 64 measured Dynamatic's collatz at its knife edge on this die: right up to 1.32-1.49 x its static frequency. The
headline compares that kind of number (Dynamatic at its static period) with ours AS SHIPPED, lines sized at the rule's
slow corners plus guards. This item measures OUR collatz with its margin taken out, on the same die, the same way: the
four routes item 63 ran (flow v16, seeds 1-4, all PASS there), with the matched delays shortened by LUT INIT only (the
same placement, routing and SDF; research/tools/auto/trim_lines.py, as every flow route's trims), on a ladder of six
rungs per seed (research/data/ouredge/README.md), each run on item 64's 33 calls (col18.hex's 17, as board_suite.sh
runs collatz, then col_wide.hex's 16 on the same bit):
- **ship**: item 63's bits again, in this session (the baseline);
- **ke**: the sizing rule's own knife edge (corner_audit.py at the board's measured band with every guard removed);
- **edge**: the shortest rung the board's measured-band GLS passes on all 33 calls at META seeds 0, 1 and 2 (item 64's
  definition, its vectors);
- **fail**, **fail2**: the next two rungs down (the GLS fails both somewhere: s1's fail passes col18 and fails
  col_wide; s2's passes col18 at META 0 and 1 and fails it at META 2 and on col_wide);
- **all1**: every trimmable line at 1 element -- the negative control (the GLS fails it on most calls).
Specs: research/data/ouredge/specs/ROLE/collatz_sS.spec (flow v16's spec with TRIMS -> research/data/ouredge/trims/,
FASM -> the rung's trimmed fasm md5; SDF unchanged: the same route). Every one was rebuilt here with board_rebuild.sh
to its sdf and trimmed fasm (research/data/ouredge/verify.txt). **These routes need the a13 nextpnr, as item 63:
`TC=$HOME/dev2/proj/afpga-npnr/tc/a13`.**

65. **Our edge on the board** -- one session, ~2.5 h (24 rebuilds of ~5 min; the calls take seconds; a hung call is
    polled ~2 s and the bench reset, then the next call runs). `XRAY_DB` set. At the commit that adds
    research/data/ouredge/ or later, from the repo root:

        TC=$HOME/dev2/proj/afpga-npnr/tc/a13 cells/verify/toolchain.sh    # must pass; sha256 8f2034454667923f
        for ROLE in ship ke edge fail fail2 all1; do TC=$HOME/dev2/proj/afpga-npnr/tc/a13 BQ_OUT=$HOME/runs/oe65/$ROLE research/tools/ouredge/board_wide.sh research/data/ouredge/specs/$ROLE collatz_s1 collatz_s2 collatz_s3 collatz_s4 2>&1 | tee $HOME/runs/oe65_$ROLE.log; echo "$ROLE exit ${PIPESTATUS[0]}"; done
        python3 research/tools/ouredge/item65_read.py $HOME/runs/oe65 | tee $HOME/runs/oe65_read.txt; echo "read exit ${PIPESTATUS[0]}"

    plus the August ring route in the same session (RO_FORCE=1), its median ratio pasted beside the result. Every
    rebuild must print `board_rebuild: collatz seed S OK -- sdf <the spec's SDF>, trimmed fasm <the spec's FASM>` (a
    refusal is printed as `collatz_sS: NOT RUN (rebuild: ...)`: do not program anything else for that line).
    board_wide.sh runs board_suite.sh, unchanged, on one spec at a time (its rebuild, col18.hex, its judge: `collatz_sS:
    ...`), then the same bit -- checked against that rebuild's own md5 first -- on col_wide.hex, expected values from
    the C as board_suite.sh derives them (`collatz_sS_wide: ...`); last line `board_wide: P of 4 col18, Q of 4 col_wide
    PASS`. **Pass: the reader's last line `ITEM65_PASS` (exit 0)**: every ship, ke and edge rung `collatz_sS: PASS
    17/17` and `collatz_sS_wide: PASS 16/16` on all four seeds (those roles' last lines `board_wide: 4 of 4 col18, 4 of 4
    col_wide PASS`, exit 0), **and the negative control FAILS**: role all1 `collatz_sS: FAIL ...` on col18 on every seed.
    `ITEM65_FAIL reason=...` names whatever broke that. The fail / fail2 roles are the measurement, not part of the pass.
    Dry runs here (research/tools/ouredge/test_read.sh; test_read.txt): the six roles through board_wide.sh with
    board_suite.sh's mock (BQ_MOCK=1 BQ_SKIP_REBUILD=1): 4 of 4 and 4 of 4 each; the reader on the mock: ITEM65_FAIL
    naming all1 on all four seeds (a bench that cannot fail fails the item); on the GLS's own logs as board logs:
    ITEM65_PASS; with edge s1's col18 log replaced by a failing rung's: ITEM65_FAIL naming edge s1; with edge s1's
    col_wide log replaced by rung d2's (the GLS fails it on col_wide only): ITEM65_FAIL naming edge s1 col_wide. s1's
    new edge / fail / fail2 specs also went through board_wide.sh with a real rebuild and the mock bench (the bit check
    ran: research/data/ouredge/verify_wide.txt).

    The measurement is each `ITEM65 role= seed= rung= board= ns_iter= iter_vs_ship= ... wide=` line: ns per iteration
    (research/tools/suite/vec_slope.py on the col18 board.log, 16 calls) and its ratio to the same seed's ship in this
    session -- our gain at the knife edge on silicon. **Prediction (written 2026-12-03 before any board run, from the
    measured-band GLS of these exact bits; research/data/ouredge/prediction.tsv):**

    | seed | ship: col18 / col_wide (item 63's board ns_iter) | ke: col18 / col_wide, iter_vs_ship | edge rung: col18 / col_wide, iter_vs_ship (board ns_iter) | fail rung: col18 / col_wide | fail2 rung: col18 | all1: col18 |
    |---|---|---|---|---|---|---|
    | 1 | PASS / PASS (13.78) | PASS / PASS, 0.988 | d1: PASS / PASS, 0.927 (12.77) | d2: PASS at META 0, 1, 2 / FAIL 12/16, its first 4 calls hung | d3: FAIL 13/17 (META 0 and 1) | FAIL 0/17, every batch hung |
    | 2 | PASS / PASS (13.88) | PASS / PASS, 0.948 | d3: PASS / PASS, 0.829 (11.50) | d4: PASS at META 0 and 1 (0.766), FAIL 5/17 at META 2 / FAIL 14/16, 2 wrong answers | d5: FAIL 12/17, 4 hung | FAIL 1/17 |
    | 3 | PASS / PASS (13.52) | PASS / PASS, 0.948 | d2: PASS / PASS, 0.830 (11.22) | d3: FAIL 16/17, 1 hung (META 0 and 1) / not run | d4: FAIL 1/17 | FAIL 2/17 |
    | 4 | PASS / PASS (13.51) | PASS / PASS, 0.914 | d3: PASS / PASS, 0.858 (11.59) | d4: FAIL 14/17, 3 hung (META 0 and 1) / not run | d5: FAIL 14/17, 3 hung | FAIL 2/17 |

    (GLS = the measured-band GLS of these exact bits, META 0 unless stated; the edge rungs pass both files at META 0, 1
    and 2. Board ns_iter at ke / edge = the rung's GLS slope on col18 x that route's item-63 board / GLS-ship factor,
    0.959 / 0.987 / 0.977 / 0.978.)
    **Predicted:** ITEM65_PASS: ship, ke and edge PASS on col18 (17 / 17) and col_wide (16 / 16) on all four seeds,
    all1 FAIL on col18 on all four (mostly hung calls). ke and edge iter_vs_ship within 0.02 of the column above (edge
    mean 0.861; ours / Dynamatic at both knife edges 1.73 +- 0.04). fail: s1 d2 PASS on col18 and FAIL on col_wide with
    its first calls hung (the GLS's out-of-reset failure, the sharpest single test of the GLS here); s2 d4 PASS on col18
    (the GLS's band rung; col_wide either way: the GLS's two runs disagree on 2 calls, no hang); FAIL on col18 on at
    least one of s3 d3 / s4 d4 -- silicon's edge at most one rung below the GLS's. fail2: FAIL on all four seeds (least sure: s1 d3 and s4 d5, where the GLS hangs 1-4 and 3 batches of 17).

    What the results would mean:
    - **edge PASS on all four seeds (both files), fail FAIL:** silicon's edge is the GLS's to one rung; our knife edge
      is iter_vs_ship of the edge rung (predicted 0.861 mean), and like for like with item 64, ours / Dynamatic for
      collatz at both knife edges = (ns_iter of the edge rung, mean of the 4 seeds) / 6.79 ns (Dynamatic's headline 9.45
      ns per iteration / item 64's 1.392; 7.19 ns on item 64's own routes) -- predicted 1.73.
    - **fail PASS on a seed** (expected on some: the GLS is 1-4 % pessimistic per iteration on these routes and 5-20 % on
      Dynamatic's edge): silicon's edge is at least one rung below the GLS's; then fail2 says whether two. Use the
      shortest rung passing BOTH files for that seed in the ratio above (its col18 ns_iter).
    - **s1's fail rung (d2) PASS on col_wide:** silicon does not share the GLS's out-of-reset failure on the 2^k - 1
      calls; s1's edge is then at least d2 (0.914 x ship) -- and the GLS's order-dependent hang is a GLS artefact worth
      chasing (its first call: n = 0x3ffff out of reset, research/data/ouredge/README.md).
    - **edge FAIL on any seed (or ke FAIL):** the measured-band GLS is OPTIMISTIC at our edge -- the first such case on
      this die; the knife edge is then the last passing rung above, and the GLS's no-margin pass is not evidence of a
      pass on silicon. Send that rung's board.log.
    - **all1 PASS on any seed:** the negative control failed: the trims did not reach the bits, or the bench does not
      see timing. Nothing else in the run can be read.
    - **ship FAIL or ns_iter of ship > 2 % from item 63's (13.78 / 13.88 / 13.52 / 13.51 ns):** the session's operating
      point or the bench, not the trims; read the ring ratio first.
    Please send back $HOME/runs/oe65_*.log, oe65_read.txt, $HOME/runs/oe65/*/collatz_s*/{board.log,judge.txt,rebuild.txt}
    (the collatz_sS_wide directories too) and the ring ratio.
