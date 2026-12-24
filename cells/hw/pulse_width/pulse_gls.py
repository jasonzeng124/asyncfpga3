#!/usr/bin/env python3
"""Event GLS of pulse_top on the netlist decoded from the bitstream, under the flow's TRANSPORT wire model and under
the INERTIAL one, at one point of the delay band.

    python3 cells/hw/pulse_width/pulse_gls.py FIDDIR WORK X YC [GROUPS]

FIDDIR: fasm2net.py --bit output (fasm_routed.json, fasm.sdf = prjxray delays re-keyed onto the decoded netlist).
X: GLS_SDF_BAND (LUT + wire + site pips), YC: the CARRY4 IOPATH band (GLS_SDF_BAND_CELL CARRY4=YC).
GLS_MODEL=fid (per-pin transport LUT / CARRY4 arcs, the flop's assumed clock minimum pulse width) in both builds;
the two builds differ ONLY in the routed wires (prims.v ICBUF):
  transport  iverilog -DGLS_TRANSPORT_IC -DGLS_FID   (the flow's model: every pulse passes a wire)
  inertial   iverilog -DGLS_FID                      (ICBUF a specify path: a pulse shorter than the wire is dropped)
For each group: park, RA (ring through arm A), park, RB, park, PULSE (NL launch edges TL ps apart; the launch net
ldiv[6] is forced, the rest of the design runs as routed), NEG (the same edges, generator off).  The JTAG hold
register is forced (BSCAN is prims.v's passive stub).  Writes WORK/gls_<model>.tsv:
  model g b phase  ring_ps n_ring  nl  n_go_r w_go_r n_go_f w_go_f  n_du w_du_min w_du_max  tq_toggles
"""
import os
import pathlib
import subprocess
import sys

HERE = pathlib.Path(__file__).resolve().parent
GLS = HERE.parent.parent / "gls"
B, G = 8, 16


def main():
    fid, work, x, yc = pathlib.Path(sys.argv[1]).resolve(), pathlib.Path(sys.argv[2]).resolve(), sys.argv[3], sys.argv[4]
    groups = [int(v) for v in sys.argv[5].split(",")] if len(sys.argv) > 5 else list(range(G))
    work.mkdir(parents=True, exist_ok=True)
    env = dict(os.environ)
    for k in ("GLS_SDF_BAND_INST", "GLS_SCATTER", "GLS_SCATTER_REGION", "GLS_DELAY_SCALE"):
        env.pop(k, None)
    env.update(GLS_WORK=str(work), GLS_MODEL="fid", GLS_SDF_FIELD="band", GLS_SDF_BAND=x,
               GLS_SDF_BAND_CELL="CARRY4=%s,SELMUX2_1=%s" % (yc, yc))
    if not (work / "netlist_baked.v").exists():
        subprocess.run(["cp", str(fid / "fasm_routed.json"), str(work / "routed.json")], check=True)
        subprocess.run(["cp", str(fid / "fasm.sdf"), str(work / "routed.sdf")], check=True)
        r = subprocess.run([sys.executable, str(GLS / "gen.py")], cwd=work, env=env, capture_output=True, text=True)
        (work / "gen.log").write_text(r.stdout + r.stderr)
        if r.returncode:
            print(r.stdout[-3000:], r.stderr[-3000:])
            sys.exit("gen.py failed")
    names = {}
    for ln in open(work / "nets.map"):
        if ln.startswith("#"):
            continue
        w, _, n = ln.strip().partition(" ")
        names.setdefault(n, w)


    # every alias of a net (routed.json netnames) -> the one name nets.map carries
    import json
    rj = json.load(open(work / "routed.json"))
    top = [m for m in rj["modules"].values() if len(m.get("cells", {})) > 100][0]
    bit_of = {}
    for n, v in top["netnames"].items():
        for i, bt in enumerate(v.get("bits", [])):
            bit_of[n if len(v["bits"]) == 1 else "%s[%d]" % (n, i)] = bt
    wire_of_bit = {}
    for n, w in names.items():
        if n in bit_of:
            wire_of_bit.setdefault(bit_of[n], w)

    # the decoded netlist keeps one name per net, so the generator output and the T-FF clock are found by the
    # cells: the output of the cell named ...ug (the generator LUT), the CK pin of the cell named ...tff
    import re
    # (the decoded netlist names its cells by BEL; nextpnr's routed JSON gives each design cell's BEL)
    orig = json.load(open(fid.parent / "pulse_top_routed.json"))
    otop = [m for m in orig["modules"].values() if len(m.get("cells", {})) > 100][0]
    pins = {}
    for cn, oc in otop["cells"].items():
        m = re.match(r"grp\[(\d+)\]\.c\[(\d+)\]\..*\b(ug|tff)$", cn)
        if not m:
            continue
        g_, b_, what = int(m.group(1)), int(m.group(2)), m.group(3)
        c = top["cells"].get(oc["attributes"]["NEXTPNR_BEL"])
        if c is None:
            sys.exit("pulse_gls: %s's BEL %s is not in the decoded netlist" % (cn, oc["attributes"]["NEXTPNR_BEL"]))
        dirs, con = c.get("port_directions", {}), c.get("connections", {})
        if what == "ug":
            outs = [con[p][0] for p in con if dirs.get(p) == "output" and con[p] and isinstance(con[p][0], int)
                    and con[p][0] in wire_of_bit]
            pins[(g_, b_, "g_o")] = outs
        else:
            ck = [con[p][0] for p in con if p in ("CK", "C", "CLK") and con[p]]
            pins[(g_, b_, "dut_o")] = ck

    odrv = {}
    for cn, oc in otop["cells"].items():
        for p, bits in oc.get("connections", {}).items():
            if oc.get("port_directions", {}).get(p) == "output":
                for bt in bits:
                    if isinstance(bt, int):
                        odrv[bt] = (oc["attributes"].get("NEXTPNR_BEL"), p)
    obit = {}
    for n, v in otop["netnames"].items():
        for i, bt in enumerate(v.get("bits", [])):
            obit[n if len(v["bits"]) == 1 else "%s[%d]" % (n, i)] = bt

    def net(n):
        if n in names:
            return "dut." + names[n]
        bel, port = odrv.get(obit.get(n), (None, None))
        c = top["cells"].get(bel) if bel else None
        if c is None or port not in c.get("connections", {}) or c["connections"][port][0] not in wire_of_bit:
            sys.exit("pulse_gls: no net %r (driver %s/%s)" % (n, bel, port))
        return "dut." + wire_of_bit[c["connections"][port][0]]

    def cell_net(g, b, leaf):
        got = pins.get((g, b, leaf), [])
        if len(got) != 1:
            sys.exit("pulse_gls: %d candidate nets for %s of cell %d,%d" % (len(got), leaf, g, b))
        return "dut." + wire_of_bit[got[0]]

    K = G * B
    go = [cell_net(k // B, k % B, "g_o") for k in range(K)]
    du = [cell_net(k // B, k % B, "dut_o") for k in range(K)]
    tq = [net("cell_tq[%d]" % k) for k in range(K)]
    rt = [net("cell_ret[%d]" % k) for k in range(K)]
    hold = {i: net("hold[%d]" % i) for i in range(5, 13)}     # clear, group, mode, enable (addr / run unused here)
    launch = net("launch")                                    # = ldiv[6]

    def cat(lst):
        return "{" + ", ".join(reversed(lst)) + "}"

    tb = ["`timescale 1ps/1ps", "module tb_pulse;", "    top dut ();",
          "    wire [%d:0] go = %s;" % (K - 1, cat(go)),
          "    wire [%d:0] du = %s;" % (K - 1, cat(du)),
          "    wire [%d:0] tq = %s;" % (K - 1, cat(tq)),
          "    wire [%d:0] rt = %s;" % (K - 1, cat(rt)),
          "    reg [12:0] hv; reg lv;"]
    for i in sorted(hold):
        # (iverilog evaluates a force's RHS expression once; a force to a whole net follows it)
        tb.append("    wire hb%d = hv[%d];" % (i, i))
        tb.append("    initial force %s = hb%d;" % (hold[i], i))
    tb.append("    initial force %s = lv;" % launch)
    tb.append(r'''
    integer grp, nl, tl, tring, k, b, e, model;
    reg pol;                    // polarity of the last launch edge (1 = rising)
    reg counting, ringing;
    integer n_go_r [0:127]; integer s_go_r [0:127]; integer n_go_f [0:127]; integer s_go_f [0:127];
    integer n_du [0:127]; integer du_min [0:127]; integer du_max [0:127]; integer n_tq [0:127];
    integer n_rt [0:127]; time t0 [0:127]; time t1 [0:127];
    time tr_go [0:127]; time tr_du [0:127];
    reg [8*8-1:0] mname;

    task clear_stats; begin
        for (k = 0; k < 128; k = k + 1) begin
            n_go_r[k] = 0; s_go_r[k] = 0; n_go_f[k] = 0; s_go_f[k] = 0; n_du[k] = 0;
            du_min[k] = 1000000; du_max[k] = 0; n_tq[k] = 0; n_rt[k] = 0; t0[k] = 0; t1[k] = 0;
        end
    end endtask

    task park; begin
        counting = 0; ringing = 0;
        hv = {1'b0, hv[11:10], grp[3:0], 6'b0};
        #60000;
    end endtask

    task setmode(input [1:0] m); begin
        hv = {1'b0, m, grp[3:0], 6'b0};
        #20000;
        hv = {1'b1, m, grp[3:0], 6'b0};
    end endtask

    task report(input [8*8-1:0] phase); begin
        for (b = 0; b < 8; b = b + 1) begin
            k = grp * 8 + b;
            $display("ROW %0s %0d %0d %0s %0d %0d %0d %0d %0d %0d %0d %0d %0d %0d %0d", mname, grp, b, phase,
                (n_rt[k] > 1) ? (t1[k] - t0[k]) / (n_rt[k] - 1) : -1, n_rt[k], nl,
                n_go_r[k], (n_go_r[k] > 0) ? s_go_r[k] / n_go_r[k] : -1,
                n_go_f[k], (n_go_f[k] > 0) ? s_go_f[k] / n_go_f[k] : -1,
                n_du[k], (n_du[k] > 0) ? du_min[k] : -1, (n_du[k] > 0) ? du_max[k] : -1, n_tq[k]);
        end
    end endtask

    initial begin
        grp = 0; nl = 20; tl = 150000; tring = 800;
        if ($value$plusargs("GRP=%d", grp)) ;
        if ($value$plusargs("NL=%d", nl)) ;
        if ($value$plusargs("TL=%d", tl)) ;
        if ($value$plusargs("TRING=%d", tring)) ;
`ifdef GLS_TRANSPORT_IC
        mname = "transp";
`else
        mname = "inertl";
`endif
        lv = 0; pol = 0; counting = 0; ringing = 0;
        hv = {1'b0, 2'b00, grp[3:0], 6'b0};
        clear_stats;
        #100000;
        // RA, RB: ring through one arm; period of the return node after 150 ns
        clear_stats; setmode(2'b00); #150000; ringing = 1; #(tring * 1000); report("RA"); park;
        clear_stats; setmode(2'b01); #150000; ringing = 1; #(tring * 1000); report("RB"); park;
        // PULSE: nl launch edges
        setmode(2'b10); #100000; clear_stats; counting = 1;
        for (e = 0; e < nl; e = e + 1) begin lv = ~lv; pol = lv; #(tl); end
        report("PULSE");
        // NEG: the same edges, the generator's function is 0
        counting = 0; hv = {1'b1, 2'b11, grp[3:0], 6'b0}; #100000; clear_stats; counting = 1;
        for (e = 0; e < nl; e = e + 1) begin lv = ~lv; pol = lv; #(tl); end
        report("NEG");
        $finish;
    end

    genvar gk;
    generate for (gk = 0; gk < 128; gk = gk + 1) begin : mon
        always @(posedge go[gk]) tr_go[gk] = $time;
        always @(negedge go[gk]) if (counting && tr_go[gk] > 0) begin
            if (pol) begin n_go_r[gk] = n_go_r[gk] + 1; s_go_r[gk] = s_go_r[gk] + ($time - tr_go[gk]); end
            else     begin n_go_f[gk] = n_go_f[gk] + 1; s_go_f[gk] = s_go_f[gk] + ($time - tr_go[gk]); end
        end
        always @(posedge du[gk]) tr_du[gk] = $time;
        always @(negedge du[gk]) if (counting && tr_du[gk] > 0) begin
            n_du[gk] = n_du[gk] + 1;
            if ($time - tr_du[gk] < du_min[gk]) du_min[gk] = $time - tr_du[gk];
            if ($time - tr_du[gk] > du_max[gk]) du_max[gk] = $time - tr_du[gk];
        end
        always @(tq[gk]) if (counting && (tq[gk] === 1'b0 || tq[gk] === 1'b1)) n_tq[gk] = n_tq[gk] + 1;
        always @(posedge rt[gk]) if (ringing) begin
            if (n_rt[gk] == 0) t0[gk] = $time;
            t1[gk] = $time;
            n_rt[gk] = n_rt[gk] + 1;
        end
    end endgenerate
endmodule
''')
    (work / "tb_pulse.v").write_text("\n".join(tb))
    builds = {"transp": ["-DGLS_TRANSPORT_IC", "-DGLS_FID"], "inertl": ["-DGLS_FID"]}
    for m, defs in builds.items():
        vvp = work / ("pulse_%s.vvp" % m)
        if not vvp.exists():
            r = subprocess.run(["iverilog", "-gspecify", *defs, "-I%s" % GLS, "-I.", "-o", str(vvp),
                                "tb_pulse.v", "netlist_baked.v", str(GLS / "prims.v")],
                               cwd=work, capture_output=True, text=True)
            if r.returncode:
                print(r.stdout[-3000:], r.stderr[-3000:])
                sys.exit("iverilog failed (%s)" % m)
    jobs = int(os.environ.get("JOBS", "3"))
    procs, logs = [], {}
    todo = [(m, g) for g in groups for m in builds]
    while todo or procs:
        while todo and len(procs) < jobs:
            m, g = todo.pop(0)
            lf = work / ("run_%s_g%02d.log" % (m, g))
            fh = open(lf, "w")
            p = subprocess.Popen(["vvp", "-n", str(work / ("pulse_%s.vvp" % m)), "+GRP=%d" % g],
                                 cwd=work, stdout=fh, stderr=subprocess.STDOUT)
            procs.append((p, fh, m, g, lf))
        for it in list(procs):
            if it[0].poll() is not None:
                it[1].close()
                procs.remove(it)
                logs[(it[2], it[3])] = it[4]
        if procs:
            import time
            time.sleep(0.5)
    for m in builds:
        with open(work / ("gls_%s.tsv" % m), "w") as f:
            f.write("model\tg\tb\tphase\tring_ps\tn_ring\tnl\tn_go_r\tw_go_r\tn_go_f\tw_go_f\tn_du\tw_du_min\tw_du_max"
                    "\ttq_toggles\n")
            for g in groups:
                txt = open(logs[(m, g)]).read()
                rows = [ln.split()[1:] for ln in txt.splitlines() if ln.startswith("ROW ")]
                if len(rows) != 4 * B:
                    print("model %s group %d: %d rows (want %d); log %s" % (m, g, len(rows), 4 * B, logs[(m, g)]))
                for r_ in rows:
                    f.write("\t".join(r_) + "\n")
    print("pulse_gls: wrote %s" % ", ".join(str(work / ("gls_%s.tsv" % m)) for m in builds))


if __name__ == "__main__":
    main()
