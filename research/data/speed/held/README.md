# Held patches (not applied)

LANDED 2026-12-22 13:1x UTC, gensuite_a / b / c / v all submitted: gen_s6.patch (a81e2b3a33, own commit), then gen_dyn_wide +
gen_dyn_portb + gendyn_campaign (a5168e0168); research/data/speed/gen = tree 5ac8d6b4 = the gen_dyn helper's tested tree
96a221bff5. Still HELD: gen_vcd.patch, switch/gensim_switch.patch, switch/repin/repin.patch, gen_annot/gen_annot.patch (+ gen_annot_repin).
Checked 2026-12-22 14:2x UTC at HEAD 8cf1c24572+: they apply in this order, each with git apply --index: gensim_switch,
repin, gen_vcd (v2, md5 e8ee4e5b), gen_annot, gen_annot_repin. gen_vcd v1 (md5 71035ba7) stopped applying after gen_x7's
commit e6eaf83335 appended to research/data/speed/gen/README.md; v2 = v1 re-cut with that README conflict resolved
(both sections kept). Every other file of v2 is identical to v1's (checked by index listing).

Rule (journal 12-22): no generator change lands until gensuite_a / b / c / v are all "submitted". The four parts check
out HEAD when they are submitted, and all four must test the same generator (9ec2733f40's).

- gen_s6.patch (md5 9203e379; made against 9ec2733f40, also applies at b9653d2c1d): generator stage 6. The x DONE/HANG merge
  ("@ANE") is now modelled. RAMB18 port B becomes the default (GENSIM_PORTB is removed). Combinational BCASC, and z
  through a mux with an x select (with a refusal for every other z source). The evidence is inside the patch
  (research/data/speed/gen/stage6/), and the helper's working state is in gen_s6_STATE.txt. Census, ours side: 139
  -> 175 accepted, 0 refused. Dynamatic side: 171 accepted, 4 refused (image_resize x2 s1-s4, the WRAP38_PORTB host).
  Not shown: the annotation gate, Dynamatic's port B host, and routes_x.tsv beyond the routes checked.
  Lands in its own commit once gensuite_a AND gensuite_v are both submitted (M3 needs only gensuite_v).

- gen_dyn (helper, 2026-12-22 09:0x UTC; gen_dyn_MANIFEST.txt, gen_dyn_REPORT.md). Apply AFTER gen_s6.patch, in this
  order: gen_dyn_wide.patch (md5 6e82ce51), gen_dyn_portb.patch (7f02a4bc), gendyn_campaign.patch (29bc4362). Checked at
  44484e2272: all four apply, and research/data/speed/gen/ is then identical to the helper's tested tree (96a221bff5;
  only __pycache__ differs).
  - gen_dyn_wide: the generator accepts the wide_args Dynamatic host (xbingcd). s1 / s4 are SAME, a failing row and
    its call trace are byte-identical to vvp, and a control without the change HANGs.
  - gen_dyn_portb: evidence plus the census. The WRAP38_PORTB refusal was a wrong prediction: that flag does not touch
    dynsil_ps7.v (still the pinned sha), so no generator change was needed. image_resize x2 s1-s4: 108 / 108 sweep rows
    SAME, a fresh vvp vs generator byte compare at 5 periods (including a HANG and a wrong_array FAIL), whole-run
    traces IDENTICAL with port B active. Dynamatic census 175 / 175.
  - gendyn_campaign: the Dynamatic-side campaign body suite/dyn/dg_task.sh, with 226 routes that have references and
    requests gendyn_a (151 tasks) / gendyn_v (75), 2 cores, 16G, 360 min, ~136 core-h. Local runs: 24 routes, 23 SAME
    and 1 NO-CHECK as predicted (share_test_2 s1: its reference is a result line only). A +1 ps negative control comes
    out DIFFERS, caught only by the trace; rows and edge cannot see it below the 25 ps sweep step. Two body bugs were
    found locally and fixed: yosys cell names carry the build path, so the body now builds where the references did;
    and the edge columns of resumed references depend on which rows ran.
  - The requests are filed only after this whole set lands at HEAD and gensuite has drained (250 tasks per account).

- switch/ (gen_switch helper, 2026-12-22 ~10:1x UTC): gensim_switch.patch (sha256 40d1ee79..., one patch, ours + Dynamatic),
  to apply AFTER the four patches above, in its own commit. switch/MANIFEST.txt gives each file's final repo path; README.md
  and callsites.txt REPLACE research/data/speed/gen/flow/'s at landing. It has no knob and no fallback (GENSIM_SRC is
  removed), and a refusal ends the task with status=GENSIM-REFUSED. It changes the suite_one draw key and auto_size's
  full-stack key (one miss each). The landing checklist is in switch/README.md. Checks re-run on the switched tree are
  byte-identical to vvp (draws x5, the tm12 s4 edge ladder, a validation build, Dynamatic sweep38 at 5 periods,
  dg_task a136), with zero vvp calls (PATH shims); the negative control DIFFERS.
  Still vvp after it: fullstack_dump.sh, corner/fullstack_bands.sh and whole_dump.sh (gen_vcd's), the SDF annotation
  gates, Dynamatic's RTL checks, and the Dynamatic farm bodies until they are re-pinned from 8acc13adfc.
- switch/repin/ (dynrepin, 2026-12-22): repin.patch re-pins the Dynamatic farm bodies (vdyn.sh, vdynr.sh, dynedge38_u8 / u8b,
  dynedge38_u4b_body, local job_dyn.sh) from 8acc13adfc's vvp to the switch commit (research/tools/dyn38c/pin38.sh, found by
  content), with edge38_cache_gensim.patch v2 (no resume across pins). Apply AFTER gensim_switch.patch, own commit, under
  switch/README.md's landing item 5 (gendyn_a / v SAME first; pin38_show must name the switch commit). 6 farm routes SAME locally.
- gen_vcd.patch (helper gen_vcd, 2026-12-22; md5 71035ba7, 119 files incl. research/data/speed/gen/vcd/): the full-stack
  dump (fullstack_dump.sh, its whole_dump.sh, corner/fullstack_bands.sh) on the generator, no vvp, no switch. Applies after
  gen_s6 / gen_dyn_wide / gen_dyn_portb / gendyn_campaign, in either order with gensim_switch.patch (same tree, checked).
  7 judged routes (x2, x4, x8 + 27 DSP48E1, p8, mul_example, gather, test_memory_12): run.log identical; dump.vcd identical
  per variable; 24-30 reader outputs identical per route; negatives (+1 ps ICBUF, one value line dropped) caught.
  CPU 3.3x less. Moves the same memo keys as gensim_switch: land both in ONE quiet window. With it, take the one-line fix
  the helper found but could not make (a memo key): eventgraph.py's "in trace only / in graph only" lines print sets in
  hash order (check.txt differs between runs on one dump; P, nodes, arcs do not) -> sorted(). gen_vcd_REPORT.md,
  gen_vcd_MANIFEST.txt, gen_vcd_README_stage7.md.
- gen_annot/ (helper gen_annot, 2026-12-22): gen_annot.patch puts the SDF annotation gate on the generator in gls38.sh and
  bench_gate.sh (GATE_ANNOTATE), with no switch back to iverilog. Arc-placement accounting: every SDF arc is placed, or
  named and refused. SAME verdict as iverilog's gate on 14 routes (ours x2 / x4 / x8 + 27 DSP48E1 / p8 / DSP + RAMB18
  port B / cascade / tm12 rung; Dynamatic x2 / x4 / x8 / wide / port B / tm12 x4 / fibcall). Of 30 injected defects it
  refuses 30; iverilog's gate fails 10 and passes 20, among them dropped arcs or INTERCONNECTs that silently become nominal
  or 0 ps, and a COND arc gen.py bakes unconditionally. It also found that the old gls38 rule passes a MISSING annot.sdf.
  gen_annot_repin.patch moves pin38.sh's values to include it; land it as ONE re-pin with repin.patch (its values hold
  only if gen_vcd lands first, else take them from pin38_show at landing). Same memo keys as gensim_switch / gen_vcd:
  the same quiet window. NOT shown: CARRY4 / DSP48E1 / RAMB18 arc completeness, a wrong delay band (passes both gates), a
  farm run.
