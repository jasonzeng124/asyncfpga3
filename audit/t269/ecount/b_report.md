Per route: negative kernel E rows / distinct mux-steer instances, at each corner (FAST_MIN | meas | SLOW_MAX).

| route | E rows | raw 1.0/1.0 | 0.90/1.10 | **0.772/1.155** | 0.95/1.05 | 1.0/1.10 |
|---|---|---|---|---|---|---|
| prime_s1 | 33 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 28/15 \| 28/15 \| 19/10 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 |
| if_loop_3_s1 | 40 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 4/4 \| 4/4 \| 3/3 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 |
| ns_search_s1 | 110 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 24/14 \| 24/14 \| 12/9 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 |
| fir_s1 | 10 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 1/1 | 0/0 \| 0/0 \| 0/0 | 0/0 \| 0/0 \| 0/0 |

Routes (of 4 measured) with >= 1 negative kernel E row:

| corner | raw 1.0/1.0 | 0.90/1.10 | **0.772/1.155** | 0.95/1.05 | 1.0/1.10 |
|---|---|---|---|---|---|
| fastmin | 0 | 0 | 3 | 0 | 0 |
| meas | 0 | 0 | 3 | 0 | 0 |
| slowmax | 0 | 0 | 4 | 0 | 0 |

Worst row per route and corner under 0.772/1.155 (t in ps; m = guarded margin; flow lines = the line E-bound at that request pin in the shipped lines files, band:ps_left(size->proposed)):

| route | corner | request pin | t_req | t_sel | t_c | S/R | raw | 0.90/1.10 | 0.772/1.155 | 0.95/1.05 | 1.0/1.10 | flow lines |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| prime_s1 | fastmin | ucond_br12.u\$LUT5/A5 | 95232 | 69361 | 0 | 0.7283 | 25871 | 9411 | -6592 | 17641 | 18934 | 0.31:385(512->512) |
| prime_s1 | meas | ucond_br12.u\$LUT5/A5 | 135387 | 97069 | 0 | 0.7170 | 38318 | 15072 | -7595 | 26695 | 28611 | 0.31:385(512->512) |
| prime_s1 | slowmax | ucond_br12.u\$LUT5/A5 | 269836 | 189347 | 0 | 0.7017 | 80489 | 34570 | -10382 | 57529 | 61554 | 0.31:385(512->512) |
| if_loop_3_s1 | fastmin | umux4.uj0/A5 | 1103 | 784 | 0 | 0.7108 | 319 | 130 | -54 | 224 | 240 | 0.20:222(4->4);0.31:112(4->4) |
| if_loop_3_s1 | meas | umux3.uj0/A3 | 1380 | 976 | 0 | 0.7072 | 404 | 168 | -61 | 286 | 306 | 0.20:161(4->4);0.20:161(2->2);0.31:42(4->4);0.31:42(2->2) |
| if_loop_3_s1 | slowmax | umux5.uj0/A5 | 2288 | 1634 | 0 | 0.7142 | 654 | 261 | -120 | 457 | 490 | 0.20:133(2->2);0.31:59(2->2) |
| ns_search_s1 | fastmin | ucond_br10.u\$LUT5/A5 | 4590 | 3524 | 0 | 0.7678 | 1066 | 254 | -526 | 660 | 713 | 0.20:93(17->15);0.31:149(17->17) |
| ns_search_s1 | meas | ucond_br10.u\$LUT5/A5 | 6501 | 4728 | 0 | 0.7273 | 1773 | 650 | -442 | 1211 | 1300 | 0.20:93(17->15);0.31:149(17->17) |
| ns_search_s1 | slowmax | umux19.uj0/A2 | 2280 | 1698 | 0 | 0.7447 | 582 | 184 | -201 | 383 | 412 | 0.20:104(2->2);0.31:48(2->2) |
| fir_s1 | fastmin | umux1.uj0/A5 | 1079 | 694 | 0 | 0.6432 | 385 | 207 | 31 | 296 | 315 | 0.20:38(4->3);0.31:163(4->4) |
| fir_s1 | meas | umux1.uj0/A5 | 1519 | 987 | 0 | 0.6498 | 532 | 281 | 32 | 406 | 433 | 0.20:38(4->3);0.31:163(4->4) |
| fir_s1 | slowmax | umux0.uj0/A5 | 2548 | 1706 | 0 | 0.6695 | 842 | 416 | -3 | 629 | 671 | 0.20:43(3->2);0.31:197(3->3) |

Largest S/R (least headroom) per route over the three corners:

| route | corner | request pin | t_req | t_sel | S/R | raw | 0.90/1.10 | 0.95/1.05 | 1.0/1.10 | flow lines |
|---|---|---|---|---|---|---|---|---|---|---|
| prime_s1 | fastmin | ucond_br10.u\$LUT5/A4 | 9500 | 7708 | 0.8114 | 1792 | 71 | 931 | 1021 | 0.20:133(39->35);0.31:89(39->39) |
| if_loop_3_s1 | fastmin | umux3.uj0/A3 | 955 | 683 | 0.7152 | 272 | 108 | 190 | 203 | 0.20:161(4->4);0.20:161(2->2);0.31:42(4->4);0.31:42(2->2) |
| ns_search_s1 | fastmin | ucond_br10.u\$LUT5/A5 | 4590 | 3524 | 0.7678 | 1066 | 254 | 660 | 713 | 0.20:93(17->15);0.31:149(17->17) |
| fir_s1 | slowmax | umux0.uj0/A5 | 2548 | 1706 | 0.6695 | 842 | 416 | 629 | 671 | 0.20:43(3->2);0.31:197(3->3) |

Overall largest S/R: 0.8114 (prime_s1, fastmin, bridge_i.udut.ucond_br10.u$LUT5/A4). With no guard the row fails when the select leg runs 23.2 % slower than the request leg relative to their modelled delays (1/ratio = 1.232), e.g. request x 0.811 with select x 1.0, or a symmetric split request x 0.896 / select x 1.104.
