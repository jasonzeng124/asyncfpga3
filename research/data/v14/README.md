# Flow v14 (staged, not filed): flow v13 + the board's carry band in the sizing rule

`staged/` holds the eight farm parts (seeds 1-4, kernels 1-31 / 32-62), made from flow v13's parts (as amended
2026-11-29 before any of them ran: `DRAW_MODEL=m36 SUITE_CORNERS="slowmax meas"`) by one script (research/JOURNAL.md
2026-11-29): the same body, the same environment, plus `CA_CELL_BAND=m36` alone, and their own state directory
(`$SHARED/state_v14`). So v14 against v13 is one change, judged by the same draws. **Filed 2026-11-29 08:3x** (copied to research/cluster/requests/) after the local preview passed: collatz s1
(research/tools/suite/local_part.sh suite13t_s5a_v13_1a collatz v14p_m36 DRAW_MODEL=m36 CA_CELL_BAND=m36): rule-CLEAN,
PASS 4 / 4 m36 draws, EQUIVALENT, ffmux-clean, P 13808 ps (v10's same seed 14483). They wait in name order behind
v13's parts, so they start after them in any case, and nothing in them changes v13 (CA_CELL_BAND is read only by
research/tools/corner_sdf.py, and is in the rule memo key only for runs that set it).

What each knob is and why: the header of each staged file. Control: flow v13's same (kernel, seed).
