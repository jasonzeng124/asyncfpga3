#!/usr/bin/env python3
"""probe.py ROUTEDIR MLIR VECFILE CORNER -- where a PIPE-order cycle goes (helper pipe, diagnosis only).
Runs gls_stream.py (PIPE, tag probe) to get its testbench, then the same testbench with every kernel channel request /
acknowledge net of the routed netlist printed on each change; prints per net the mean high and low time over calls 16-40,
and the mean offset of its rising edge after out0's rising edge (mod the period)."""
import json, os, re, statistics as st, subprocess, sys
O, M, V, corner = sys.argv[1:5]
H = os.path.dirname(os.path.abspath(__file__))
G = os.path.join(O, "gls_" + corner)
if not os.path.exists(os.path.join(G, "netlist_baked.v")) and os.path.exists(os.path.join(G, "gate.ok")):
    os.remove(os.path.join(G, "gate.ok"))
subprocess.run(["python3", os.path.join(H, "gls_stream.py"), O, M, V, corner, "--modes", "PIPE", "--tag", "probe"], check=True)
nn = json.load(open(os.path.join(O, "pnr/soak_routed.json")))["modules"]["top"]["netnames"]
names = sorted(k for k in nn if re.fullmatch(r"uut\.(n[0-9_]+(_u)?)_(req|ack)", k))
tb = open(os.path.join(G, "tb_streamprobe.v")).read()
probe = []
for k in names:
    b = nn[k]["bits"][0]
    if isinstance(b, int):
        probe.append(f'    always @(dut.n{b}) $display("EV {k[4:]} %0t %b", $time, dut.n{b});')
i = tb.rfind("endmodule")
tb = tb[:i] + "\n".join(probe) + "\n" + tb[i:]
open(os.path.join(G, "tb_probe.v"), "w").write(tb)
CELLS = "/tmp/bot/tmp/wt_pipe/cells"
vvp = os.path.join(G, "probe.vvp")
subprocess.run(["iverilog", "-g2012", "-gspecify", "-DGLS_TRANSPORT_IC", "-DBD_PIPE_CALLS", "-s", "tb", "-o", vvp,
                os.path.join(CELLS, "gls/prims.v"), os.path.join(G, "netlist_baked.v"), os.path.join(G, "tb_probe.v")], check=True)
out = subprocess.run(["vvp", "-n", vvp], capture_output=True, text=True, cwd=G).stdout
os.remove(vvp)
open(os.path.join(G, "probe.log"), "w").write(out)
rise = {int(m.group(1)): int(m.group(2)) for m in re.finditer(r"STT call=(\d+) out_rise=(\d+)", out)}
t0, t1 = rise[16], rise[40]
per = (t1 - t0) / 24
ev = {}
for m in re.finditer(r"^EV (\S+) (\d+) (\S)", out, re.M):
    ev.setdefault(m.group(1), []).append((int(m.group(2)), m.group(3)))
print("period %.0f ps (out0 rises 16..40)" % per)
rows = []
for k, e in ev.items():
    e = [x for x in e if t0 <= x[0] <= t1]
    hi, lo, off = [], [], []
    for (ta, va), (tb_, vb) in zip(e, e[1:]):
        (hi if va == "1" else lo).append(tb_ - ta)
        if va == "1":
            off.append((ta - t0) % per)
    if hi and lo:
        rows.append((st.mean(off) if off else 0, k, st.mean(hi), st.mean(lo), len(hi)))
for off, k, h, l, n in sorted(rows):
    print("%-14s rise@+%6.0f  high %6.0f  low %6.0f  n=%d" % (k, off, h, l, n))
