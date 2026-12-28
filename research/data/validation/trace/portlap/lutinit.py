#!/usr/bin/env python3
"""lutinit.py -- LUT6_2 INITs for helpers/portlap's PORT DONE (C2), derived from the Boolean functions, and the same
method checked against bdc/mem.py's udone (64'h00C8_00C8_0C0C_0C0C). I5 = 1: O6 = INIT[63:32], O5 = INIT[31:0],
indexed by {I4..I0}."""
def init(f6, f5):
    o6 = o5 = 0
    for i in range(32):
        b = [(i >> k) & 1 for k in range(5)]
        o6 |= int(bool(f6(*b))) << i; o5 |= int(bool(f5(*b))) << i
    return "64'h%04X_%04X_%04X_%04X" % (o6 >> 16, o6 & 0xFFFF, o5 >> 16, o5 & 0xFFFF)
# uportdone: I0 R (root R0), I1 M (m_ack), I2 K (k_ack fb), I3 rst, I4 Hr (host request)
print("uportdone", init(lambda R, M, K, rst, Hr: (not rst) and ((R and M) or (K and (R or M))),
                        lambda R, M, K, rst, Hr: Hr or (R and not K)))
print("uportdone neg", init(lambda R, M, K, rst, Hr: (not rst) and R and (M or K),
                            lambda R, M, K, rst, Hr: Hr or (R and not K)))
# uhphase under PORTDONE: I0 Hr, I1 M, I2 hphase, I3 rst: O6 hphase = ~rst & (Hr | hphase & M), O5 h_ack = M & hphase
print("uhphase", init(lambda Hr, M, H, rst, _: (not rst) and (Hr or (H and M)), lambda Hr, M, H, rst, _: M and H))
# check: the station's udone, I0 p_ack I1 joined I2 done I3 rst
print("udone (mem.py 64'h00C8_00C8_0C0C_0C0C)", init(lambda P, J, D, rst, _: (not rst) and J and (P or D),
                                                     lambda P, J, D, rst, _: J and not D))
