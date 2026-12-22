# Item 76: pulse widths through the fabric, 2026-12-22 18:31 - 18:43 UTC: BOARD: NEITHER on both routes

BOARD-QUEUE item 76 (`research/board/pulsewidth/`, run tree 2964d84243), from `cells/`, as written:

    for s in s1 s2; do hw/board.sh python3 hw/pulse_width/pulse_measure.py ../research/board/pulsewidth/$s/pulse_top.bit ../research/board/pulsewidth/$s/predicted.tsv build/hw/pulse_top_$s; done

with the August ring route before and after (`stage76.sh`, `common_76.sh`).

## Verdict (the judge's own lines, `sN/judge.log`; both exit 0, no RIG FAIL)
- s1: `BOARD: NEITHER (transport 76 % / 88 %, inertial 24 % / 62 % of 59 discriminating / all decided cells)`
- s2: `BOARD: NEITHER (transport 84 % / 92 %, inertial 16 % / 54 % of 63 discriminating / all decided cells)`

Per kind, the narrowest pulse that got through (board threshold bracket, ps):

| kind | s1 | s2 | inertial model's D (s1 / s2) |
|---|---|---|---|
| W (one wire) | 141-195 | 106-118 | 651 / 571 |
| L1 | 128-176 | 103-107 | 551 / 565 |
| L2 | 37-124 | 134-275 | 438 / 483 |
| L8 | 71-183 | 153-188 | 499 / 483 |
| C4 | 131-176 | 97-151 | 789 / 788 |
| C16 | 121-149 | 110-172 | 1077 / 941 |
| RM | 120-181 | 139-189 | 889 / 878 |
| RF | 159-179 | 119-136 | 2286 / 2350 |

## Against the prediction
- TRANSPORT predicted every cell with |w| > 90 ps counting every pulse, thresholds inside 50-90 ps: the thresholds sit higher, mostly about 100-190 ps (one L2 bracket 134-275), so several cells between 90 and ~190 ps did not arrive.
- INERTIAL predicted thresholds tracking the longest wire (300-2600 ps): not seen. The thresholds do not grow with path delay, wire length or stage count.
- NEITHER was named in the queue as a real outcome: a minimum pulse width somewhat above the flop's assumed 70 ps, flat across path kinds. The item says "did not arrive" includes "narrower than the flop's real minimum", and kind W is the floor to compare with.

## Board checks
Ring periods / GLS median 0.997 (s1) and 1.002 (s2), 0 rings beyond +-30 %. August ring ratio: **0.9242** before, **0.9245** after.
