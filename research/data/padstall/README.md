# Rule-E pad runaway: CA_PAD_STALL_PS (2026-11-30; staged, NOT applied -- research/tools/corner_audit.py is a memo key of flow v14's running farm parts)

**The defect.** corner_audit.py's step 3 verifies the padded sizes on the corner SDF and pads again whatever is still
short. When the padded line sits on BOTH sides of a race, every element added leaves the same deficit, and the loop
pads element by element until max_iter. Examples:
- rule E's steer race, with request and condition both through one fork-out line;
- fill's FIFO preview, it 2 at band 0.31: ulink_n35__1_folink 1 -> 33 elements for a -24 ps deficit that never moved;
- sqrtsub s2 flow v14: 72 elements, 27.9 of its 34.3 ns period (+76 % against v13's same seed);
- twoloops s2: 66 elements, 26 of 35 ns.

The flow's ratchet then keeps the runaway even when the next route's audit floors the line (fill: "33 -> 1 floor 1"
at it 3, shipped with 33).

**The fix (opt-in `CA_PAD_STALL_PS=N`; unset, corner_audit.py's sizing is byte for byte as before):** in step 3, if a
still-short constraint's margin moved less than N ps since its line was last padded, that pad is undone and the line is
excluded for that constraint. pad_target() then picks the next line by slope, or the constraint is reported
unfixable, as before. Diff: corner_audit_padstall.patch (apply_padstall.py applies it to a copy).

**Test, the runaway reproduced offline** (fill v14fifo it 2's seed1 audit inputs, band 0.31, the flow's exact
environment: auto_size.sh's corner_audit command with v14's CA_* / BD_* variables):

| arm | lines changed | kernel links | verify: sized constraints below slack | ulink_n35__1_folink |
|---|---|---|---|---|
| corner_audit.py as is (= the flow's ca_2_0.31.txt, every proposal identical) | 27 | 168 -> 215 | **2** | 1 -> 33 |
| patched, knob unset | identical sizes.vh; the report differs only in its output path | | | |
| patched, CA_PAD_STALL_PS=10 | 28 | 168 -> **184** | **0** | 1 -> 3 ("PAD 3->4 ... STALL: bought +0 ps, undone"); ulink_n44_folink 2 -> 3 instead |

So on this route the runaway was not only bloat. It kept the audit from finding the line that closes the race: with
the stall check the corner verifies CLEAN with 31 fewer elements. One route, one corner: the flow-level test (a
local_part.sh A/B, then a farm A/B) comes after the v14 parts are in and the patch can be committed. Files:
fill_v14fifo_it2_0.31_{orig,unset,stall10}.txt and _sizes.vh.

**How often (scan of every v14 farm result's corner audits, 2026-11-30 08:0x UTC): 19 distinct routes ran away** (a
>= 3-step chain of +1 pads on one line for one constraint), about 8 % of the judged routes. Most stopped at the
30-step limit, 1 -> 32-38 elements; iterative_sqrt s4 reached 71 over three audits:
- divmods s1; factorial s1; spmv s1; cmpchain s2 / s3; nested s2 / s3; digitsum s2; digitdiv s2;
- sqrtsub s2 / s4; test_memory_2 s2 / s3 (and st2's s3 / s4); fill s3 / s4; if_loop_1 s3; if_loop_2 s3;
- iterative_sqrt s4.

The ratchet keeps a runaway into the shipped route, as on sqrtsub s2 (+76 % against v13). The farm A/B on those 13
kernels x 4 seeds is staged here (suite13t_s5a_v14ps.sh), to file once the patch is committed. Its prediction: routes
whose audits never stall rebuild as v14's (same P); the runaway routes fall; none loses PASS.
