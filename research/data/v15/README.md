# Flow v15 (staged, NOT filed): flow v14 + the delay chains sized and drawn at the rest's band

`staged/` holds eight farm parts made from flow v14's (as amended: AUTO_PNR_RETRY=1) with three changes: the sizing rule
puts the chains 0.02 below the rest at every corner (CA_CHAIN_BAND_REL=0.02, AUTO_RULE_CORNERS="0.21 0.32"), the draws
put the chains at the rest's band +- 0.02 (DRAW_MODEL=m36s, research/tools/corner/bench_gate_m36s.sh), and their own
state directory ($SHARED/state_v15). **They are filed only if BOARD-QUEUE item 48 says that, within one session, a
kernel sits at the rings' band** (reading (S) of research/JOURNAL.md 2026-11-29 05:36: August's ring / kernel gap was
the two sessions). If item 48 says a kernel moves with the die while the rings' and kernels' bands differ (reading
(C)), the independent chain band the rule and the draws use today is right, and v15 is withdrawn unfiled.
Local preview: research/tools/suite/local_part.sh research/data/v15/staged/suite13t_s5a_v15_1a.sh collatz v15p.
