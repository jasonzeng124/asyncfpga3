#!/usr/bin/env python3
"""Offline test of pulse_measure.py's parser, checks and verdict: write the raw xsdb logs a board WOULD print if it
behaved like one GLS model, then run pulse_measure.py on them with RO_OFFLINE=1.

    python3 cells/hw/pulse_width/pulse_fakeboard.py GLSDIR MODEL OUTDIR [DEFECT]

MODEL: transp | inertl (which GLS table plays the board).  DEFECT (each must make pulse_measure.py exit 2, RIG FAIL):
  neg      one NEG count of 3 (a pulse counted with the generator off)
  echo     a wrong group echo
  slow     slot 5 of group 3 counts 40 % fewer ring cycles (a counter dropping counts)
  long     the LONG kind-W cell counts 0.9 of its pulses
Without DEFECT the run must reach the verdict (exit 0).  The launch ring is taken as 14.0 ns, windows 1 s.
"""
import csv
import pathlib
import subprocess
import sys

HERE = pathlib.Path(__file__).resolve().parent
B, G, DIVB = 8, 16, 6
MODES = {"RA": 0, "RB": 1, "PULSE": 2, "NEG": 3}
SEQ = ["RA", "RB", "PULSE", "NEG", "RA", "RB", "PULSE", "NEG"]
CONSTS = {8: 0xDEADBEEF, 9: 0x5A5A1234, 10: 0x00000000}


def word(data, addr=0, run=0, ovf=0):
    w = (0xA5 << 40) | (ovf << 37) | (run << 36) | ((addr & 0xF) << 32) | (data & 0xFFFFFFFF)
    return w.to_bytes(6, "little").hex()


def main():
    gd, model, out = pathlib.Path(sys.argv[1]), sys.argv[2], pathlib.Path(sys.argv[3])
    defect = sys.argv[4] if len(sys.argv) > 4 else ""
    rows = {}
    for r in csv.DictReader(open(gd / ("gls_%s.tsv" % model)), delimiter="\t"):
        rows[(int(r["g"]), int(r["b"]), r["phase"])] = r
    raw = out / "raw"
    raw.mkdir(parents=True, exist_ok=True)
    plck, us = 14000.0, 1000000
    ldiv = int(us * 1e6 / plck)
    for g in range(G):
        L = []
        for a in (8, 9, 10):
            L.append("CONST %d %d %s" % (g, a, word(CONSTS[a], a)))
        rep = 0
        for name in SEQ:
            base = (1 << 12) | (MODES[name] << 10) | (g << 6)
            echo = (base >> 6) & 0x7F
            if defect == "echo" and g == 7 and name == "RB":
                echo ^= 0x01
            L.append("ECHO %d %s %d %s" % (g, name, rep, word(echo, 13)))
            L.append("POISON %d %s %d %s" % (g, name, rep, word(0xFFFFFFFF, 0, 1)))
            L.append("WINDOW %d %s %d %d" % (g, name, rep, us))
            for b in range(B):
                r = rows[(g, b, name if name in ("RA", "RB") else name)]
                if name in ("RA", "RB"):
                    c = int(round(ldiv * plck / int(r["ring_ps"])))
                    if defect == "slow" and g == 3 and b == 5:
                        c = int(c * 0.6)
                elif name == "PULSE":
                    f = int(r["tq_toggles"]) / int(r["nl"])
                    if defect == "long" and g == 15 and (g + b) % 8 == 0:
                        f = 0.9
                    c = int(round(f * (ldiv >> DIVB)))
                else:
                    c = 3 if (defect == "neg" and g == 9 and b == 2) else 0
                L.append("COUNT %d %s %d %d %s" % (g, name, rep, b, word(c, b)))
            L.append("LDIV %d %s %d %s" % (g, name, rep, word(ldiv, 11)))
            if name == "NEG":
                rep += 1
        L.append("PARKED %d %s" % (g, word(0, 13)))
        L.append("GROUPDONE %d" % g)
        (raw / ("g%02d.log" % g)).write_text("\n".join(L) + "\n")
    bit = out / "fake.bit"
    bit.write_bytes(b"not a bitstream")
    pred = out / "predicted.tsv"
    if not pred.exists():
        sys.exit("pulse_fakeboard: put pulse_predict.py's table at %s" % pred)
    env = dict(__import__("os").environ, RO_OFFLINE="1")
    r = subprocess.run([sys.executable, str(HERE / "pulse_measure.py"), str(bit), str(pred), str(out)],
                       env=env, capture_output=True, text=True)
    print(r.stdout[-2500:] + r.stderr[-1500:])
    print("pulse_measure.py exit %d" % r.returncode)
    want = 2 if defect else 0
    print("FAKEBOARD %s %s: %s" % (model, defect or "clean", "PASS" if r.returncode == want else "FAIL"))
    return 0 if r.returncode == want else 1


if __name__ == "__main__":
    sys.exit(main())
