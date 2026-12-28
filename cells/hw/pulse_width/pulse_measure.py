#!/usr/bin/env python3
"""Board run of pulse_top: which pulse widths reach a flop through a wire, a LUT chain and a CARRY4 chain.

    cd cells
    hw/board.sh python3 hw/pulse_width/pulse_measure.py BIT PREDICTED.tsv [OUTDIR]

BIT: the committed bitstream; PREDICTED.tsv: pulse_predict.py's per-cell table of THAT route (both committed before
any run).  OUTDIR defaults to build/hw/pulse_top; raw per-group xsdb logs go to OUTDIR/raw/gNN.log, the per-cell table
to OUTDIR/measured.tsv.

THE HARNESS IS hw/ro_many_measure.py's (imported: xsdb / hw_server bring-up, the 48-bit DR decode, the per-group jtag
lock; carry_measure.py and toggle_measure.py do the same).  pulse_top keeps ro_many_top's register map (TAG 0xA5,
constants 8/9/10, sampler 12, echo 13, control [3:0] addr [4] run [5] clear [9:6] group) and adds [11:10] mode and
[12] enable; the TCL here is ro_many's with the mode loop added.  Per group, two rounds of:
    RA  (ring through arm A: 8 slot counts)       RB (ring through arm B)
    PULSE (launch on: 8 pulse counts)             NEG (launch on, generator off: 8 pulse counts, must be 0)
each a RO_WINDOW_MS window (default 1000) with the launch divider ldiv (addr 11) counted in the same window: it is
the timebase.  Environment as ro_many_measure.py: RO_WINDOW_MS, RO_FORCE=1 (re-measure groups on disk), RO_OFFLINE=1
(judge logs already on disk), RO_GROUPS, VIVADO_LAB.

PER CELL:
    P_lro            = median over all windows of window_us * 1e6 / ldiv * 2^0     (launch ring: one ldiv per period)
    P_RA, P_RB       = P_lro * ldiv / count       (same window; mean of the two rounds)
    w                = (P_RB - P_RA) / 2           the pulse width the generator makes, measured here
    sigma_w          = half the round-to-round spread of (P_RB - P_RA) / 2, floor 1 ps
    f                = pcnt / (ldiv >> 6)          pulses that toggled the flop per pulse launched (XOR: one pulse per
                                                   launch edge, ldiv >> 6 launch edges)
EXIT STATUS: 2 = RIG FAIL (constants, echo, poison, a zero or overflowed ring count, a dead launch ring, ANY count in
NEG, a LONG cell of kind W below f = 0.99, or a ring period more than 30 % off the median board / GLS ratio):
nothing here is a measurement.  Otherwise 0, after the verdict lines
(pulse_judge.py): per kind the measured threshold, and which wire model's per-cell predictions the board matches.
"""
import csv
import os
import pathlib
import statistics
import subprocess
import sys

HERE = pathlib.Path(__file__).resolve().parent
CELLS = HERE.parent.parent
sys.path.insert(0, str(CELLS / "hw"))
sys.path.insert(0, str(HERE))
import ro_many_measure as rm                               # noqa: E402
import pulse_judge                                         # noqa: E402

B, G = 8, 16
DIVB = 6
KINDS = ["W", "L1", "L2", "L8", "C4", "C16", "RM", "RF"]
MODES = {"RA": 0, "RB": 1, "PULSE": 2, "NEG": 3}
SEQ = ["RA", "RB", "PULSE", "NEG", "RA", "RB", "PULSE", "NEG"]
WINDOW_MS = int(os.environ.get("RO_WINDOW_MS", "1000"))

TCL = r"""
connect -url tcp:localhost:3121
targets -set -filter {{name =~ "xc7z010*"}}
{prog}
jtag targets -set -filter {{name =~ "xc7z010*"}}
jtag lock 600000
set seq [jtag sequence]
set ctrl 0
proc u1 {{addr}} {{
    global seq ctrl
    $seq clear
    $seq irshift -state IDLE -integer 6 0x02
    $seq drshift -capture -state IDLE -integer 48 [expr {{$addr | $ctrl}}]
    return [$seq run -hex]
}}
proc rd {{addr}} {{
    u1 $addr
    return [u1 $addr]
}}
foreach a {{8 9 10}} {{
    puts "CONST {g} $a [rd $a]"
}}
set rep 0
foreach {{name base}} {{{seq}}} {{
    # PARK FIRST: enable off with the new mode (M = 0, both arms 0, the generator's output and the return chain
    # settle to one defined value, the launch ring stops), then enable on.  Switching the mode of a running ring
    # (RA -> RB) could inject extra edges and leave it in a multi-edge mode (carry_ring's F-ring lesson).
    set ctrl [expr {{$base & ~0x1000}}]
    u1 0
    after 5
    set ctrl $base
    u1 0                                    ;# mode, group, enable committed; run = 0
    after 50
    puts "ECHO {g} $name $rep [rd 13]"
    for {{set k 0}} {{$k < 6}} {{incr k}} {{
        puts "SAMPLE {g} $name $rep [rd 12] [rd 14]"
    }}
    set ctrl [expr {{$base | 0x20}}]
    u1 0                                    ;# clear = 1
    after 5
    set ctrl $base
    u1 0                                    ;# clear = 0
    set ctrl [expr {{$base | 0x10}}]
    u1 0                                    ;# run = 1
    set t0 [clock microseconds]
    puts "POISON {g} $name $rep [rd 0]"
    after {window_ms}
    set ctrl $base
    u1 0                                    ;# run = 0
    set t1 [clock microseconds]
    after 5
    puts "WINDOW {g} $name $rep [expr {{$t1 - $t0}}]"
    for {{set a 0}} {{$a < 8}} {{incr a}} {{
        puts "COUNT {g} $name $rep $a [rd $a]"
    }}
    puts "LDIV {g} $name $rep [rd 11]"
    if {{$name eq "NEG"}} {{ incr rep }}
}}
set ctrl 0
u1 0                                        ;# park: enable off, every ring stopped
puts "PARKED {g} [rd 13]"
jtag unlock
puts "GROUPDONE {g}"
exit
"""


def base_word(g, mode):
    return (1 << 12) | (MODES[mode] << 10) | (g << 6)


def run_group(g, program):
    rm.RAW.mkdir(parents=True, exist_ok=True)
    script = rm.OUT / ("measure_g%02d.tcl" % g)
    seq = " ".join("%s %d" % (m, base_word(g, m)) for m in SEQ)
    script.write_text(TCL.format(prog=("fpga -f %s" % rm.BIT) if program else "# already configured",
                                 g=g, seq=seq, window_ms=WINDOW_MS))
    try:
        r = subprocess.run([str(rm.XSDB), str(script)], capture_output=True, text=True,
                           timeout=180 + len(SEQ) * (WINDOW_MS / 1000 + 20))
        log = r.stdout + r.stderr
    except subprocess.TimeoutExpired as e:
        log = ((e.stdout or b"").decode(errors="replace") + (e.stderr or b"").decode(errors="replace") + "\nTIMEOUT\n")
    (rm.RAW / ("g%02d.log" % g)).write_text(log)
    return log


def parse(g, log):
    """-> (problems, windows): windows[(mode, rep)] = dict(us, ldiv, counts[8], ovf[8], echo, poison)."""
    bad, win = [], {}
    for ln in log.splitlines():
        p = ln.split()
        if not p or len(p) < 3:
            continue
        try:
            if p[0] == "CONST":
                a, w = int(p[2]), rm.field(rm.decode(p[3]))
                if w["tag"] != rm.TAG or w["data"] != rm.CONSTS[a]:
                    bad.append("group %d const %d reads %08x" % (g, a, w["data"]))
            elif p[0] in ("ECHO", "POISON", "WINDOW", "COUNT", "LDIV"):
                key = (p[2], int(p[3]))
                d = win.setdefault(key, dict(counts=[None] * B, ovf=[0] * B))
                if p[0] == "ECHO":
                    d["echo"] = rm.field(rm.decode(p[4]))["data"]
                elif p[0] == "POISON":
                    d["poison"] = rm.field(rm.decode(p[4]))["data"]
                elif p[0] == "WINDOW":
                    d["us"] = int(p[4])
                elif p[0] == "COUNT":
                    w = rm.field(rm.decode(p[5]))
                    d["counts"][int(p[4])] = w["data"]
                    d["ovf"][int(p[4])] = w["ovf"]
                elif p[0] == "LDIV":
                    d["ldiv"] = rm.field(rm.decode(p[4]))["data"]
        except (ValueError, IndexError, KeyError) as e:
            bad.append("group %d unparsable line %r (%s)" % (g, ln[:80], e))
    if "GROUPDONE %d" % g not in log:
        bad.append("group %d: no GROUPDONE (xsdb failed or timed out)" % g)
    for (mode, rep), d in win.items():
        want = (base_word(g, mode) >> 6) & 0x7F
        if d.get("echo") != want:
            bad.append("group %d %s rep %d: echo %s, want 0x%02x" % (g, mode, rep, "0x%02x" % d["echo"] if d.get("echo") is not None else None, want))
        if d.get("poison") != 0xFFFFFFFF:
            bad.append("group %d %s rep %d: poison read %s (a counter was readable while running)"
                       % (g, mode, rep, d.get("poison")))
        if not d.get("ldiv"):
            bad.append("group %d %s rep %d: ldiv 0 -- the launch ring did not run" % (g, mode, rep))
        if any(c is None for c in d["counts"]):
            bad.append("group %d %s rep %d: missing counts" % (g, mode, rep))
            continue
        if mode in ("RA", "RB"):
            for b in range(B):
                if d["counts"][b] == 0 or d["ovf"][b]:
                    bad.append("group %d %s rep %d slot %d: ring count %d ovf %d" % (g, mode, rep, b, d["counts"][b],
                                                                                      d["ovf"][b]))
        if mode == "NEG":
            for b in range(B):
                if d["counts"][b] != 0:
                    bad.append("group %d NEG rep %d slot %d: %d pulses counted with the generator OFF"
                               % (g, rep, b, d["counts"][b]))
    return bad, win


def main():
    if len(sys.argv) < 3:
        print(__doc__)
        return 2
    bit = pathlib.Path(sys.argv[1]).resolve()
    predp = pathlib.Path(sys.argv[2]).resolve()
    out = pathlib.Path(sys.argv[3] if len(sys.argv) > 3 else CELLS / "build/hw/pulse_top").resolve()
    out.mkdir(parents=True, exist_ok=True)
    rm.OUT, rm.BIT, rm.RAW = out, bit, out / "raw"
    groups = [g for g in rm.parse_groups(os.environ.get("RO_GROUPS", "0-%d" % (G - 1))) if g < G]
    print("bitstream    %s  md5 %s" % (bit, subprocess.run(["md5sum", str(bit)], capture_output=True,
                                                          text=True).stdout.split()[0]))
    if not rm.OFFLINE:
        if not rm.XSDB.exists():
            print("xsdb not found at %s (set VIVADO_LAB)" % rm.XSDB)
            return 2
        if not rm.ensure_hw_server():
            print("hw_server did not come up on tcp:3121")
            return 2
    rm.RAW.mkdir(parents=True, exist_ok=True)
    logs, programmed = {}, False
    for g in groups:
        cached = rm.RAW / ("g%02d.log" % g)
        if cached.exists() and not rm.FORCE and ("GROUPDONE %d" % g) in cached.read_text():
            logs[g] = cached.read_text()
            print("group %2d   cached" % g)
            continue
        if rm.OFFLINE:
            print("group %2d   no log on disk (RO_OFFLINE=1)" % g)
            return 2
        logs[g] = run_group(g, program=not programmed)
        programmed = True
        print("group %2d   measured" % g)
    bad, wins = [], {}
    for g in groups:
        b_, w_ = parse(g, logs[g])
        bad += b_
        wins[g] = w_
    if bad:
        for m in bad[:40]:
            print("RIG: " + m)
        print("=== RIG FAIL (%d problems) ===" % len(bad))
        return 2
    # the timebase: the launch ring's period from the wall clock, over every window
    plro = statistics.median(d["us"] * 1e6 / d["ldiv"] for w_ in wins.values() for d in w_.values())
    print("launch ring  %.1f ps per lck cycle (median over %d windows); launch edges every %.1f ns"
          % (plro, sum(len(w_) for w_ in wins.values()), plro * (1 << DIVB) / 1000))
    rows = []
    for g in groups:
        for b in range(B):
            per = {}
            for mode in ("RA", "RB"):
                per[mode] = [plro * d["ldiv"] / d["counts"][b] for (m, rep), d in sorted(wins[g].items()) if m == mode]
            ws = [(rb - ra) / 2 for ra, rb in zip(per["RA"], per["RB"])]
            fr = [d["counts"][b] / (d["ldiv"] >> DIVB) for (m, rep), d in sorted(wins[g].items()) if m == "PULSE"]
            rows.append(dict(g=g, b=b, kind=KINDS[(g + b) % 8], p_ra=statistics.mean(per["RA"]),
                             p_rb=statistics.mean(per["RB"]), w=statistics.mean(ws),
                             sigma_w=max(1.0, (max(ws) - min(ws)) / 2), f=statistics.mean(fr),
                             f_spread=max(fr) - min(fr)))
    with open(out / "measured.tsv", "w") as f:
        cols = ["g", "b", "kind", "p_ra", "p_rb", "w", "sigma_w", "f", "f_spread"]
        f.write("\t".join(cols) + "\n")
        for r in rows:
            f.write("\t".join(("%.2f" % r[c]) if isinstance(r[c], float) else str(r[c]) for c in cols) + "\n")
    long_w = [r for r in rows if r["g"] == 15 and r["kind"] == "W"]
    if any(r["f"] < 0.99 for r in long_w):
        print("RIG: the LONG cell of kind W (w ~ 3 ns, one wire into the flop) does not count every pulse: %s"
              % ["%.3f" % r["f"] for r in long_w])
        print("=== RIG FAIL (LONG control) ===")
        return 2
    # every ring against its GLS period: a slot counter that cannot follow its ring (the fastest rings, ~5.2 ns in
    # the GLS at x 0.23, are near the slot counters' nextpnr Fmax of ~5.7 ns at its slow numbers) drops counts and
    # reads a period far from the rest; 30 % is > 3x the median ring scatter against the model (8.5 %)
    pred = {(int(r["g"]), int(r["b"])): r for r in csv.DictReader(open(predp), delimiter="\t")}
    ratios = {(r["g"], r["b"], m): r["p_" + m] / float(pred[(r["g"], r["b"])]["p_" + m])
              for r in rows for m in ("ra", "rb") if (r["g"], r["b"]) in pred}
    s = statistics.median(ratios.values())
    odd = ["g%d b%d %s %.3f" % (k[0], k[1], k[2].upper(), v / s) for k, v in sorted(ratios.items())
           if abs(v / s - 1) > 0.30]
    print("ring periods / GLS: median %.3f over %d rings, %d beyond +-30 %% of it" % (s, len(ratios), len(odd)))
    if odd:
        print("RIG: rings whose period is far from every other ring's ratio to the GLS (a slot counter dropping "
              "counts?): %s" % ", ".join(odd[:16]))
        print("=== RIG FAIL (ring periods) ===")
        return 2
    print("measured.tsv %s" % (out / "measured.tsv"))
    return pulse_judge.judge(out / "measured.tsv", predp)


if __name__ == "__main__":
    sys.exit(main())
