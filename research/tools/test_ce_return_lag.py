#!/usr/bin/env python3
"""test_ce_return_lag.py -- ce_return.analyse() times a bd_c2n_split pair from its q (O6 twin) switch.

A synthetic pair: hold half X$LUT5 (O5 = h, feedback pin A3) and its twin X$LUT6 (O6 = q), data pins A1 / A2.  O5's
IOPATHs are 5 / 3 ps slower than O6's (LAG = 5).  One return path q -> Y -> X$LUT5/A1.
  loop   = IOPATH(A3 -> O5) 45 + h net 200 + LAG 5 = 250          (before the fix: 245)
  return = q 0 + 100 + IOPATH Y 50 + 60 + IOPATH(A1 -> O5) 50 = 260
  margin = 10                                                       (before: 15, optimistic by LAG)
Without a twin (a plain bd_c2n) nothing changes: loop 245, and the return search starts at O5 only.
Negative control: the same pair with O5 no slower than O6 (A1 45, A2 43 ps) gives LAG 0: loop 245, return 255, margin 10.

    python3 research/tools/test_ce_return_lag.py
"""
import os, sys, unittest

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import ce_return  # noqa: E402

X, TW, Y = "k.ulink_a.ctl.u.u$LUT5", "k.ulink_a.ctl.u.u$LUT6", "k.uop.u"


def graph(o5_slow=(5, 3)):
    io = {X: {("A1", "O5"): (45 + o5_slow[0], 150), ("A2", "O5"): (45 + o5_slow[1], 150), ("A3", "O5"): (45, 150)},
          TW: {("A1", "O6"): (45, 120), ("A2", "O6"): (45, 120), ("A3", "O6"): (45, 120)},
          Y: {("A1", "O6"): (50, 90)}}
    ic = {X + "/A3": (X + "/O5", (200, 300))}
    adj = {TW + "/O6": [(Y + "/A1", 100, None)], Y + "/A1": [(Y + "/O6", 50, None)], Y + "/O6": [(X + "/A1", 60, None)]}
    return adj, io, ic


def run(twin, o5_slow=(5, 3)):
    adj, io, ic = graph(o5_slow)
    r = dict(name=X, out="O5", fb="A3", data=["A1", "A2"], twin=TW if twin else None)
    loop, rows = ce_return.analyse(adj, io, ic, 0, r, "k.", 5000)
    a1 = [x for x in rows if x["pin"] == "A1"][0]
    return loop, a1


class Lag(unittest.TestCase):
    def test_split_pair(self):
        loop, a1 = run(True)
        self.assertEqual(loop, 250)
        self.assertEqual(a1["ret"], 260)
        self.assertEqual(a1["margin"], 10)

    def test_plain_c2n_unchanged(self):
        loop, a1 = run(False)
        self.assertEqual(loop, 245)
        self.assertIsNone(a1["ret"])          # no path from O5 itself: the return only leaves through the twin

    def test_negative_control_no_lag(self):
        loop, a1 = run(True, (0, -2))
        self.assertEqual(loop, 245)
        self.assertEqual(a1["ret"], 255)
        self.assertEqual(a1["margin"], 10)


if __name__ == "__main__":
    unittest.main()
