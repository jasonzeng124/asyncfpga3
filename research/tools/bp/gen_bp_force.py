#!/usr/bin/env python3
"""gen_bp_force.py ROUTED_JSON NETS_MAP OUT.v -- back-pressure at the kernel's output, for one route's GLS (a PS_MON_GEN
generator for cells/gls/ps/build_ps.sh; research/tools/bp/README.md).

The suite's bench is a fast consumer: gen_bench.py drives the kernel's output acknowledge as
    o_ack_pl = (bench_busy ? bench_o_ack : ctrl_o_ack) & o_req_pl
so the acknowledge returns to zero the moment the kernel's request does, and the next call is issued only after that.
No call ever finds its output link still held by the consumer. A slow consumer is legal four-phase (it may lower its
acknowledge whenever it likes), and it is the condition under which fold64 s2's C-element return fires
(research/data/ceret/fold64_bp/README.md: a 1671 ps runt on o_req against its 2069 ps loop, the token lost).

This module makes the consumer slow, in the GLS only (no bit of the route changes):
  * when o_ack_pl rises, it is FORCED high (the kernel sees its consumer still holding the acknowledge);
  * the bench itself is untouched: its FSM sees o_req fall, drops bench_o_ack, and issues the next call as usual;
  * the force is released BP_HOLD ps (plusarg +BP_HOLD=, default 4000000 = 4 us) after it began: a fixed hold, which
    nothing in the kernel or the bench can postpone. Meanwhile the bench sees o_req fall and requests the next call; a
    kernel that can take it while its output is held does, and a call shorter than the hold has its result waiting at
    the release (counted as "waited"). A kernel that cannot take it (a void kernel: its completion is the start token
    passed through, gen_bench.py void_completion_lines; fill: its start fork waits on the memory controller's start link,
    whose acknowledge is the end join's) takes it after the release, as from any slow consumer.
    Two earlier rules made the release wait on an event that itself waited on the release, and deadlocked (12-10):
    +BP_REL=2, 4 us after the next call is ACCEPTED (i_ack_pl): every void kernel (fill s1, while_loop_3 s1);
    +BP_REL=1, 4 us after the next call is REQUESTED (i_req_pl, the req_core flop): fill s1 when its next request had
    already risen before the hold began (the bench requests on seeing o_req, before its acknowledge rises) -- the bench
    then waits for i_ack to return to zero, which waits for the release. Both are kept for comparison only.
Printed:
  BPREL n= t= wait=  one line per release (first 20, then every 100th): wait = ps from the release to o_req_pl's next
                     rise, or -1 if it had already risen (cannot happen: the forced acknowledge blocks it)
  BPSUMMARY batch= held= released= waited= late= : cumulative, at every batch end (bench_busy falling); waited = releases whose o_req_pl rose within 20 ns (the result was waiting:
                     the call WAS back-pressured); late = it rose later (the call was still running at the release: that
                     call was not back-pressured -- raise +BP_HOLD; on a void kernel every call is late, by design);
                     lost = requests the BENCH dropped (BPLOST lines; see the module), reissued = how many the
                     module made again once i_ack fell (+BP_REISSUE=1, the default; with 0 a lost request is a HANG
                     that says nothing about the kernel)
The verdict is bench_gate.sh's own (values, both runs equal, no hold_fallback): a token lost under back-pressure shows as
a hold_fallback or a wrong value there.
"""
import json, sys


def main():
    rj, nmap, out = sys.argv[1:4]
    m = list(json.load(open(rj))["modules"].values())[0]
    nets, cells = m["netnames"], m["cells"]
    drv = {}
    for c in cells.values():
        bel = c["attributes"].get("NEXTPNR_BEL")
        for p, d in c.get("port_directions", {}).items():
            if d == "output" and bel:
                for b in c["connections"][p]:
                    drv[b] = (bel, p)
    by_pin = {}
    for line in open(nmap):
        if line.startswith("#"):
            continue
        w, _, n = line.strip().partition(" ")
        by_pin.setdefault(n, w)
    import os
    syn, syncells, alias = {}, {}, {}
    sj = rj.replace("_routed.json", ".json")
    if sj != rj and os.path.exists(sj):   # the synthesised netlist (kept by the flow's own builds; board_rebuild.sh does not keep it)
        mods = json.load(open(sj))["modules"]
        synm = [v for v in mods.values() if v.get("attributes", {}).get("top")][0]
        syn, syncells = synm["netnames"], synm["cells"]
        for n, v in syn.items():
            for i, b in enumerate(v["bits"]):
                alias.setdefault(b, []).append(n if len(v["bits"]) == 1 else "%s[%d]" % (n, i))

    # an RTL name -> the routed net at its driver pin (cells/gls/ps/gen_bench_mon.py's wire(), with a list of names
    # tried in the routed netlist first: nextpnr keeps one name per net, and the bench top's own wires survive)
    def wire(names):
        b = None; used = None
        for c in names:
            if c in nets and len(nets[c]["bits"]) == 1:
                b = nets[c]["bits"][0]; used = c
                break
        rtl = names[-1]
        if b is None and rtl in syn:
            for c in alias[syn[rtl]["bits"][0]]:
                if c in nets:
                    b = nets[c]["bits"][0]; used = c
                    break
        if b is None and rtl in syn:
            sb = syn[rtl]["bits"][0]
            for cn, c in syncells.items():
                for p, d in c.get("port_directions", {}).items():
                    if d == "output" and sb in c["connections"].get(p, []) and cn in cells:
                        k = c["connections"][p].index(sb)
                        b = cells[cn]["connections"][p][k]; used = "driver cell %s.%s" % (cn, p)
                        break
                if b is not None:
                    break
        if b is None:
            sys.exit("gen_bp_force: no net for any of %s in %s" % (names, rj))
        if b not in drv:
            sys.exit("gen_bp_force: net %s has no placed driver" % used)
        bel, port = drv[b]
        pin = bel + "/" + port
        if pin not in by_pin:
            sys.exit("gen_bp_force: %s -> %s not in %s" % (used, pin, nmap))
        return "tb_ps.dut." + by_pin[pin], pin + " (as " + used + ")"

    # the kernel's output acknowledge: the ONE LUT that reads both bench_o_ack and ctrl_o_ack (gen_bench.py's o_ack_pl
    # mux) and drives only kernel cells (bridge_i.udut.*). nextpnr keeps one name per net, so the net may carry the
    # kernel's own name (fold64 s2: bridge_i.udut.n126_ack) rather than bridge_i.o_ack_pl.
    # a void kernel's o_ack_pl is also the bench completion join's acknowledge (gen_bench.py void_completion_lines):
    # it reaches the kernel's control-result senders and the bench's end_hold link, both on the kernel's side of the
    # FSM's synchronisers
    KERNEL_SIDE = ("bridge_i.udut.", "bridge_i.uend_hold.", "bridge_i.ucomplete.")

    # a bench wire that nextpnr may have renamed: the D input of the synchroniser flop that samples it
    def sampled(names, q):
        if any(c in nets and len(nets[c]["bits"]) == 1 for c in names) or q not in nets:
            return wire(names)
        qb = nets[q]["bits"][0]
        ff = [c for c in cells.values() if qb in c["connections"].get("Q", [])]
        if len(ff) != 1 or "D" not in ff[0]["connections"]:
            return wire(names)
        b = ff[0]["connections"]["D"][0]
        bel, port = drv[b]
        pin = bel + "/" + port
        nm = [k for k, v in nets.items() if v["bits"] == [b]]
        return "tb_ps.dut." + by_pin[pin], pin + " (as the D of %s's flop, net %s)" % (q, nm[0] if nm else "?")

    def ack_net():
        need = [nets[x]["bits"][0] for x in ("bridge_i.bench_o_ack", "bridge_i.ctrl_o_ack") if x in nets]
        if len(need) < 2:
            return wire(["bridge_i.o_ack_pl"])
        found = []
        for cn, cv in cells.items():
            ins = [b for p, bb in cv["connections"].items() if cv["port_directions"][p] == "input" for b in bb]
            if not all(b in ins for b in need):
                continue
            for p, bb in cv["connections"].items():
                if cv["port_directions"][p] != "output":
                    continue
                for o in bb:
                    sinks = [c2 for c2, v2 in cells.items() for p2, b2 in v2["connections"].items()
                             if v2["port_directions"][p2] == "input" and o in b2]
                    if sinks and all(c2.startswith(KERNEL_SIDE) for c2 in sinks):
                        found.append((cn, p, o))
        if len(found) != 1:
            sys.exit("gen_bp_force: %d LUTs read bench_o_ack and ctrl_o_ack and drive only kernel-side cells (need 1): %s" % (len(found), found))
        cn, p, o = found[0]
        bel, port = drv[o]
        pin = bel + "/" + port
        if pin not in by_pin:
            sys.exit("gen_bp_force: ack %s -> %s not in %s" % (cn, pin, nmap))
        nm = [k for k, v in nets.items() if v["bits"] == [o]]
        return "tb_ps.dut." + by_pin[pin], pin + " (as the output of %s, net %s)" % (cn, nm[0] if nm else "?")

    # the bench's start request: gen_bench.py's req_core flop (i_req_pl). nextpnr may give its Q another name (on all six
    # routes checked, bridge_i.p_end_req); its D keeps yosys's next-state name $0\req_core
    def req_core():
        dnets = {v["bits"][0] for k, v in nets.items() if "\\req_core" in k and len(v["bits"]) == 1}
        ff = [(cn, c) for cn, c in cells.items() if c["connections"].get("D", [None])[0] in dnets and "Q" in c["connections"]]
        if len(ff) != 1:
            sys.exit("gen_bp_force: %d flops load req_core's next state (need 1)" % len(ff))
        b = ff[0][1]["connections"]["Q"][0]
        bel, port = drv[b]
        pin = bel + "/" + port
        nm = [k for k, v in nets.items() if v["bits"] == [b]]
        return "tb_ps.dut." + by_pin[pin], pin + " (as the Q of req_core's flop %s, net %s)" % (ff[0][0], nm[0] if nm else "?")

    sig = {"o_ack_pl": ack_net(),
           "i_req_pl": req_core(),
           "o_req_pl": sampled(["core_o_req", "bridge_i.o_req_pl"], "bridge_i.sync_o_req[0]"),
           "i_ack_pl": sampled(["core_i_ack", "bridge_i.i_ack_pl"], "bridge_i.sync_i_ack[0]"),
           "bench_busy": wire(["bridge_i.bench_busy"]),
           "set_req": wire(["bridge_i.bench_set_req"])}
    import os as _os
    extra = []
    for nm in [x for x in _os.environ.get("BP_TRACE_NETS", "").split(",") if x]:
        if nm in nets:
            b = nets[nm]["bits"][0]
        elif nm in cells:
            b = [bb[0] for p, bb in cells[nm]["connections"].items() if cells[nm]["port_directions"][p] == "output"][0]
        else:
            sys.exit("gen_bp_force: BP_TRACE_NETS: no net or cell %s" % nm)
        bel, port = drv[b]
        extra.append(("x%d" % len(extra), "tb_ps.dut." + by_pin[bel + "/" + port], nm))
    tr = [("oack", "o_ack_pl"), ("oreq", "o_req_pl"), ("iack", "i_ack_pl")] + [(k, k) for k, _, _ in extra]
    L = ["// GENERATED by research/tools/bp/gen_bp_force.py for one route -- do not check in."]
    L += ["// %s = %s" % (k, p) for k, (_, p) in sig.items()]
    L += ["`timescale 1ps/1ps", "module bp_force;"]
    L += ["    wire %s = %s;" % (k, w) for k, (w, _) in sig.items()]
    L += ["    wire %s = %s;   // traced: %s" % (k, w, nm) for k, w, nm in extra]
    L += ["""    reg held = 1'b0, armed = 1'b0;
    integer nheld = 0, nrel = 0, nwait = 0, nlate = 0;
    time hold_ps, t_rel;
    initial begin hold_ps = 4000000; if ($value$plusargs("BP_HOLD=%%d", hold_ps)) ; $display("BPFORCE on: hold %%0d ps (+BP_REL=0 from the force, 1 from the next request, 2 from the next accept)", hold_ps); end
    integer off = 0, nra = 0;   // +BP_OFF=1: no forcing; only the request -> acknowledge times (BPRA, first 40 calls)
    time t_or = 0;
    initial if ($value$plusargs("BP_OFF=%%d", off)) ;
    always @(posedge o_req_pl) t_or = $time;
    always @(posedge o_ack_pl) begin nra = nra + 1; if (nra <= 40) $display("BPRA n=%%0d t=%%0t oreq_to_oack=%%0d", nra, $time, $time - t_or); end
    always @(posedge o_ack_pl) if (!held && !off) begin
        force %(ack)s = 1'b1; held = 1'b1; nheld = nheld + 1;
    end
    integer relmode = 0;  // +BP_REL=0: BP_HOLD after the force began (default); 1: after the next request; 2: after the next accept
    initial if ($value$plusargs("BP_REL=%%d", relmode)) ;
    event do_rel;
    always @(posedge held) if (relmode == 0) begin #(hold_ps); -> do_rel; end
    always @(posedge i_req_pl) if (held && relmode == 1) begin #(hold_ps); -> do_rel; end
    always @(posedge i_ack_pl) if (held && relmode == 2) begin #(hold_ps); -> do_rel; end
    always @(do_rel) if (held) begin
        release %(ack)s; held = 1'b0; nrel = nrel + 1; t_rel = $time; armed = 1'b1;
        if (o_req_pl === 1'b1) begin
            if (nrel <= 20 || nrel %% 100 == 0) $display("BPREL n=%%0d t=%%0t wait=-1", nrel, $time);
            armed = 1'b0;
        end
    end
    always @(posedge o_req_pl) if (armed) begin
        armed = 1'b0;
        if ($time - t_rel <= 20000) nwait = nwait + 1; else nlate = nlate + 1;
        if (nrel <= 20 || nrel %% 100 == 0) $display("BPREL n=%%0d t=%%0t wait=%%0d", nrel, t_rel, $time - t_rel);
    end
    integer ntr = 0;   // +BP_TRACE=N: every edge of the traced nets from the N-th hold to BP_TRACE_PS (default 200 ns) after the N-th release
    time t_end = 0, trace_ps = 200000;
    initial if ($value$plusargs("BP_TRACE=%%d", ntr)) ;
    initial if ($value$plusargs("BP_TRACE_PS=%%d", trace_ps)) ;
    always @(%(trev)s) if (ntr > 0 && ((held && nheld == ntr) || (nrel == ntr && $time - t_rel < trace_ps)))
        $display("BPT t=%%0t %(trfmt)s held=%%b", $time, %(trargs)s, held);
    // A BENCH limit, not the kernel's: gen_bench.py's FSM issues the next call (S_ISSUE: a one-clock bench_set_req) a
    // fixed run_gap after the output's return to zero, without waiting for i_ack to fall; req_core's asynchronous clear
    // (req_clr = i_ack_pl) then drops the request, and the FSM waits for an i_ack rise that never comes (HANG). It can
    // only happen to a kernel whose input acknowledge returns to zero after its output's (fill: its start fork waits on
    // the memory controller's start link, whose acknowledge is the end join's), and only under a hold. Counted as lost.
    // +BP_REISSUE=1 (default): stand in for a bench that waits -- once i_ack has fallen, req_core is forced high until the
    // kernel acknowledges, then released (the flop's own value is 0 by then). The FSM is in S_WAIT_ACK, waiting for that
    // i_ack rise, and goes on as usual. Stimulus only, in the GLS only. +BP_REISSUE=0: leave the request dropped (HANG).
    integer nlost = 0, nreis = 0, reissue = 1;
    reg sr_iack = 1'b0, lostpend = 1'b0;
    initial if ($value$plusargs("BP_REISSUE=%%d", reissue)) ;
    always @(posedge set_req) sr_iack = (i_ack_pl === 1'b1);
    always @(negedge set_req) if (sr_iack && i_ack_pl === 1'b1) begin nlost = nlost + 1; lostpend = 1'b1;
        if (nlost <= 20) $display("BPLOST n=%%0d t=%%0t held=%%b: the bench requested the next call while i_ack was high; req_core is held clear, the request is dropped (a bench limit)", nlost, $time, held); end
    always @(negedge i_ack_pl) if (lostpend && reissue) begin
        lostpend = 1'b0; #1000;
        force %(ireq)s = 1'b1; nreis = nreis + 1;
        @(posedge i_ack_pl) release %(ireq)s;
    end
    integer nb = 0;
    always @(negedge bench_busy) begin nb = nb + 1;
        $display("BPSUMMARY batch=%%0d held=%%0d released=%%0d waited=%%0d late=%%0d lost=%%0d reissued=%%0d hold_ps=%%0d", nb, nheld, nrel, nwait, nlate, nlost, nreis, hold_ps); end
endmodule""" % {"ack": sig["o_ack_pl"][0], "ireq": sig["i_req_pl"][0], "trev": " or ".join(v for _, v in tr),
               "trfmt": " ".join("%s=%%b" % k for k, _ in tr), "trargs": ", ".join(v for _, v in tr)}]
    open(out, "w").write("\n".join(L) + "\n")


if __name__ == "__main__":
    main()
