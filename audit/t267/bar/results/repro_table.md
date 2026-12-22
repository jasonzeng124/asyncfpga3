| run | period ps | META | vvp | gen | gen log = vvp | CVC committed prep | CVC fixed prep | CVC (fixed) calls = vvp | CPU user s vvp / gen / CVC fixed |
|---|---|---|---|---|---|---|---|---|---|
| ship-like: nextpnr period | 12145 | 0 | PASS 13/13 | PASS 13/13 | byte-equal | PASS 13/13 | PASS 13/13 | equal | 32.1 / 0.12 / 1.15 |
| ladder top (1.5 x STA) | 13130 | 0 | PASS 13/13 | PASS 13/13 | byte-equal | PASS 13/13 | PASS 13/13 | equal | 29.6 / 0.11 / 1.12 |
| EDGE | 6880 | 0 | PASS 13/13 | PASS 13/13 | byte-equal | FAIL 10/13 | PASS 13/13 | equal | 40.4 / 0.16 / 1.25 |
| EDGE META 1 | 6880 | 1 | PASS 13/13 | PASS 13/13 | byte-equal | FAIL 12/13 | PASS 13/13 | equal | 42.0 / 0.16 / 1.25 |
| EDGE META 2 | 6880 | 2 | PASS 13/13 | PASS 13/13 | byte-equal | FAIL 10/13 | PASS 13/13 | equal | 40.6 / 0.16 / 1.22 |
| FIRST_FAIL (must FAIL) | 6855 | 0 | FAIL 11/13 | FAIL 11/13 | byte-equal | FAIL 7/13 | FAIL 11/13 | equal | 40.9 / 0.16 / 1.28 |
| FIRST_FAIL META 1 (not run by the search) | 6855 | 1 | PASS 13/13 | PASS 13/13 | byte-equal | FAIL 11/13 | PASS 13/13 | equal | 39.0 / 0.15 / 1.32 |
| FIRST_FAIL META 2 (not run by the search) | 6855 | 2 | PASS 13/13 | PASS 13/13 | byte-equal | FAIL 10/13 | PASS 13/13 | equal | 40.4 / 0.16 / 1.35 |
| ladder first fail | 6830 | 0 | FAIL 11/13 | FAIL 11/13 | byte-equal | FAIL 7/13 | FAIL 11/13 | equal | 40.4 / 0.15 / 1.29 |
| negative control 0.5 x STA | 4380 | 0 | FAIL 0/13 | FAIL 0/13 | byte-equal | FAIL 0/13 | FAIL 0/13 | equal | 15.2 / 0.03 / 0.53 |
| boundary at META 0 (1 ps grid) | 6861 | 0 | FAIL 11/13 | FAIL 11/13 | byte-equal | FAIL 7/13 | FAIL 11/13 | equal | 39.2 / 0.15 / 1.25 |
| boundary at META 0 (1 ps grid) | 6862 | 0 | PASS 13/13 | PASS 13/13 | byte-equal | FAIL 7/13 | PASS 13/13 | equal | 33.6 / 0.16 / 1.22 |
