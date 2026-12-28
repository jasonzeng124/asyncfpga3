| route | experiment | run-1 windows ps per vector | delta vs base ps (per vector) | sum delta ps | errors |
|---|---|---|---|---|---|
| test_memory_12_s2_x2 | per-input ideal: a_start's copies fall at a_start's ack + D, start's own copies at start's ack + D | 146723,147721,147721 | +0,+0,+0 | +0 | 0 (PASS 3/3) |
| test_memory_12_s2_x2 | positive control: a_start's copies held 50 ns past their fall | 146723,147721,147721 | +0,+0,+0 | +0 | 0 (PASS 3/3) |
| test_memory_12_s2_x2 | positive control: start's own copies held 50 ns past their fall | 190922,192298,192298 | +44199,+44577,+44577 | +133353 | 0 (PASS 3/3) |
| test_memory_10_s1_x2 | positive control: n's copies (ulink_n_arg1) held 50 ns past their fall | 391529,393673,120709,28649,28028,28028,306026 | +50000,+50000,+0,+0,+0,+0,+50000 | +150000 | 0 (PASS 7/7) |
| test_memory_10_s1_x2 | positive control: a_start's copies (umem_controller1_uhold) held 50 ns | 341529,343673,120709,28649,28028,28028,256026 | +0,+0,+0,+0,+0,+0,+0 | +0 | 0 (PASS 7/7) |
| test_memory_10_s1_x2 | positive control: the end-hold copies (start passed to end) held 50 ns | 341529,343673,120709,28649,28028,28028,256026 | +0,+0,+0,+0,+0,+0,+0 | +0 | 0 (PASS 7/7) |
| test_memory_10_s1_x2 | positive control: the pins merged with start's request (ucmpi0 join, cond_br2, cond_br4) held 50 ns | 390972,393116,120709,28649,28028,28028,305469 | +49443,+49443,+0,+0,+0,+0,+49443 | +148329 | 0 (PASS 7/7) |
| test_memory_10_s1_x2 | per-input ideal (variant i): n's and a_start's copies fall at their own acks + D (acks latched at the C-tree); merged pins at the normal fall | 340972,343116,120709,28649,28028,28028,255469 | -557,-557,+0,+0,+0,+0,-557 | -1671 | 0 (PASS 7/7) |
