# prime s2 x2, Dynamatic: the old pin's vvp sweep against the current pin's generator sweep (main session, 2026-12-23)

- vvp_8acc13adfc_sweep.tsv: the 61 rows that val_dyn_pr / pr2 / pr3 saved ($SHARED/local_parts/val_dyn/dynstate/
  val_prime_s2_x2/sweep/sweep.tsv, untagged = the old pin, 8acc13adfc's vvp), plus vvp_resume.log. These are the old
  pin's raw columns.
- gen_ea374ddf62_m1_sweep_sorted.tsv and gen_m1_result.txt: helper ckpt's m1 run (research/data/speed/ckpt, archived at
  8ed08fa81c), pin ea374ddf62 tag g0f0c8cdc, nextpnr 6e5d224472232d5d, generator 81c0ba4c. status=OK, edge 6745, first
  fail 6720, 69 runs.
- join_cols3-12.tsv: the 60 (period, META) keys in both. In each line, columns 2-11 are vvp's columns 3-12 and columns
  12-21 are the generator's.

Result:
- All 60 keys have the same verdict.
- 54 are equal in columns 3-12. The other 6 are FAIL rows (6510 m0, 6585 m0, 6610 m1, 6685 m1, 6710 m1, 6720 m1): vvp ran
  all 12 calls (11 OK), and the generator stopped after the first failing call (6 OK of 7).
- Old only: 5970 m0. New only: META 2 at 6745-6940, all PASS. That includes the single run vvp's search still had to do.
- What it shows: on this route the two pipelines reach the same EDGE / FIRST_FAIL. What it does not show: the route
  identity of m1's build against the saved state's (fasm 523301d3, sdf 28487198). The val_dyn_pr5 start-test checks that.
