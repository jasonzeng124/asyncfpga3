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
- What it shows: on this route the two pipelines reach the same EDGE / FIRST_FAIL.

## Start-test of val_dyn_pr5's body at 1aa177f1d4 (st5/, main session, 17:3x-18:00Z)
- vdynr.sh run locally: VR_TAG=st5, J=4, CPUs 16, 17, 32, 55, VR_TIMEOUT=1500. Uninterrupted (resume=no), wall
  1425 s. Image nextpnr 6e5d224472232d5d; generator stamp gensim@c6722b54/faithful/ea374ddf62+dirty (the pin plus the
  checkpoint patch).
- The rebuilt route id equals the old pin's saved state: fasm 523301d3, sdf 28487198. So the vvp rows, m1's rows and these
  rows all come from the same route.
- Result: status=OK, edge 6745, first fail 6720, ratio 0.622, 70 runs, negctl FAIL (5420), flip ok. This is the
  PREDICTION, which was written before the run.
- Against m1: all 69 of m1's (period, META) keys are present and equal in columns 3-12. One extra row, 5970 m0 FAIL,
  comes from J=4's batch boundary on ladder A. vvp's search ran it too, with the same verdict.
- Against the vvp rows (join_vvp_vs_st5_cols3-12.tsv): all 61 keys are present, and none differs in verdict. The calls-run
  columns differ on FAIL rows only (the generator stops at the first failing call).
- The farm request val_dyn_pr5 (filed 17:40Z) runs this body at 193647d4e1.
