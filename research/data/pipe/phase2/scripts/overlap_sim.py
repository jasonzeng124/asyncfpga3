#!/usr/bin/env python3
"""overlap_sim.py MLIR VECFILE OUTDIR [--env K=V ...] -- does today's emitted kernel survive calls overlapped, and what
do overlapped calls buy?  (helper pipe, 2026-12-23; PROGRAM 5 item 11.)

Pre-route only: bdc's emitted module (emit.generate, as bdc/simcheck.py does), sim/bd_prims_sim.v arc timing, the
emitter's placeholder delay lines.  The SAME module is driven twice by a fast four-phase environment (data, then the
request SETUP ps later; the sink acknowledges HOLD ps after a request edge):
  SEQ   one call at a time: every argument channel sends call j, then the bench waits for every result of call j
        (today's bench order, without its clock or its synchronizers);
  PIPE  every argument channel sends calls 0..N-1 back to back on its own (the next request as soon as its channel
        has returned to zero), the results are taken as they come.
Every result is checked IN ORDER against the C (simcheck.c_oracle_vectors: research/tools/suite/oracle.sh), and the
count of every output channel is checked; a wedge is reported with every channel's count.
Prints one line:  OVL kernel=K n=N seq=<PASS|FAIL..> pipe=<PASS|WRONG k|WEDGE ..> t_seq_ps=.. t_pipe_ps=.. ratio=..
t_* = first argument request rise -> last result request rise (the RTZ of every earlier call is inside it).
What it is NOT: a routed figure; lines are bdc's placeholders (generous), so only the ratio is meant, and only roughly.
"""
import argparse, os, re, subprocess, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ap = argparse.ArgumentParser()
ap.add_argument("mlir")
ap.add_argument("vecfile")
ap.add_argument("outdir")
ap.add_argument("--repo", default=os.environ.get("PIPE_REPO", "/tmp/bot/tmp/wt_pipe"))
ap.add_argument("--setup", type=int, default=200)
ap.add_argument("--hold", type=int, default=100)
ap.add_argument("--timeout-us", type=int, default=400)
ap.add_argument("--maxvec", type=int, default=0)
ap.add_argument("--dut", help="a hand-edited DUT (negative control)")
args = ap.parse_args()
R = args.repo
sys.path.insert(0, os.path.join(R, "bdc"))
import emit  # noqa: E402
import simcheck  # noqa: E402
from hs import parse  # noqa: E402

func = [f for f in parse.parse_module(open(args.mlir).read(), filename=args.mlir) if not f.is_declaration][0]
name = func.name
args.outdir = os.path.abspath(args.outdir)
os.makedirs(args.outdir, exist_ok=True)
vectors, expected = simcheck.c_oracle_vectors(func, args.vecfile)
if args.maxvec:
    vectors, expected = vectors[:args.maxvec], expected[:args.maxvec]
N = len(vectors)
if args.dut:
    dut = args.dut
else:
    text, _f, delays = emit.generate(args.mlir, top=False)
    dut = os.path.join(args.outdir, name + "_dut.v")
    open(dut, "w").write(text)

ins = [a for a in func.args if not a.raw.startswith("memref")]
outs = list(func.results)
bn = emit.portname

L = ["`timescale 1ps / 1ps", """
module pp_src #(parameter W = 32, parameter SETUP = 200) (output reg req, output reg [W-1:0] data, input wire ack);
    integer nsent; time t_first;
    initial begin req = 1'b0; data = 0; nsent = 0; t_first = 0; end
    task send(input [W-1:0] v);
    begin
        data = v; #SETUP;
        if (nsent == 0) t_first = $time;
        req = 1'b1; wait (ack === 1'b1); req = 1'b0; wait (ack === 1'b0); nsent = nsent + 1;
    end
    endtask
endmodule
module pp_csrc #(parameter SETUP = 200) (output reg req, input wire ack);
    integer nsent; time t_first;
    initial begin req = 1'b0; nsent = 0; t_first = 0; end
    task send;
    begin
        #SETUP; if (nsent == 0) t_first = $time;
        req = 1'b1; wait (ack === 1'b1); req = 1'b0; wait (ack === 1'b0); nsent = nsent + 1;
    end
    endtask
endmodule
module pp_snk #(parameter W = 32, parameter HOLD = 100, parameter N = 64) (input wire req, input wire [W-1:0] data,
                                                                       output reg ack);
    integer n; reg [W-1:0] seen [0:N-1]; time trise [0:N-1];
    initial begin ack = 1'b0; n = 0; end
    always begin
        wait (req === 1'b1); if (n < N) trise[n] = $time; #HOLD; if (n < N) seen[n] = data; n = n + 1; ack = 1'b1;
        wait (req === 1'b0); #HOLD; ack = 1'b0;
    end
endmodule
""", "module tb_ovl;", "    localparam integer H = `BD_HOP_PS;", "    integer errors = 0, j, k;", "    reg rst = 1'b1;"]
conns = ["        .rst(rst),"]
for a in ins:
    b = bn(a.name)
    L.append(f"    wire {b}_req, {b}_ack;")
    if a.is_control:
        L.append(f"    pp_csrc #(.SETUP({args.setup})) {b}_src (.req({b}_req), .ack({b}_ack));")
        conns.append(f"        .{b}_req({b}_req), .{b}_ack({b}_ack),")
    else:
        w = max(a.width, 1)
        L.append(f"    wire [{w - 1}:0] {b}_data;")
        L.append(f"    pp_src #(.W({w}), .SETUP({args.setup})) {b}_src (.req({b}_req), .ack({b}_ack), .data({b}_data));")
        L.append(f"    reg [{w - 1}:0] {b}_vec [0:{N - 1}];")
        conns.append(f"        .{b}_req({b}_req), .{b}_ack({b}_ack), .{b}_data({b}_data),")
for r in outs:
    b = bn(r.name)
    w = max(r.width, 1)
    L.append(f"    wire {b}_req, {b}_ack;")
    if r.is_control:
        L.append(f"    wire [0:0] {b}_data = 1'b0;")
        conns.append(f"        .{b}_req({b}_req), .{b}_ack({b}_ack),")
    else:
        L.append(f"    wire [{w - 1}:0] {b}_data;")
        L.append(f"    reg [{w - 1}:0] {b}_exp [0:{N - 1}];")
        conns.append(f"        .{b}_req({b}_req), .{b}_ack({b}_ack), .{b}_data({b}_data),")
    L.append(f"    pp_snk #(.W({w}), .HOLD({args.hold}), .N({N})) {b}_snk (.req({b}_req), .data({b}_data), .ack({b}_ack));")
conns[-1] = conns[-1].rstrip(",") + ");"
L.append(f"    bdc_{name} uut (")
L += conns
L.append("    initial begin")
for i, (v, e) in enumerate(zip(vectors, expected)):
    for a in ins:
        if not a.is_control:
            L.append(f"        {bn(a.name)}_vec[{i}] = {simcheck._lit(a.width, v[a.name])};")
    for r in outs:
        if not r.is_control:
            L.append(f"        {bn(r.name)}_exp[{i}] = {simcheck._lit(r.width, e[r.name])};")
L.append(f"        #({max(64, 4 * len(func.nodes))} * 12 * H); rst = 1'b0; #(96 * H);")
L.append("`ifdef PP_SEQ")
L.append(f"        for (j = 0; j < {N}; j = j + 1) begin")
L.append("            fork")
for a in ins:
    b = bn(a.name)
    L.append(f"                {b}_src.send;" if a.is_control else f"                {b}_src.send({b}_vec[j]);")
for r in outs:
    L.append(f"                wait ({bn(r.name)}_snk.n == j + 1 && {bn(r.name)}_ack === 1'b0);")
L.append("            join")
L.append("        end")
L.append("`else")
L.append("        fork")
for a in ins:
    b = bn(a.name)
    L.append(f"            begin : L_{b} integer q; for (q = 0; q < {N}; q = q + 1) "
             + (f"{b}_src.send; " if a.is_control else f"{b}_src.send({b}_vec[q]); ") + "end")
L.append("        join_none")
for r in outs:
    L.append(f"        wait ({bn(r.name)}_snk.n == {N});")
L.append("`endif")
L.append("        #(200 * H);")
first = " < ".join([])
srcs = [bn(a.name) + "_src" for a in ins]
L.append("        begin : REPORT time t0, t1; integer p;")
L.append(f"            t0 = {srcs[0]}.t_first;")
for s_ in srcs[1:]:
    L.append(f"            if ({s_}.t_first < t0) t0 = {s_}.t_first;")
L.append("            t1 = 0;")
for r in outs:
    b = bn(r.name)
    L.append(f"            if ({b}_snk.trise[{N - 1}] > t1) t1 = {b}_snk.trise[{N - 1}];")
    if not r.is_control:
        L.append(f"            for (p = 0; p < {N}; p = p + 1) if ({b}_snk.seen[p] !== {b}_exp[p]) begin errors = errors + 1;"
                 f" $display(\"OVLBAD call=%0d {b} got %h exp %h\", p, {b}_snk.seen[p], {b}_exp[p]); end")
    L.append(f"            if ({b}_snk.n != {N}) begin errors = errors + 1; $display(\"OVLBAD {b} n=%0d\", {b}_snk.n); end")
for r in outs:
    b = bn(r.name)
    L.append(f"            for (p = 0; p < {N}; p = p + 1) $display(\"OVLT {b} call=%0d rise=%0t\", p, {b}_snk.trise[p]);")
L.append("            $display(\"OVLRES errors=%0d t0=%0t t1=%0t span=%0t\", errors, t0, t1, t1 - t0);")
L.append("        end")
L.append("        $finish;")
L.append("    end")
L.append(f"    initial begin #({args.timeout_us} * 1000000);")
L.append("        $display(\"OVLWEDGE" + "".join(f" {bn(a.name)}=%0d" for a in ins) + "".join(f" {bn(r.name)}=%0d" for r in outs)
         + "\"" + "".join(f", {bn(a.name)}_src.nsent" for a in ins) + "".join(f", {bn(r.name)}_snk.n" for r in outs) + ");")
L.append("        $finish; end")
L.append("endmodule")
tb = os.path.join(args.outdir, "tb_ovl.v")
open(tb, "w").write("\n".join(L) + "\n")

CELLS = os.path.join(R, "cells")
res = {}
for mode in ("SEQ", "PIPE"):
    vvp = os.path.join(args.outdir, "ovl_%s.vvp" % mode)
    cmd = ["iverilog", "-g2012", "-gspecify", "-Wno-timescale", "-DBD_ROUTE_PS=0", "-o", vvp] + \
          (["-DPP_SEQ"] if mode == "SEQ" else []) + \
          [os.path.join(CELLS, "sim/bd_prims_sim.v"), os.path.join(CELLS, "sim/bd_env.v")] + \
          sorted(os.path.join(CELLS, "rtl", f) for f in os.listdir(os.path.join(CELLS, "rtl")) if f.endswith(".v")) + [dut, tb]
    cp = subprocess.run(cmd, capture_output=True, text=True)
    if cp.returncode:
        res[mode] = ("COMPILE", None, cp.stderr[-400:])
        continue
    cp = subprocess.run(["vvp", "-n", vvp], capture_output=True, text=True, cwd=args.outdir)
    open(os.path.join(args.outdir, "ovl_%s.log" % mode), "w").write(cp.stdout + cp.stderr)
    m = re.search(r"OVLRES errors=(\d+) t0=(\d+) t1=(\d+) span=(\d+)", cp.stdout)
    if "OVLWEDGE" in cp.stdout:
        res[mode] = ("WEDGE(" + re.search(r"OVLWEDGE([^\n]*)", cp.stdout).group(1).strip().replace(" ", ",") + ")", None, "")
    elif m:
        e = int(m.group(1))
        bad = re.findall(r"OVLBAD call=(\d+)", cp.stdout)
        res[mode] = ("PASS" if e == 0 else "WRONG%d(first=%s)" % (e, bad[0] if bad else "n"), int(m.group(4)), "")
    else:
        res[mode] = ("NORESULT", None, cp.stdout[-300:])
s, p = res["SEQ"], res["PIPE"]
ratio = ("%.3f" % (s[1] / p[1])) if s[1] and p[1] else "NA"
print("OVL kernel=%s n=%d seq=%s pipe=%s t_seq_ps=%s t_pipe_ps=%s seq_over_pipe=%s" % (name, N, s[0], p[0], s[1], p[1], ratio))
for m_ in ("SEQ", "PIPE"):
    if res[m_][2]:
        print("  %s: %s" % (m_, res[m_][2].strip().replace("\n", " | ")))
