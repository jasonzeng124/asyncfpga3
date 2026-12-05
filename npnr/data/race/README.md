# The sizer's race check: every round from 3, not only on a rule-clean route

**What v19 does:** `research/tools/inplace/size_step.sh` runs the latch-fed steer race check (race_find, race_kappa,
race_pad.py) only when the rule finds the route clean. Its pads then cost whole rounds after the rule has converged.
v19 has race lines in 77 of 80 sizer runs (`race_lines.txt` on claude/cluster).

**The change** (`race_every_round.patch`, one line of size_step.sh): from round 3, the raise-only rounds, the race check
runs in every round. Its pads join the rule's raises in the same round. Convergence is unchanged: a round is clean
only when the rule and the race check both are.

## twoloops s1 (v19u_1 task 10's start sizes; `tl_inplace_r.sh`, `twoloops_s1.txt`)
- **Baseline:** 6 rounds. Rounds 4 and 5 were race rows only.
- **Variant:** CLEAN in 5 rounds, 553 elements (552), bench clock 88.4 MHz in both. Rounds 1-2 are identical.
  - The one size difference: ushli0.udly 8 -> 9.
  - Round 4 still re-padded ulink_n113_folink: race_kappa's +1 under-shoots there (kappa 0.053 -> 0.068 < 0.13),
    in both runs.
