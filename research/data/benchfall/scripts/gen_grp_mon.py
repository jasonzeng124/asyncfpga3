#!/usr/bin/env python3
"""gen_grp_mon.py OUT.v MODE QNET GROUP_WIRES [ACKNET [IACK LATCHCOPY]] -- helper benchfall, per-input experiments on the request's copies.
GROUP_WIRES = "w123:D,w456:D,..." -- ICBUF outputs of the request flop's Q net QNET (D = the ICBUF's delay, ps), i.e. the
copies of the request that one kernel input's sinks see.  MODE:
  hold   positive control: at the request's fall, hold the group's copies HIGH 50 ns past their normal fall (Q fall + D)
  ideal  per-input ideal bench for that input: at ACKNET's rise (that input's ack; request high) the group's copies fall
         D later (as if the bench dropped this input's request at its own ack); released 5 ns after the real copy fell
         LATCHCOPY (the copy of ACKNET that feeds the bridge's C-tree, core_i_ack): held HIGH from its rise until the
         C-tree (IACK) rises -- a per-input bench latches each input's ack; without it the C-element never sees all acks
         high at once (the early-RTZ input's ack has fallen) and the bench deadlocks (seen: test_memory_10 s1, 18:04Z)
Every forced copy must read 0 after its release (else BFALL-ERROR)."""
import sys
out, mode, q, grp = sys.argv[1:5]
ack = sys.argv[5] if len(sys.argv) > 5 else None
iack, latch = (sys.argv[6], sys.argv[7]) if len(sys.argv) > 7 else (None, None)
W = [(x.split(":")[0], int(x.split(":")[1])) for x in grp.split(",")]
P = "tb_ps.dut."
L = ["// gen_grp_mon.py %s: Q %s group %s ack %s iack %s latch %s" % (mode, q, grp, ack, iack, latch), "module bf_mon;", "    integer nf; initial nf = 0;"]
for w, d in W:
    if mode == "hold":
        L.append("    always @(negedge %s%s) if (%s%s === 1'b1) begin force %s%s = 1'b1; #(%d + 50000) release %s%s; "
                 "#1 if (%s%s !== 1'b0) $display(\"BFALL-ERROR grp hold %s %%b at %%0t\", %s%s, $time); end"
                 % (P, q, P, w, P, w, d, P, w, P, w, w, P, w))
    elif mode == "ideal":
        L.append("    always @(posedge %s%s) if (%s%s === 1'b1 && %s%s === 1'b1) begin #(%d) force %s%s = 1'b0; @(negedge %s%s); "
                 "#(%d + 5000) release %s%s; #1 if (%s%s !== 1'b0) $display(\"BFALL-ERROR grp ideal %s %%b at %%0t\", %s%s, $time); end"
                 % (P, ack, P, q, P, w, d, P, w, P, q, d, P, w, P, w, w, P, w))
    else:
        sys.exit("mode hold|ideal")
if mode == "ideal" and latch:
    L.append("    always @(posedge %s%s) if (%s%s === 1'b1) begin force %s%s = 1'b1; @(posedge %s%s); #1 release %s%s; end"
             % (P, latch, P, q, P, latch, P, iack, P, latch))
w0 = W[0][0]
if mode == "hold":
    L.append("    always @(negedge %s%s) if (%s%s === 1'b1) begin nf = nf + 1; $display(\"BFALL grp hold n=%%0d at %%0t\", nf, $time); end" % (P, q, P, w0))
else:
    L.append("    always @(posedge %s%s) if (%s%s === 1'b1) begin nf = nf + 1; $display(\"BFALL grp ideal n=%%0d ack at %%0t\", nf, $time); end" % (P, ack, P, q))
L.append("endmodule")
open(out, "w").write("\n".join(L) + "\n")
