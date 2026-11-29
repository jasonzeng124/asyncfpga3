# Flow v14 (staged, not filed): flow v13 + the board's carry band in the sizing rule

`staged/` holds the eight farm parts (seeds 1-4, kernels 1-31 / 32-62), made from flow v13's parts (as amended
2026-11-29 before any of them ran: `DRAW_MODEL=m36 SUITE_CORNERS="slowmax meas"`) by one script (research/JOURNAL.md
2026-11-29): the same body, the same environment, plus `CA_CELL_BAND=m36` alone, and their own state directory
(`$SHARED/state_v14`). So v14 against v13 is one change, judged by the same draws. They are filed (moved to
research/cluster/requests/) when the local preview on collatz s1 (research/tools/suite/local_part.sh
suite13t_s5a_v13_1a collatz v14p_m36 DRAW_MODEL=m36 CA_CELL_BAND=m36) has passed, and not before every part of
flow v13 has been submitted: a waiting part checks out the branch head when the farm submits it, so v14's parts start
after v13's in any case, and filing them early changes nothing for v13 (every knob is opt-in and outside the memo-keyed
paths: research/tools/eventgraph, cells/gls, lane2_run.sh, corner_audit.py and the text of rule() / draw() unset).

What each knob is and why: the header of each staged file. Control: flow v13's same (kernel, seed).
