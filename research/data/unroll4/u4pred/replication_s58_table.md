| kernel | role | s5 | s6 | s7 | s8 | mean | condition |
|---|---|---|---|---|---|---|---|
| countloop | selected | 2370 / 3624 (-34.6) | 2328 / 3600 (-35.3) | 2358 / 3558 (-33.7) | 2466 / 3534 (-30.2) | -33.5 % | mean <= -14 %, no seed >= 0: MET |
| xorshift | selected | 9576 / 14670 (-34.7) | 9936 / 14958 (-33.6) | 9708 / 14856 (-34.7) | 9474 / 16254 (-41.7) | -36.2 % | mean <= -14 %, no seed >= 0: MET |
| twoloops | selected | 4002 / 5676 (-29.5) | 3966 / 5850 (-32.2) | 4158 / 5550 (-25.1) | 3984 / 5448 (-26.9) | -28.4 % | mean <= -14 %, no seed >= 0: MET |
| quadrec | selected | 3306 / 5070 (-34.8) | 3306 / 3984 (-17.0) | 3294 / 3864 (-14.8) | 3276 / 3924 (-16.5) | -20.8 % | mean <= -14 %, no seed >= 0: MET |
| lfsrfind | control | 7596 / 6672 (+13.8) | 7578 / 6150 (+23.2) | 7602 / 6816 (+11.5) | 5496 / 6678 (-17.7) | +7.7 % | mean above -14 %: MET |
| varshift | control | 5892 / 6390 (-7.8) | 6210 / 6012 (+3.3) | 6198 / 5844 (+6.1) | 6156 / 5478 (+12.4) | +3.5 % | mean >= 0: MET |
all 48 PASS 4/4 rule-clean EQUIVALENT ffmux-clean: True
selected geomean x4/x2 over 16 pairs: 0.699
