# Flow v18's task time by phase (2026-12-04 04:55 UTC)

Summed over the 39 finished tasks' phases.txt (research/tools/prof/phase_prof.py) on claude/cluster at this time:
suite13t_s5a_v18_1a (24 tasks), _1b (9), _2a (6). These parts ran on rulefast, without walkc.

| Phase | Wall s | Share | CPU s | Median per task | Max per task |
|---|---|---|---|---|---|
| gls-sim | 52185 | 37.2 % | 81291 | 1127 | 4645 |
| rule | 41395 | 29.5 % | 77984 | 755 | 4929 |
| gls-compile | 14077 | 10.0 % | 15963 | 363 | 711 |
| gls-delaycalc | 11813 | 8.4 % | 11553 | 253 | 794 |
| nextpnr | 4294 | 3.1 % | 5421 | 84 | 533 |
| gls-decode | 3517 | 2.5 % | 3938 | 81 | 158 |
| gls-gen | 3374 | 2.4 % | 4914 | 77 | 169 |
| gls-equiv | 3242 | 2.3 % | 3695 | 80 | 161 |
| python-other | 2750 | 2.0 % | 1913 | 45 | 434 |
| bitstream | 1354 | 1.0 % | 1272 | 26 | 112 |
| the rest | 2112 | 1.5 % | | | |
| **total** | **140209** | | | 3084 | 9077 |

- nextpnr is 3 % of a task. Research keeps the GLS (FOR-NPNR 2026-12-03 22:33); the rule is the part I took.
- With walkc (research's 61-route check: 0.632 of rulefast's wall), the rule would be about 19 % of this total.
- The longest rules: nest3 4929 s, gcd 4241 s, factorial 2833 s, spmv 2356 s, horner 2152 s. These tails set when a part finishes.
