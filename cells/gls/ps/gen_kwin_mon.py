#!/usr/bin/env python3
"""gen_kwin_mon.py WORK [OUT.v] -- the kernel-window monitor (owner 2026-12-22 22:34 UTC: "ofc we should measure kernel only
time"; research/data/kwin/README.md): per call, the time the kernel's request rises and the time its done rises, in ps.

WORK is a build_ps.sh work directory (nets.map, netlist_baked.v).  The two nets are research/data/trace38/ctnets.py's, so the
window is the one windows38.py / calltrace.py read from a full-stack dump:
  start = the Q of the bench flop whose D is yosys' $0\\req_core (bridge_i.req_core = i_req_pl, the kernel's request);
  done  = core_o_req (= bridge_i.o_req_pl, the wrapper's join of the kernel's ends), or, where no net is named
          core_o_req (trace37: fill), the ICBUF input feeding bridge_i.sync_o_req[0]'s D.
  ack   = bridge_i.bench_o_ack (the bench's flop acking done: o_ack_pl = bench_o_ack & o_req_pl, cells/hw/gen_bench.py),
          for the call's TAIL (owner 23:16 item 3: the throughput column charges our return-to-zero).
All three are DRIVER nets (a flop's Q, the join's output), so the window holds no routing to the bench's synchronizer and
none of the bench's own cycles (S_ISSUE, the 2-flop o_req synchronizer, the 12 ns round-up): those are the bench's share.
OUT.v (default WORK/kwin_mon.v) is one module, the same text on every route but the three net names:
  KWIN call=N req=T0 done=T1 win=T1-T0     at each rise (a change to 1) of done; T0 = the last rise of start before it
  KWIN call=N req=none done=T1             a done rise with no start rise since the last one (never a window)
  KWTAIL call=N done=T1 ack=TA donef=T2 tail=T2-T1 rtz=T2-TA
                                           at done's next fall (a change to 0) after that rise; TA = the first ack rise
                                           between them.  tail = done rise -> done fall (the bench's ack latency, its
                                           synchronizer, included); rtz = ack rise -> done fall (the kernel's own
                                           return to zero of its output once acked)
  KWTAIL call=N done=T1 ack=none donef=T2 tail=T2-T1   no ack rise between them (no rtz)
vvp compiles it beside the netlist (tb_ps.dut.<net>); the compiled simulator (research/data/speed/gen: ext.kwin_beside,
rt.c K_KWIN) reads the same file beside netlist_split.v and prints the same lines.  A net that cannot be found is an
error (exit 2), never a silent omission."""
import os, re, sys

W = sys.argv[1]
out = sys.argv[2] if len(sys.argv) > 2 else os.path.join(W, "kwin_mon.v")
names = {}
for l in open(os.path.join(W, "nets.map")):
    p = l.split()
    if len(p) >= 2 and not l.startswith("#"):
        names.setdefault(p[1], p[0])
txt = open(os.path.join(W, "netlist_baked.v")).read()
d = [v for k, v in names.items() if "$0\\req_core" in k]
q = None
if d:
    m = re.search(r"ICBUF\b[^;]*\.I\(%s\), \.O\((\w+)\)" % re.escape(d[0]), txt)
    if m:
        m2 = re.search(r"SLICE_FFX\b[^;]*\.D\(%s\)[^;]*\.Q\((\w+)\)" % re.escape(m.group(1)), txt)
        if m2:
            q = m2.group(1)
done = names.get("core_o_req")
if done is None and "bridge_i.sync_o_req[0]" in names:
    m = re.search(r"SLICE_FFX\b[^;]*\.D\((\w+)\)[^;]*\.Q\(%s\)" % re.escape(names["bridge_i.sync_o_req[0]"]), txt)
    if m:
        m2 = re.search(r"ICBUF\b[^;]*\.I\((\w+)\), \.O\(%s\)" % re.escape(m.group(1)), txt)
        if m2:
            done = m2.group(1)
ack = names.get("bridge_i.bench_o_ack")
if ack is not None and not re.search(r"SLICE_FFX\b[^;]*\.Q\(%s\)" % re.escape(ack), txt):
    ack = None   # not a flop's Q: refuse below rather than time the tail from a wrong net
for what, n in (("start (the req_core flop's Q)", q), ("done (core_o_req)", done), ("ack (bridge_i.bench_o_ack, a flop's Q)", ack)):
    if not n or not re.match(r"^n\d+$", n):
        sys.exit("gen_kwin_mon.py: no %s net in %s (got %r)" % (what, W, n))
if len({q, done, ack}) != 3:
    sys.exit("gen_kwin_mon.py: start / done / ack are not three nets (%s %s %s)" % (q, done, ack))
with open(out, "w") as f:
    f.write("""// kwin_mon.v -- cells/gls/ps/gen_kwin_mon.py: the kernel window per call (start %s rise -> done %s rise) and its tail (ack %s rise -> done fall), in ps
module kwin_mon;
    time kw_t0, kw_t1, kw_ta; integer kw_n; reg kw_armed, kw_up, kw_acked;
    initial begin kw_t0 = 0; kw_t1 = 0; kw_ta = 0; kw_n = 0; kw_armed = 1'b0; kw_up = 1'b0; kw_acked = 1'b0; end
    always @(tb_ps.dut.%s) if (tb_ps.dut.%s === 1'b1) begin kw_t0 = $time; kw_armed = 1'b1; end
    always @(tb_ps.dut.%s) if (tb_ps.dut.%s === 1'b1) begin
        if (kw_armed) $display("KWIN call=%%0d req=%%0d done=%%0d win=%%0d", kw_n, kw_t0, $time, $time - kw_t0);
        else $display("KWIN call=%%0d req=none done=%%0d", kw_n, $time);
        kw_n = kw_n + 1; kw_armed = 1'b0; kw_t1 = $time; kw_up = 1'b1; kw_acked = 1'b0;
    end else if (tb_ps.dut.%s === 1'b0 && kw_up) begin
        if (kw_acked) $display("KWTAIL call=%%0d done=%%0d ack=%%0d donef=%%0d tail=%%0d rtz=%%0d", kw_n - 1, kw_t1, kw_ta, $time, $time - kw_t1, $time - kw_ta);
        else $display("KWTAIL call=%%0d done=%%0d ack=none donef=%%0d tail=%%0d", kw_n - 1, kw_t1, $time, $time - kw_t1);
        kw_up = 1'b0;
    end
    always @(tb_ps.dut.%s) if (tb_ps.dut.%s === 1'b1 && kw_up && !kw_acked) begin kw_ta = $time; kw_acked = 1'b1; end
endmodule
""" % (q, done, ack, q, q, done, done, done, ack, ack))
print("kwin_mon: start %s done %s ack %s -> %s" % (q, done, ack, out))
