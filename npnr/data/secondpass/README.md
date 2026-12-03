# Second pass of in-place sizing: placement made for the final sizes (2026-12-03)

Pass 1: the 12-03 in-place sized routes (start = est x kind median). Pass 2: the same v16 spec (structure, seed,
rewrite), synthesised from the sizes pass 1's route has (every 1 raised to 2, as the flow floors starts), placed
fresh, sized in place again (tc/x32), full stack. Scripts: q2.sh, go2.sh; prediction: PREDICTION.md (written first).

| kernel | pass-1 P | pass-2 P | change | pass-2 evaluations | start sum pass 1 -> 2 |
|---|---|---|---|---|---|
| binary_search s3 | 26971 | 28221 | +4.6 % | 5, clean | 386 -> 311 |
| collatz s1 | 13536 | 12941 | -4.4 % | 4, clean | 181 -> 123 |
| xorshift s1 | 13502 | 13459 | -0.3 % | 5, clean | 197 -> 149 |
| horner s1 | 16910 | 17458 | +3.2 % | 5, clean | 221 -> 189 |
| memsum s1 | 21314 | - | - | seeds 1 / 101 / 201 missed the bench clock (82.8, 77.2, 75.7) | 238 -> 193 |

Geomean over the 4: +0.7 %. Predicted: geomean -5 .. +1 % (held), no kernel worse by > 3 % (failed: +4.6, +3.2),
2-3 evaluations (failed: 4-5). Reading: placing for the final netlist gives nothing beyond route noise (~5 %); even
from the final sizes the rule needs 4-5 evaluations on a new placement, because each line's need moves with the
placement. So no in-nextpnr re-place after sizing. An earlier run of this test (p2.sh) was void: its starts kept
1-element lines (no copy template) and it ran on x31, which had the re-route crash.

```
collatz_s1 pass1 collatz_s1_szm | start1 sum 181 start2 sum 123 | q2 evals 4 round 4 clean elements 99 | seeds seed 1: built  | collatz_s1_szm_q2 55a7dab5 P=12941 odata=00000105  VERDICT: EQUIVALENT  ffmux-clean | 989s
xorshift_s1 pass1 xorshift_s1_szm | start1 sum 197 start2 sum 149 | q2 evals 5 round 5 clean elements 114 | seeds seed 1: built  | xorshift_s1_szm_q2 c558c8ce P=13459 odata=cd3132bf  VERDICT: EQUIVALENT  ffmux-clean | 1164s
Q2 p2b DONE
binary_search_s3 pass1 bs3_rpB | start1 sum 386 start2 sum 311 | q2 evals 5 round 5 clean elements 284 | seeds seed 3: built  | bs3_rpB_q2 d4ba5558 P=28221 odata=00000000 odata=00000028 odata=00000029 odata=00000032 odata=00000063 odata=00000064 od | 2379s
memsum_s1 pass1 memsum_s1_sz | start1 sum 238 start2 sum 193 | q2 evals 1 | seeds seed 1: round 1 bench_clock 82.8226 below fmin 83 seed 101: round 1 bench_clock 77.2439 below fmin 83 seed 201: round 1 bench_clock 75.7117 below fmin 83  |  | 248s
horner_s1 pass1 horner_s1_szm | start1 sum 221 start2 sum 189 | q2 evals 5 round 5 clean elements 169 | seeds seed 1: built  | horner_s1_szm_q2 a8fe3d73 P=17458 odata=00000000 odata=0000000a odata=00000053 odata=0000005a odata=00007f80 odata=11919 | 1649s
Q2 p2a DONE
Q2 ALL DONE
```
