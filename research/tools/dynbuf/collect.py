#!/usr/bin/env python3
"""collect.py RUNS OUTDIR -- the raw data behind table.py, as two TSVs:
  arms.tsv   kernel arm algo cp status buffers types cycles_sum calls differ milp_wall_s hw_md5 vsim_note
             (front_milp.sh's line.txt per arm; cp '-' for on-merges)
  routes.tsv kernel arm seed nextpnr_ps sta_meas_ps sta_smax_ps luts ramb18 dsp nextpnr_sha untimed sta_rule_ps
             sta_meas_final sta_smax_final sta_rule_final untimed_final
             (route_arm.sh's row.tsv per routed seed: helper sta's dyn_sta.py of 2026-12-23 00:41Z (a065b8cb) on the
             route's prjxray SDF (xray_delay.py at the repo's 2fd18943); *_final: retime.sh's gls/retime.tsv, helper
             sta's final method of 02:22Z (xray_delay 97f8914d XRAY_DB_ORDER=1 + registered-DSP arcs, dyn_sta 01edd4e9
             --netlist); '-' where not re-timed)"""
import glob
import os
import re
import sys

RU, OUT = sys.argv[1], sys.argv[2]
with open(os.path.join(OUT, "arms.tsv"), "w") as fa, open(os.path.join(OUT, "routes.tsv"), "w") as fr:
    fa.write("kernel\tarm\talgo\tcp\tstatus\tbuffers\ttypes\tcycles_sum\tcalls\tdiffer\tmilp_wall_s\thw_md5\tvsim_note\n")
    fr.write("kernel\tarm\tseed\tnextpnr_ps\tsta_meas_ps\tsta_smax_ps\tluts\tramb18\tdsp\tnextpnr_sha\tuntimed\tsta_rule_ps\tsta_meas_final\tsta_smax_final\tsta_rule_final\tuntimed_final\n")
    for d in sorted(glob.glob(os.path.join(RU, "*", "*", "line.txt"))):
        arm = os.path.basename(os.path.dirname(d)); K = os.path.basename(os.path.dirname(os.path.dirname(d)))
        txt = open(d).read().strip()
        l = txt.splitlines()[-1] if txt else ""
        algo, cp = ("on-merges", "-") if arm == "om" else (arm.split("_")[0], arm.split("_")[1])
        m = re.search(r"\| ok \| buffers (\d+) \[(.*?)\] \| cycles_sum (\d+) \| (\d+) calls, (\d+) differ"
                      r"(?: \| milp_wall_s ([\d.-]+))? \| hw (\w+)(.*)$", l)
        if m:
            note = m.group(8).strip(" |") or "-"
            fa.write("\t".join([K, arm, algo, cp, "ok", m.group(1), m.group(2).strip().replace(" ", ","), m.group(3),
                                m.group(4), m.group(5), m.group(6) or "-", m.group(7), note]) + "\n")
        else:
            fa.write("\t".join([K, arm, algo, cp, (l.split("|")[2].strip() if l.count("|") >= 2 else l)[:120]]
                               + ["-"] * 8) + "\n")
        for r in sorted(glob.glob(os.path.join(os.path.dirname(d), "route", "s*", "row.tsv")),
                        key=lambda p: int(re.search(r"/s(\d+)/row", p).group(1))):
            x = open(r).read().rstrip("\n").split("\t")
            rt = os.path.join(os.path.dirname(r), "gls", "retime.tsv")
            y = open(rt).read().rstrip("\n").split("\t") if os.path.isfile(rt) else ["-"] * 4
            fr.write("\t".join([K, arm] + x[1:] + y) + "\n")
