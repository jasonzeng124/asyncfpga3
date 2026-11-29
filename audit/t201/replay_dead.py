#!/usr/bin/env python3
"""replay_dead.py (audit T201): item 36's raw board logs with every COUNT replaced by what a toggle_ro_top ring of
PREDICTED would count at (X, YR, YF) with SIGMA scatter (as research's replay_test.py does), EXCEPT the dead rings given:
their counts are 0 and their slot bit in every liveness SAMPLE is held at 1 (a stopped ring). Own script.
    replay_dead.py RAW36_DIR PREDICTED.tsv OUTDIR X YR YF SIGMA g5.b5[,g1.b1...]"""
import csv, os, random, sys
raw, predp, out = sys.argv[1:4]
x, yr, yf, sig = (float(v) for v in sys.argv[4:8])
dead = {tuple(int(t[1:]) for t in r.split(".")) for r in sys.argv[8].split(",")} if len(sys.argv) > 8 else set()
rnd = random.Random(11)
pred = {(int(r["g"]), int(r["b"])): r for r in csv.DictReader(open(predp), delimiter="\t")}
P = {k: (float(t["lo_ps"]) + x * float(t["R_ps"]) + yr * float(t["C_ps"]) + yf * float(t["F_ps"])) * (1 + rnd.gauss(0, sig))
     for k, t in sorted(pred.items())}
os.makedirs(os.path.join(out, "raw"), exist_ok=True)
for g in range(8):
    win, lines = {}, []
    for l in open(os.path.join(raw, "g%02d.log" % g)):
        w = l.split()
        if w and w[0] == "WINDOW":
            win[int(w[2])] = int(w[3])
        if w and w[0] in ("COUNT", "SAMPLE"):
            word = int.from_bytes(bytes.fromhex(w[-1]), "little")
            if w[0] == "COUNT":
                rep, slot = int(w[2]), int(w[3])
                c = 0 if (g, slot) in dead else int(round(win[rep] * 1e6 / P[(g, slot)]))
                word = (word & ~0xFFFFFFFF) | (c & 0xFFFFFFFF)
            else:
                for (dg, db) in dead:
                    if dg == g:
                        word |= (1 << db)
            w[-1] = word.to_bytes(len(w[-1]) // 2, "little").hex()
            l = " ".join(w) + "\n"
        lines.append(l)
    open(os.path.join(out, "raw", "g%02d.log" % g), "w").writelines(lines)
print("replay_dead: dead %s" % sorted(dead))
