# a115_raw: rule Ch's delta on the raw arc set (formal A116 on Q-A115-1; helper a114, 2026-12-23)

The main session saved this report from the helper's final message. MANIFEST.txt gives the md5 of every file.

**HELD for batch R1**, which lands in one commit so the rule code moves once: divack_recut.patch + racemc_sd0.patch +
this patch + ixrow_v2. Checked: the four (with ixrow v1) apply in that order at 35d54d4d38.

## The patch
a115_raw.patch, md5 1955e5b68d0e08e07ebc8ccdd87af52a, 2 files, +16 / -8. Based on 6683e5b625; it also applies at a3cb05fa07
and at 35d54d4d38.
- **tighten.py:** main() copies the arcs before prune_dead (`raw = {s: list(lst) ...}`) and calls
  `hold_delta(raw, tail, ram)`. The docstring, the comment block and the Ch line say "raw arcs, formal A115 / A116".
- **corner_audit.py:** the Ch row text and the GATE comment are updated; the parse regex is unchanged.
- signoff_audit.py is untouched. Its twin maps whatever dict it is given, and the twin follows: the sign-off's Ch (a) at
  FAST on gather_s4 equals formal's column exactly (+1789 / +2202 / +1632 / +1349).

## Why
Formal A116: the INIT-pruned graph is admissible only under "no glitch on a pin the LUT ignores". That holds in the
pin-delay model; for silicon it rests on vendor engineers' statements, not a datasheet. Formal recommends the raw arcs,
since a glitch at the port mux select is what would corrupt the sampled payload.

## Results, before -> after
Sign-off Ch (a / b), routes rebuilt to a114's identities (gather_s4 3116f8cb, mul_s1 b2b54b78), npnr_a18:

| route, corner | before | after |
|---|---|---|
| gather_s4 FAST | 1947/2613, 2360/3017, 1786/3016, 1503/2693 | 1789/2455, 2202/2859, 1632/2862, 1349/2539 |
| gather_s4 SLOW (a), each -315 | 5635 / 6763 / 5039 / 4593 | 5320 / 6448 / 4724 / 4278 |
| mul_s1 FAST (a) | 2458 / 2684 / 2820 / 2866 | 2279 / 2505 / 2596 / 2642 |
| mul_s1 SLOW (a) | 6503 / 7123 / 7228 / 7306 | 6163 / 6783 / 6724 / 6802 |

- No other row moved: S rows, joindip output and pad cost are unchanged.
- Plain runs (band 0.20, --no-size): gather_s4 Ch margins drop 199-202 ps (lowest +3647); mul_s1 224-301 (lowest
  +4283). Both stay CLEAN; no other line differs.

## Tests
- a116_q3_gather_test: tighten's delta equals formal's table on all 8 values. It PASSes on the new code, FAILs at
  a3cb05fa07 (12 checks off) and FAILs under its NEG.
- The constructed delta test and the no-path test PASS; their NEGs FAIL.
- Stage-B ch_test and s_credit_check (gather_s4, mul_s1) PASS.
- Prediction (11:48:40Z, before any change): every Ch value matched exactly.

## Not shown
Two routes, one seed each; no GLS; no board.
