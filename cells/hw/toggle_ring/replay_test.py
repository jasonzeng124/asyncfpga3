#!/usr/bin/env python3
"""replay_test.py ITEM36_RAW_DIR PREDICTED.tsv OUTDIR X YR YF SIGMA [SEED] -- toggle_measure.py end to end, offline.

Takes board item 36's own raw group logs (claude/board results/2026-11-29-item36-carry/s1/raw/gNN.log: the same
instrument, so its constants, group echo, liveness samples, poison reads and windows are what this design returns too)
and replaces every COUNT with the count a toggle_ro_top ring of PREDICTED.tsv would give at the band (X, YR, YF), with
SIGMA relative ring scatter (seeded).  Writes OUTDIR/raw/gNN.log; then run
    RO_OFFLINE=1 python3 hw/toggle_ring/toggle_measure.py BIT PREDICTED.tsv OUTDIR
which must PASS and print the planted band back.  Checked 2026-11-29 on research/board/toggle/s1: planted x 0.23,
RAM 0.35, FF 0.40 at 0.5 % scatter -> fit x 0.229, RAM 0.35, FF 0.41, PASS, exit 0."""
import csv
import os
import random
import sys


def main():
    raw, predp, out = sys.argv[1], sys.argv[2], sys.argv[3]
    x, yr, yf, sig = (float(v) for v in sys.argv[4:8])
    rnd = random.Random(int(sys.argv[8]) if len(sys.argv) > 8 else 7)
    pred = {(int(r["g"]), int(r["b"])): r for r in csv.DictReader(open(predp), delimiter="\t")}
    P = {k: (float(t["lo_ps"]) + x * float(t["R_ps"]) + yr * float(t["C_ps"]) + yf * float(t["F_ps"]))
         * (1 + rnd.gauss(0, sig)) for k, t in sorted(pred.items())}
    os.makedirs(os.path.join(out, "raw"), exist_ok=True)
    for g in range(8):
        win, lines = {}, []
        for l in open(os.path.join(raw, "g%02d.log" % g)):
            w = l.split()
            if w and w[0] == "WINDOW":
                win[int(w[2])] = int(w[3])
            if w and w[0] == "COUNT":
                rep, slot = int(w[2]), int(w[3])
                word = int.from_bytes(bytes.fromhex(w[4]), "little")       # ro_many_measure.decode
                c = int(round(win[rep] * 1e6 / P[(g, slot)]))             # its period = window_us * 1e6 / count
                w[4] = ((word & ~0xFFFFFFFF) | (c & 0xFFFFFFFF)).to_bytes(len(w[4]) // 2, "little").hex()
                l = " ".join(w) + "\n"
            lines.append(l)
        open(os.path.join(out, "raw", "g%02d.log" % g), "w").writelines(lines)
    print("replay_test: %d groups written to %s/raw (x %.3f, RAM %.3f, FF %.3f, scatter %.2f %%)"
          % (8, out, x, yr, yf, 100 * sig))


if __name__ == "__main__":
    sys.exit(main())
