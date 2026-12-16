# v22: flow v22's NEW routes as board_rebuild.sh specs (the 13 kernels v22 changes x seeds 1-4)

Flow v22 = v21 (= v20 + lutvar + rule6, exact) + storegen (fe_predicate's store form, emit's predicated store), the bank
(emit / mem's banked two-port port), criterion C (fe_unroll's memory refusal lifted where every controller is banked or
has at most 2 accessors) and the dump split (research/data/gsplit/dumpsplit2.patch, exact on 61 / 61). Only 13 suite
kernels get a new netlist: fill (storegen) and criterion C's 12 (fir image_resize mul_example share_test_2 sumi3_mem
stencil_2d test_bitint test_flatten_array sobel test_stdint vector_rescale video_filter). **Every other kernel's v22 route
is its v20 route: research/data/suite/board/v20.** No full-suite rerun: nothing else's netlist or sizing changes.

Where each spec comes from (mk_board_specs.py OUT RESULTS --all --inplace --stagefix --part-env REQUEST, one call per group):
- C's 11 other than image_resize: the A/B arms that judged them, suite13t_s5a_v21um_a (seeds 1-2) and _um_b (seeds 3-4),
  both flow v21 + the unrolled fixture + BDC_MEM_BANK=1. Each arm's fixture (research/data/unrollmem/fixtures) is
  byte-identical to v22's cloud/fixtures/frontend (md5, 12 / 12), and BDC_MEM_BANK=1 is v22's code (the knob is no
  longer read), so a spec that rebuilds to its sdf at v22 IS v22's route.
- image_resize: suite13t_s5a_v21bk (seeds 1-4; its fixture f4b277ac = um's and v22's).
- fill: suite13t_s5a_v22f, run locally on v22 itself (research/data/storegen/suite13t_s5a_v22f.sh, results_v22f/):
  v21sg's routes could not be made into specs (their files went with a job's /tmp), so they were rerun. All 4 seeds
  reproduced v21sg's sdf and call latency exactly (db5be452 / cc81a696 / 100f767d / ad5249cd; 1260 / 1260 / 1242 / 1206
  ns), PASS 4/4 rule-clean EQUIVALENT ffmux-clean.
FASM: filled from rebuilds at v22 (bqfill_v22 on the farm; fir s1 and fill's four locally), each `board_rebuild: K seed S
OK -- sdf <the spec's>`. A spec whose rebuild does not hit its sdf would be a finding against the adoption, not a route.
