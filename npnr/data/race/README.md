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

## fold64 s2 (v19u_2 task 3's start sizes; `inplace_k.sh`, `fold64_s2.txt`)
- **The local baseline reproduces the farm's sizer run exactly:** 7 rounds, the same short counts, 437 elements,
  95.92 MHz.
  - Rounds 3-4 were rule rows. Rounds 5-6 were race rows only; round 6 re-padded after an under-shot pad.
- **Variant:** CLEAN in **4 rounds**, 435 elements, same bench clock.
  - Round 3 carried the rule's rows and the race rows together; the race pad landed at once.
  - ulink_n96_folink.rdly 5 -> 4 and uselect2.udly 10 -> 9.
- **Sizer time:** 2,996 s -> 2,002 s (-33 %). The whole build: 3,206 s -> 2,208 s. Both ran at once, CA_JOBS=1.

## lfsrfind s2 (v19u_2 task 6's start sizes, sizer_0; `lfsrfind_s2.txt`)
- **The local baseline reproduces the farm's run exactly:** 6 rounds, 150 elements, 97.43 MHz.
  - Round 3 was rule rows; rounds 4-5 were race rows only, round 5 a second pad.
- **Variant:** CLEAN in **5 rounds**, identical final sizes, same bench clock.
- **Sizer time:** 553 s -> 482 s (-13 %). On a kernel this small the race check itself (~25 s) is a real share of a
  round.

## nest3 s1 (v19u_1 task 7's start sizes: a re-place at round 1, then 7 rounds; `nest3_s1.txt`)
- **The local baseline reproduces the farm's run exactly:** the re-place, 7 rounds, the same short counts, 736
  elements, 91.73 MHz.
- **Variant:** also CLEAN in **7 rounds**, 735 elements (ulink_n206_folink 6 -> 5), same bench clock. No round saved.
  Sizer time 7,081 s -> 7,271 s (+3 %, both at once).
- **Why nothing saved:** in both arms, rounds 3-6 grow one line, ulink_n134_folink.rdly (6 -> 12 by round 7), one or
  three elements a round.
  - In the baseline the rule's rows grow it; in the variant the race check does (steer ucond_br39 on that link,
    kappa 0.030 -> 0.112 -> 0.112 -> 0.103 -> 0.201). Its final race check finds nothing below 0.13, so v19 never
    paid for race pads here.
  - Two of each arm's four growths of that line gave back their delay (`gain.py`): baseline 6 -> 7 -408 ps,
    10 -> 11 -113 ps; variant 9 -> 10 +115 ps, 10 -> 11 +58 ps, against ~500 ps an element. That is a18's under-gain
    below. And the line's need itself rose: round 2's rule cut it 13 -> 6 (its sinks at 7.2-8.8 ns), and by round 7
    it needed 12 (6.1-7.9 ns).
- **So:** the race-every-round change saves rounds where race pads come after the rule has converged (twoloops,
  fold64, lfsrfind). Here the rule converged last, on a line a18 grows badly.

## Across the four
| kernel | rounds v19 -> every round | elements | bench clock |
|---|---|---|---|
| twoloops s1 | 6 -> 5 | 552 -> 553 | same |
| fold64 s2 | 7 -> 4 | 437 -> 435 | same |
| lfsrfind s2 | 6 -> 5 | 150 -> 150 | same |
| nest3 s1 | 7 -> 7 | 736 -> 735 | same |
| total | 26 -> 21 | | |

**A second lever:** race_kappa's pad estimate under-shoots. A second race pad on the same link cost a round in 4 of
the 6 runs: twoloops ulink_n113 in both runs, fold64's baseline, and lfsrfind in both runs.

## a18's growth gives back delay where it re-routes a detour (`gain.py`; parked)
- **Measure** (`gain.py`): each line grown between rounds, its gain to its sinks (slow-corner minimum) against its own
  elements' cost.
  - Over 118 growths in the six runs above: median 1.31, but 11 gained under a quarter, a few nothing or less, and
    each of those was padded again a round later.
- **Cause:** a18 appends an element after the last one and re-routes the line's exit net. A re-route of a few nets
  finds shorter paths than the first, congested route took, and gives the element's delay back. lfsrfind ulink_n54:
  -241 / -172 ps to two sinks.
- **Tried:**
  - Placing the new element at the old tail's distance from the sinks (`a19_place_sinkdist.diff`): no change. The
    new element already went into the tail's own slice.
  - Inserting before the last element (`a19_insert_before_tail.diff`, the last one renamed g[m-1]): the exit route
    now stays identical, and growths under 0.25 fell to 1 of 31. But fold64's ulink_n96 still lost 51 ps: the
    in-slice hop it split had been routed at 576 ps and re-routed at 298.
- **Next, if taken up:** split the least-detoured hop. Rounds move with the whole trajectory from round 2, so judging
  it needs a multi-kernel A/B, not single runs. Rounds with these two: fold64 5 / lfsrfind 5 (x34 with the race
  change: 4 / 5).

### nest3 s1 with growth by insertion (`nest3_s1_insertion.txt`, 12-06)
- Under-gains below a quarter of own cost: 3 of 30 growths in each run (x34 on nest3: 3 of 33, 2 of 32). The median
  ratio rose (1.21 against 0.90), but the bad tail did not shrink. Over every insertion run, 7 of 91 growths were
  under 0.25, against 16 of 183 on x34: no difference.
- Rounds: 7 with v19's size_step.sh, 5 with the race check every round; 724 elements each (x34: 736 / 735). The
  trajectory parts at round 2 (ulink_n134_folink 13 -> 8, not 6), so the rounds follow the trajectory, not the fix.
- The insertion stays parked: it keeps the exit route but does not cut the under-gains.
