| round | band | verdict | OLD CPU s | NEW CPU s | NEW/OLD |
|---|---|---|---|---|---|
| usqrt/r1 | 0.31 | SAME(9 files+stdout) | 40.4 | 37.4 | 0.927 |
| usqrt/r1 | 0.20 | SAME(9 files+stdout) | 34.1 | 32.7 | 0.959 |
| usqrt/r2 | 0.31 | SAME(9 files+stdout) | 31.4 | 30.0 | 0.955 |
| usqrt/r2 | 0.20 | SAME(9 files+stdout) | 29.4 | 28.8 | 0.982 |
| usqrt/r3 | 0.31 | SAME(9 files+stdout) | 28.6 | 28.4 | 0.994 |
| usqrt/r3 | 0.20 | SAME(9 files+stdout) | 28.0 | 29.1 | 1.037 |
| usqrt/r4 | 0.31 | SAME(9 files+stdout) | 29.3 | 28.2 | 0.961 |
| usqrt/r4 | 0.20 | SAME(9 files+stdout) | 30.1 | 28.3 | 0.942 |
| fibcall/r1 | 0.31 | SAME(9 files+stdout) | 97.1 | 92.0 | 0.947 |
| fibcall/r1 | 0.20 | SAME(9 files+stdout) | 90.0 | 84.3 | 0.937 |
| fibcall/r3 | 0.31 | SAME(9 files+stdout) | 80.0 | 75.1 | 0.939 |
| fibcall/r3 | 0.20 | SAME(9 files+stdout) | 78.0 | 74.3 | 0.953 |
| horner/r4 | 0.31 | SAME(9 files+stdout) | 438.4 | 404.4 | 0.922 |
| horner/r4 | 0.20 | SAME(9 files+stdout) | 447.1 | 404.7 | 0.905 |
| horner/r5 | 0.31 | SAME(9 files+stdout) | 439.7 | 393.6 | 0.895 |
| horner/r5 | 0.20 | SAME(9 files+stdout) | 443.7 | 448.5 | 1.011 |
| horner/r1 | 0.31 | SAME(9 files+stdout) | 735.1 | 682.6 | 0.929 |
| horner/r1 | 0.20 | SAME(9 files+stdout) | 607.9 | 569.3 | 0.937 |
| horner/r2 | 0.31 | SAME(9 files+stdout) | 472.1 | 434.9 | 0.921 |
| horner/r2 | 0.20 | SAME(9 files+stdout) | 501.6 | 429.9 | 0.857 |
| horner/r3 | 0.31 | SAME(9 files+stdout) | 451.3 | 423.4 | 0.938 |
| horner/r3 | 0.20 | SAME(9 files+stdout) | 439.4 | 408.4 | 0.929 |

| kernel | pairs | OLD CPU s (sum) | NEW CPU s (sum) | ratio of sums | ratio min - max | mean of ratios |
|---|---|---|---|---|---|---|
| usqrt | 8 | 251.2 | 242.9 | 0.967 | 0.927 - 1.037 | 0.970 |
| fibcall | 4 | 345.1 | 325.6 | 0.944 | 0.937 - 0.953 | 0.944 |
| horner | 10 | 4976.2 | 4599.8 | 0.924 | 0.857 - 1.011 | 0.924 |
| all | 22 | 5572.5 | 5168.4 | 0.927 | 0.857 - 1.037 | 0.944 |

| round | knife-edge rule, OLD vs NEW | OLD CPU s | NEW CPU s | ke_rule's last line (NEW) |
|---|---|---|---|---|
| usqrt/r1 | SAME(10 files+stdout) | 60.1 | 63.1 | ke_rule: 3 short row(s); 22 line(s) moved |
| usqrt/r2 | SAME(10 files+stdout) | 69.5 | 68.7 | ke_rule: 0 short row(s); 8 line(s) moved |
| usqrt/r3 | SAME(10 files+stdout) | 82.6 | 82.2 | ke_rule: 0 short row(s); 7 line(s) moved |
| usqrt/r4 | SAME(10 files+stdout) | 83.6 | 81.2 | ke_rule: 0 short row(s); 7 line(s) moved |
| fibcall/r1 | SAME(10 files+stdout) | 168.0 | 160.8 | ke_rule: 7 short row(s); 68 line(s) moved |
| fibcall/r3 | SAME(10 files+stdout) | 162.7 | 156.2 | ke_rule: 0 short row(s); 11 line(s) moved |
| horner/r5 | SAME(10 files+stdout) | 1334.6 | 1333.1 | ke_rule: 0 short row(s); 21 line(s) moved |
| horner/r4 | SAME(10 files+stdout) | 1333.1 | 1301.2 | ke_rule: 0 short row(s); 21 line(s) moved |
