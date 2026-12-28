#!/usr/bin/env python3
"""gen_bf_mon_hb.py (= gen_bf_mon.py + $fflush after each BFALL line + a heartbeat line every 200 ns: progress visible in a long vvp run; diagnosis only) ROUTED_JSON NETS_MAP OUT.v -- helper benchfall's GLS-side bench monitor (build_ps.sh's PS_MON_GEN
interface: run in the GLS work directory after gen.py, so netlist_baked.v and nets.map are there).  It never touches
cells/rtl or the kernel netlist: it only watches nets, and in the two forcing modes it forces the BENCH's request flop's
output net (bridge_i.req_core's Q) for a bounded time.

The nets (all DRIVER nets of the decoded netlist, as cells/gls/ps/gen_kwin_mon.py finds them):
  req  = the Q of the bench flop whose D is yosys' $0\\req_core (gen_kwin_mon.py's start net);
  iack = the driver of bridge_i.i_ack_pl (= core_i_ack): the bridge's bd_fork C-tree over every kernel input's ack.
         cells/hw/gen_bench.py clears req_core ASYNCHRONOUSLY on it (req_clr = i_ack_pl | ~aresetn), so the bench's
         request fall is: iack rise -> route -> req_clr LUT -> route -> the flop's SR -> Q (the "clear path");
  done = core_o_req (gen_kwin_mon.py's done net);
  the fork's inputs (bridge_i.<input>_ack for every kernel input, read from nets.map; reported only).

BF_MODE (environment):
  probe       (default) no forcing; per call one line at the request's fall:
              BFALL call=N reqr=T0 iack=TA reqf=TF clr=TF-TA [ack:<name>=T ...]
  ideal       the IDEAL bench: at iack's rise (req high) force req = 0 at once; release BF_RELEASE_PS later (default
              40000 ps, below the shortest time from an ack to the bench's next request and far above the clear path);
              after the release req must read 0 (the real flop was cleared by its own SR), else a BFALL-ERROR line
  hold=<ps>   negative control: at iack's rise force req = 1 for <ps>, then release: the bench's fall comes <ps> after
              the ack instead of after the clear path (req must read 0 after the release, else BFALL-ERROR)
In every mode the BFALL lines are printed (in the forcing modes reqf is the fall the kernel saw)."""
import os
import re
import sys

J, NM, OUT = sys.argv[1:4]
W = os.path.dirname(os.path.abspath(NM)) or "."
names = {}
for l in open(NM):
    p = l.split()
    if len(p) >= 2 and not l.startswith("#"):
        names.setdefault(p[1], p[0])
txt = open(os.path.join(W, "netlist_baked.v")).read()


def die(m):
    sys.exit("gen_bf_mon.py: " + m)


# req: gen_kwin_mon.py's rule, verbatim
d = [v for k, v in names.items() if "$0\\req_core" in k]
q = ffi = None
if d:
    m = re.search(r"ICBUF\b[^;]*\.I\(%s\), \.O\((\w+)\)" % re.escape(d[0]), txt)
    if m:
        m2 = re.search(r"SLICE_FFX\b([^;]*)\.D\(%s\)[^;]*\.Q\((\w+)\)" % re.escape(m.group(1)), txt)
        if m2:
            q = m2.group(2)
if not q:
    die("no req_core flop")
# the flop instance and its SR net (reported; the clear path ends there)
mi = [m for m in re.finditer(r"SLICE_FFX\s+#\((?P<par>[^;]*?)\)\s+(?P<inst>\S+)\s*\((?P<ports>[^;]*)\);", txt)
      if re.search(r"\.Q\(%s\)" % re.escape(q), m.group("ports"))]
sr = None
asyn = None
tckq = None
if mi:
    ffi = mi[0].group("inst")
    m = re.search(r"\.SR\((\w+)\)", mi[0].group("ports"))
    sr = m.group(1) if m else None
    m = re.search(r"\.ASYNC\(([^)]*)\)", mi[0].group("par"))
    asyn = m.group(1) if m else None
    m = re.search(r"\.TCKQ\((\d+)\)", mi[0].group("par"))
    tckq = int(m.group(1)) if m else None
if sr is None or tckq is None or asyn != "1'b1":
    die("the req_core flop %s has no SR net / TCKQ / ASYNC=1 (sr %s tckq %s async %s): not the async-clear bench" % (ffi, sr, tckq, asyn))


def driver(n):
    """follow ICBUFs up to the cell output that drives n"""
    for _ in range(8):
        m = re.search(r"ICBUF\b[^;]*\.I\((\w+)\), \.O\(%s\)" % re.escape(n), txt)
        if not m:
            return n
        n = m.group(1)
    return n


ia = None
for nm in ("bridge_i.i_ack_pl", "core_i_ack", "bridge_i.core_i_ack"):
    if nm in names:
        ia = driver(names[nm])
        break
if not ia:
    die("no i_ack_pl / core_i_ack net in nets.map")
done = names.get("core_o_req")
if done is None:
    die("no core_o_req net (fill-type route: not handled here)")
for what, n in (("req", q), ("iack", ia), ("done", done)):
    if not re.match(r"^n\d+$", n):
        die("%s net %r is not a decoded net name" % (what, n))
if len({q, ia, done}) != 3:
    die("req / iack / done are not three nets (%s %s %s)" % (q, ia, done))
# the fork's inputs: bridge_i.<x>_ack nets that are not the bench's own (i_ack_pl, o_ack_pl, bench_o_ack, mem host acks)
acks = []
for k, v in sorted(names.items()):
    m = re.match(r"^bridge_i\.(\w+)_ack$", k)
    if not m or m.group(1) in ("i", "o", "bench_o", "core_i", "end_hold", "p_end") or m.group(1).startswith("mem"):
        continue
    if not re.match(r"^n\d+$", v):
        continue
    dv = driver(v)
    if dv in (q, ia, done) or any(dv == a for _, a in acks):
        continue
    acks.append((m.group(1), dv))
mode = os.environ.get("BF_MODE", "probe")
rel = int(os.environ.get("BF_RELEASE_PS", "40000"))
P = "tb_ps.dut."
if mode == "probe":
    force = ""
elif mode == "ideal" or mode.startswith("hold="):
    val, dur = ("1'b0", rel) if mode == "ideal" else ("1'b1", int(mode.split("=", 1)[1]))
    force = ("    always @(posedge %(P)s%(ia)s) if (%(P)s%(q)s === 1'b1 && !bf_forcing) begin\n"
             "        bf_forcing = 1'b1; bf_nf = bf_nf + 1; force %(P)s%(q)s = %(val)s;\n"
             "        #(%(dur)d) release %(P)s%(q)s;\n"
             "        #1 if (%(P)s%(q)s !== 1'b0) $display(\"BFALL-ERROR %(mode)s: req reads %%b after the release at %%0t\", %(P)s%(q)s, $time);\n"
             "        bf_forcing = 1'b0;\n"
             "    end\n") % dict(P=P, ia=ia, q=q, val=val, dur=dur, mode=mode)
else:
    die("BF_MODE %r: probe | ideal | hold=<ps>" % mode)
ackdecl = "".join("    time bf_a%d;\n" % i for i in range(len(acks)))
ackinit = "".join(" bf_a%d = 0;" % i for i in range(len(acks)))
ackalw = "".join("    always @(posedge %s%s) if (bf_arm && bf_tf == 0 && bf_a%d == 0) bf_a%d = $time;\n" % (P, n, i, i) for i, (_, n) in enumerate(acks))
ackfmt = "".join(" ack:%s=%%0d" % nm for nm, _ in acks)
ackarg = "".join(", bf_a%d" % i for i in range(len(acks)))
v = dict(P=P, mode=mode, q=q, ffi=ffi, sr=sr, asyn=asyn, tckq=tckq, ia=ia, done=done, acklist=" ".join("%s=%s" % a for a in acks) or "none",
         ackdecl=ackdecl, ackinit=ackinit, ackalw=ackalw, ackfmt=ackfmt, ackarg=ackarg, force=force, nack=len(acks), rel=rel)
with open(OUT, "w") as f:
    f.write("""// mon_gen.v -- helper benchfall gen_bf_mon.py, BF_MODE=%(mode)s: req %(q)s (flop %(ffi)s, SR %(sr)s, ASYNC %(asyn)s, TCKQ %(tckq)d),
// iack %(ia)s (driver of bridge_i.i_ack_pl), done %(done)s; fork inputs: %(acklist)s
// One BFALL line per call, printed once both the request's fall (as the kernel saw it) and the flop's SR rise are known:
// clr = reqf - iack (the fall the kernel saw, after the ack), clrpath = srr + TCKQ - 1 - iack (the bench's own clear path,
// prims.v GLS_FID: SR copy lands 1 ps early, node -> Q = TCKQ - 1: the same in every mode, also where the ideal mode forced req low before the SR rose).
module bf_mon;
    time bf_tr, bf_ta, bf_tf, bf_ts; integer bf_n, bf_nf; reg bf_arm, bf_forcing;
%(ackdecl)s    initial begin bf_tr = 0; bf_ta = 0; bf_tf = 0; bf_ts = 0; bf_n = 0; bf_nf = 0; bf_arm = 1'b0; bf_forcing = 1'b0;%(ackinit)s
        $display("BFMON mode=%(mode)s req=%(q)s iack=%(ia)s done=%(done)s sr=%(sr)s ff=%(ffi)s tckq=%(tckq)d nacks=%(nack)d release_ps=%(rel)d");
    end
    task bf_print; begin
        $display("BFALL call=%%0d reqr=%%0d iack=%%0d reqf=%%0d clr=%%0d forced=%%0d srr=%%0d clrpath=%%0d%(ackfmt)s", bf_n, bf_tr, bf_ta, bf_tf,
                 (bf_ta > 0 && bf_tf > 0) ? bf_tf - bf_ta : -1, bf_nf, bf_ts, (bf_ta > 0 && bf_ts > 0) ? bf_ts + %(tckq)d - 1 - bf_ta : -1%(ackarg)s);
        $fflush;
        bf_n = bf_n + 1; bf_arm = 1'b0;
    end endtask
    always @(%(P)s%(q)s) begin
        if (%(P)s%(q)s === 1'b1 && (!bf_arm || bf_tf > 0)) begin
            if (bf_arm) bf_print;
            bf_tr = $time; bf_ta = 0; bf_tf = 0; bf_ts = 0; bf_arm = 1'b1;%(ackinit)s
        end else if (%(P)s%(q)s === 1'b0 && bf_arm && bf_tf == 0) begin
            bf_tf = $time;
            if (bf_ts > 0) bf_print;
        end
    end
    always @(posedge %(P)s%(ia)s) if (bf_arm && bf_ta == 0) bf_ta = $time;
    always @(posedge %(P)s%(sr)s) if (bf_arm && bf_ta > 0 && bf_ts == 0) begin bf_ts = $time; if (bf_tf > 0) bf_print; end
%(ackalw)s%(force)s    initial forever begin #200000; $display("HB t=%%0t req=%%b iack=%%b done=%%b", $time, %(P)s%(q)s, %(P)s%(ia)s, %(P)s%(done)s); $fflush; end
endmodule
""" % v)
print("gen_bf_mon: mode %s req %s (ff %s sr %s async %s) iack %s done %s acks %d -> %s" % (mode, q, ffi, sr, asyn, ia, done, len(acks), OUT))
