#!/usr/bin/env python3
"""collect.py [RUNS] -- the ladder table: per seed, per rung that has a GLS verdict (RUNS/sS/RUNG/gls/verdict.txt, default
RUNS /tmp/bot/runs/ouredge): elements removed against the shipped trims, the measured-band GLS verdict, the summed
cycles (bench_gate.sh: 17 batches x 2 runs, host cycles of 12 ns), per-call time against ship (cycles ratio), ns per
iteration (vec_slope.py on the run.log: least-squares slope of latmin on the step count, 16 calls) and its ratio to
ship, the trimmed fasm md5; then the rung's other GLS runs: col18 at META seeds 1 / 2 (gls_m1, gls_m2) and col_wide.hex
at META 0 / 1 / 2 (gls_wide, gls_wide_m1, gls_wide_m2): PASS, FAIL k/n, or '.' (not run). Writes RUNS/ladder.tsv and
prints markdown."""
import os, re, sys

O = sys.argv[1] if len(sys.argv) > 1 else "/tmp/bot/runs/ouredge"
R = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", ".."))
order = ["ship", "ke", "ke1", "ke2"] + ["d%d" % i for i in range(1, 20)] + ["all1"]

def rd_vh(p):
    return {m.group(1): int(m.group(2)) for m in (re.match(r"`define\s+(\S+)\s+(\d+)", l) for l in open(p)) if m}

def vv(s, r, sub):
    """short verdict of one GLS run (sS/RUNG/SUB/verdict.txt): PASS / FAIL k/n / '.' (not run)"""
    vf = os.path.join(O, "s%s/%s/%s/verdict.txt" % (s, r, sub))
    v = open(vf).read().split() if os.path.exists(vf) else []
    return "." if len(v) < 2 else "PASS" if v[0] == "PASS" else "%s %s" % (v[0], v[1])

def more(s, r):
    return (" / ".join(vv(s, r, g) for g in ("gls_m1", "gls_m2")),
            " / ".join(vv(s, r, g) for g in ("gls_wide", "gls_wide_m1", "gls_wide_m2")))

def rd_tr(p):
    return {k: int(v) for k, v in (t.split("=") for t in open(p).read().split())}

rows = []
for s in "1234":
    sz = rd_vh(os.path.join(R, "research/data/suite/board/v16/collatz_s%s_sizes.vh" % s))
    ship = {k: rd_tr(os.path.join(O, "s%s/rungs/ship.txt" % s)).get(k, v) for k, v in sz.items()}
    base = None
    for r in order:
        vf = os.path.join(O, "s%s/%s/gls/verdict.txt" % (s, r))
        if not os.path.exists(vf) or not open(vf).read().strip():
            continue
        v = open(vf).read().strip()
        tr = {k: rd_tr(os.path.join(O, "s%s/rungs/%s.txt" % (s, r))).get(k, v0) for k, v0 in sz.items()}
        rem = sum(ship[k] - tr[k] for k in sz)
        m = re.match(r"(PASS|FAIL) (\d+)/(\d+) cycles (\d+)", v)
        verdict, cyc = ("%s %s/%s" % m.group(1, 2, 3), int(m.group(4))) if m else (v[:40], None)
        sl = open(os.path.join(O, "s%s/%s/gls/slope.txt" % (s, r))).read() if os.path.exists(os.path.join(O, "s%s/%s/gls/slope.txt" % (s, r))) else ""
        ms = re.search(r"([\d.]+) ns per iteration \(\+- ([\d.]+).*?([-\d.]+) ns fixed", sl)
        slope, err, fixed = (float(ms.group(1)), float(ms.group(2)), float(ms.group(3))) if ms else (None, None, None)
        md = open(os.path.join(O, "s%s/%s/hw/md5.txt" % (s, r))).read().split()
        fasm = md[md.index("fasm") + 1]
        hang = "?"
        rl = os.path.join(O, "s%s/%s/gls/meas/env/run.log" % (s, r))
        if os.path.exists(rl):
            hang = sum(1 for l in open(rl) if l.startswith("BENCHRES") and l.rstrip().endswith("HANG"))
        if r == "ship":
            base = (cyc, slope)
        rows.append((s, r, rem, verdict, hang, cyc, slope, err, fixed, fasm, base))
with open(os.path.join(O, "ladder.tsv"), "w") as f:
    f.write("seed\trung\telements_removed_vs_ship\tgls_meas\thung_batches\tcycles\tcall_vs_ship\tns_per_iter\tslope_err\tfixed_ns\titer_vs_ship\tfasm\tcol18_meta1_2\tcol_wide_meta0_1_2\n")
    for s, r, rem, verdict, hang, cyc, slope, err, fixed, fasm, base in rows:
        cr = "%.4f" % (cyc / base[0]) if cyc and base and base[0] and verdict.startswith("PASS") else "-"
        ir = "%.4f" % (slope / base[1]) if slope and base and base[1] and verdict.startswith("PASS") else "-"
        f.write("%s\t%s\t%d\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n" % ((s, r, rem, verdict, hang, cyc, cr, slope, err, fixed, ir, fasm) + more(s, r)))
print("| seed | rung | elements removed vs ship | GLS (meas) | hung batches | cycles | per call / ship | ns per iteration | per iteration / ship | trimmed fasm | col18 META 1 / 2 | col_wide META 0 / 1 / 2 |")
print("|---|---|---|---|---|---|---|---|---|---|---|---|")
for s, r, rem, verdict, hang, cyc, slope, err, fixed, fasm, base in rows:
    ok = verdict.startswith("PASS")
    print("| %s | %s | %d | %s | %s | %s | %s | %s | %s | %s | %s | %s |" % ((
        s, r, rem, verdict, hang, cyc, "%.3f" % (cyc / base[0]) if ok and base and base[0] else "-",
        "%.3f" % slope if ok and slope else "-",
        "%.3f" % (slope / base[1]) if ok and slope and base and base[1] else "-", fasm) + more(s, r)))
