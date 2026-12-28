# ctl_widen: dyn_ctl.sh's flip control reaches every Dynamatic kernel/front (helper dynbuf3, 2026-12-23; LANDED)

The patch is ctl_widen.patch (md5 f317f847). It changes research/tools/ctl/dyn_ctl.sh and adds research/tools/ctl/test_ctl_widen.sh.
judge38.py is unchanged: it is inside rcache's DYN_TOOLS key.

- **Why.** HEAD's flip choice found no flippable word on 5 of 77 kernel/fronts:
  - on loop_path@front, matrix@front_val and test_memory_12@front_val, every call is void and element 0 of the first
    array is degenerate;
  - on share_test_2@front and matrix@front_val_u4, the only flippable word is in call 0, which HEAD skips.
  - Every such row came back CONTROL-FAILED, with ctl_flip=BAD(NONE). Without the patch that is 20 of 84 ompb rows,
    37 f20 rows, 50 f22 rows and 15 alt rows.
- **The fallback.** It runs only when HEAD's choice gives NONE. Its order is fixed and keyed on no kernel:
  1. the first call whose result is flippable, call 0 included, judged with judge38.py --flip j;
  2. otherwise the first element, scanning calls, then arrays in memgeo order, then elements, whose value masked to the
     array's width is not 0, all-ones, 5a5a5a5a or a5a5a5a5. The unchanged judge38.py judges it against a copy of
     BUILD's expected data with that one element XORed 0x5a5a5a5a.
  The control counts as ok only if exactly call j is wrong, through that array alone, at exactly that element.
- **Selection.** Over 77 kernel/fronts x 3 route.txt contents (231 choices, choice_77x3_old_new.tsv), the choice is
  identical to HEAD's wherever HEAD found a flip. Only the 5 NONE kernel/fronts above change.
- **Real run.** The helper re-ran dynbuf_ompb task 37 (matrix@front_val_u4, x4, VAL + WRAP38_PORTB=1, seed 1) at
  5aa3ff670c with the patch:
  - status=OK, ctl_neg=ok, ctl_flip=ok;
  - the flipped judgment is "call 0: array inA: 1 of 900 elements differ (first [1] 00000004, C 5a5a5a5e)";
  - it is the same route as before: fasm ee15a2da964d, sta_so_slow 12130.0;
  - test_dyn_ctl.sh on the kept build: case 1 ok/ok; its NEG (judge38 always PASS) gives BAD/BAD.
  The prediction (PREDICTION_ctlwiden.txt, 13:42:56Z) held.
- **Synthetic test.** test_ctl_widen.sh, re-run by the main session at b959b62212+:
  - patched: 10/10 PASS, rc 0 (test_ctl_widen_main_patched.txt);
  - HEAD's dyn_ctl.sh: c3-c6 and n1 FAIL, rc 1 (test_ctl_widen_main_head.txt).
- **NEG on a degenerate word.** A flip of a degenerate word is always caught, because the XOR changes the word, so
  "not caught" cannot be shown. The skip list protects against a vacuous control instead, which test n2 shows:
  all-zero arrays and a dead read-back pass at P, and a forced flip of a[0]=0 still fails exactly call 0.
- **Not shown.** One real route. The rows that were CONTROL-FAILED by NONE before this landing are not re-run here; the
  f20 / f22 drafts carry the patch. matrix's flip lands on an input array (inA); it runs the same judge comparison code
  as outC.
