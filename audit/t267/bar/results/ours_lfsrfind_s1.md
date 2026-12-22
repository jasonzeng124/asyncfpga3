| run | rung | META | vvp | gen (merged) | gen -faithful | CVC committed prep | CVC fixed prep | CPU user s: vvp / gen / CVC fixed |
|---|---|---|---|---|---|---|---|---|
| ship | ship | 0 | PASS 10/10 cyc 1034 | log byte-equal | log byte-equal | PASS 10/10 cyc 1034; verdict and BENCHRES = vvp | PASS 10/10 cyc 1034; verdict and BENCHRES = vvp | 54.48 / 0.48 / 3.74 |
| knife-edge rung | ke | 0 | PASS 10/10 cyc 998 | log byte-equal | log byte-equal | PASS 10/10 cyc 998; verdict and BENCHRES = vvp | PASS 10/10 cyc 998; verdict and BENCHRES = vvp | - / 0.46 / 3.44 |
| rung | ke1 | 0 | PASS 10/10 cyc 978 | log byte-equal | log byte-equal | PASS 10/10 cyc 978; verdict and BENCHRES = vvp | PASS 10/10 cyc 978; verdict and BENCHRES = vvp | - / 0.47 / 2.92 |
| rung | d1 | 0 | PASS 10/10 cyc 940 | log byte-equal | log byte-equal | PASS 10/10 cyc 940; verdict and BENCHRES = vvp | PASS 10/10 cyc 940; verdict and BENCHRES = vvp | - / 0.45 / 2.80 |
| rung | d2 | 0 | PASS 10/10 cyc 918 | log byte-equal | log byte-equal | PASS 10/10 cyc 918; verdict and BENCHRES = vvp | PASS 10/10 cyc 918; verdict and BENCHRES = vvp | - / 0.45 / 2.90 |
| EDGE | d3 | 0 | PASS 10/10 cyc 898 | log byte-equal | log byte-equal | PASS 10/10 cyc 898; verdict and BENCHRES = vvp | PASS 10/10 cyc 898; verdict and BENCHRES = vvp | 51.47 / 0.46 / 3.32 |
| EDGE META 1 | d3 | 1 | PASS 10/10 cyc 898 | log byte-equal | log byte-equal | PASS 10/10 cyc 898; verdict and BENCHRES = vvp | PASS 10/10 cyc 898; verdict and BENCHRES = vvp | - / 0.45 / 2.92 |
| EDGE META 2 | d3 | 2 | PASS 10/10 cyc 898 | log byte-equal | log byte-equal | PASS 10/10 cyc 898; verdict and BENCHRES = vvp | PASS 10/10 cyc 898; verdict and BENCHRES = vvp | - / 0.45 / 3.44 |
| FIRST_FAIL (must FAIL) | d4 | 0 | X (ValueError on X) | REFUSED (rc 4: bs[1] is x: the DONE/HANG string merge i) | REFUSED (rc 4: bs[1] is x: the DONE/HANG string merge i) | PASS 10/10 cyc 854; **differs** | X (Traceback); differs (X printed differently) | 38.37 / 0.02 / 1.18 |
| below FIRST_FAIL (not run by the search) | d5 | 0 | X (ValueError on X) | REFUSED (rc 4: bs[1] is x: the DONE/HANG string merge i) | - | PASS 10/10 cyc 840; **differs** | X (Traceback); differs (X printed differently) | - / 0.02 / 1.18 |
| below FIRST_FAIL (not run by the search) | d6 | 0 | X (ValueError on X) | REFUSED (rc 4: bs[1] is x: the DONE/HANG string merge i) | - | X (Traceback); differs (X printed differently) | X (Traceback); differs (X printed differently) | - / 0.02 / 1.18 |
