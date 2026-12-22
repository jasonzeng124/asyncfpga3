#!/usr/bin/env python3
"""draws_miss.py -- the chance that K independent draws all miss a failure whose region has probability p under the
draw model: (1 - p)^K; and the K needed to see it with 95 % probability. suite_one.sh ships on K = 4 (vbuild.sh /
u8_v30.sh: suite_one.sh K S 4 4)."""
import math
ps = [0.001, 0.01, 0.05, 0.1, 0.25, 0.5]
print("p       " + "  ".join("K=%-5d" % k for k in (1, 4, 8, 16, 64)) + "  K for 95% detection")
for p in ps:
    print("%-7g " % p + "  ".join("%.3f  " % ((1 - p) ** k) for k in (1, 4, 8, 16, 64))
          + "  %d" % math.ceil(math.log(0.05) / math.log(1 - p)))
# m50 stratifies the die band XR into 4 quarters (one draw each): a failure confined to XR < x0 of width w (fraction
# of [0.20, 0.31]) is hit with probability min(1, 4w) by stratification vs 1-(1-w)^4 by plain sampling
print("\nfailure region = the lowest w of the XR band (die speed), no within-die effect:")
for w in (0.02, 0.05, 0.1, 0.25):
    print("  w=%.2f  stratified hit %.3f   plain %.3f" % (w, min(1, 4 * w), 1 - (1 - w) ** 4))
