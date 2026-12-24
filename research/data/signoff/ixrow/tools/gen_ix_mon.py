#!/usr/bin/env python3
"""gen_ix_mon.py ROUTED_JSON NETS_MAP OUT.v  (a PS_MON_GEN for cells/gls/ps/build_ps.sh; run in the GLS work dir)

A rule-I capture monitor on ONE bd_link's latch: the data at each latch LUT's D pins against the enable at that LUT's
EN pin -- both taken at the LUT INPUT (the ICBUF outputs gen.py makes, so the routed wire into the latch counts) -- and
a "late arrival" check: a D pin that changes after its EN fell and before any upstream stage's controller rises again
(the window in which the current token's data must already be still: every upstream latch closed before this one could
close, by the four-phase order up-falls -> this-request-falls -> this-node-falls).

Env: IXMON_LINK   the link instance (e.g. bridge_i.udut.ulink_n73_folink): latches <LINK>.lat.*, controller
                  <LINK>.ctl.u.u
     IXMON_UPS    comma list of upstream controller instances (the window end: any of their nodes rising)
Output lines (run.log):
  IXMON_CLOSE n=<k> lut=<site/bel> margin=<ps> t=<t>   per close (first 40, then every 500th): EN fall at the LUT pin
                                                       minus the last change of any of its D pins; a close before
                                                       any upstream controller rose (power-up) is counted as `inits`
  IXMON_LATE lut=.. pin=.. after=<ps> t=<t>            a D change after the close, before the window end (first 40)
  IXMON_SUM closes=<n> min_margin=<ps> min_lut=.. late=<n> max_late=<ps> ends=<n>   at $finish / every 2000 closes
Exits non-zero (no file) if any pin cannot be found: a monitor that is not wired must not pass.
"""
import json, os, re, sys


def main():
    rj, nmap, out = sys.argv[1:4]
    link = os.environ["IXMON_LINK"]
    ups = [u for u in os.environ.get("IXMON_UPS", "").split(",") if u]
    m = list(json.load(open(rj))["modules"].values())[0]
    cells = m["cells"]
    rx_lat = re.compile(re.escape(link) + r"\.lat\.(?:pair\[\d+\]|odd)\.u(?:\$LUT[56])?$")
    bel = {n: c["attributes"].get("NEXTPNR_BEL") for n, c in cells.items()}
    lat_bels = sorted({bel[n] for n in cells if rx_lat.search(n) and bel[n]})
    if not lat_bels:
        sys.exit("gen_ix_mon: no placed latch cell for %s" % link)

    def outpins(inst_rx):
        pins = set()
        for n, c in cells.items():
            if re.search(inst_rx, n) and bel[n]:
                for p, d in c.get("port_directions", {}).items():
                    if d == "output" and c["connections"].get(p):
                        pins.add(bel[n] + "/" + p)
        return pins
    ctl_rx = "^" + re.escape(link + ".ctl.u.u") + r"(\$LUT[56])?$"
    ctl_out = outpins(ctl_rx)
    if not ctl_out:
        sys.exit("gen_ix_mon: no placed controller %s" % (link + ".ctl.u.u"))
    up_out = {}
    for u in ups:
        p = outpins("^" + re.escape(u) + r"(\$LUT[56])?$")
        if not p:
            sys.exit("gen_ix_mon: no placed upstream controller %s" % u)
        q = {x for x in p if x.endswith("/O6")}       # a bd_c2n_split controller: O6 is q (O5, h, is its own hold loop)
        up_out[u] = q or p
    # a latch pair sits in one LUT6_2 (<L>6LUT and <L>5LUT share the physical pins A1-A6); the decoded netlist has a
    # cell (and an ICBUF per pin) for each half: key by site + letter + half, each half its own latch
    lat_sites = {b.split("/")[0] + "/" + b.split("/")[1][0] for b in lat_bels}
    by = {}
    for ln in open("names.map"):
        f = ln.split()
        if len(f) != 5 or f[1] != "INTERCONNECT":
            continue
        ic, src, dst = f[0], f[2], f[4]
        mm = re.match(r"^(\S+)/([A-H])([56])LUT/A([1-6])$", dst)
        if not mm or mm.group(1) + "/" + mm.group(2) not in lat_sites:
            continue
        k = mm.group(1) + "/" + mm.group(2) + mm.group(3)
        by.setdefault(k, {"EN": [], "D": [], "FB": [], "C": []})
        w = "w%d" % int(ic.split("_")[1])
        own_out = {mm.group(1) + "/" + mm.group(2) + x for x in ("6LUT/O6", "5LUT/O5")}
        if src in ctl_out:
            by[k]["EN"].append((w, dst))
        elif src in own_out:
            by[k]["FB"].append((w, dst))
        elif src.startswith("$VCC") or src.startswith("$GND"):
            by[k]["C"].append((w, dst))
        else:
            by[k]["D"].append((w, dst, src))
    nets = {}
    for ln in open(nmap):
        if ln.startswith("#"):
            continue
        w, _, n = ln.strip().partition(" ")
        nets.setdefault(n, w)
    up_w = []
    for u, ps in up_out.items():
        for p in sorted(ps):
            if p not in nets:
                sys.exit("gen_ix_mon: upstream %s pin %s not in %s" % (u, p, nmap))
            up_w.append((nets[p], u, p))
    lat_keys = sorted(by)
    missing = {b for b in lat_bels if b.split("/")[0] + "/" + b.split("/")[1][:2] not in by}
    if missing:
        sys.exit("gen_ix_mon: latch BEL(s) with no pin in names.map: %s" % sorted(missing)[:4])
    for k, v in by.items():
        if len(v["EN"]) != 1 or not v["D"]:
            sys.exit("gen_ix_mon: latch LUT %s: %d EN pin(s), %d D pin(s) (%s)" % (k, len(v["EN"]), len(v["D"]), v))
    H = "tb_ps.dut."
    L = ["// GENERATED by gen_ix_mon.py for one route (link %s) -- do not check in." % link,
         "`timescale 1ps/1ps", "module ix_mon;",
         "    integer closes = 0, late = 0, ends = 0, max_late = 0, min_margin = 2147483647, nprint = 0, inits = 0;",
         "    reg [255:0] min_lut;",
         "    time t_end = 0;"]
    # window end: any upstream controller output rising
    L.append("    wire up_any_rise_dummy;")
    for i, (w, u, p) in enumerate(up_w):
        L += ["    always @(posedge %s%s) begin t_end = $time; ends = ends + 1; end   // %s %s" % (H, w, u, p)]
    for j, k in enumerate(lat_keys):
        en, endst = by[k]["EN"][0]
        ds = by[k]["D"]
        L += ["    // %s: EN %s <- ctl; D %s" % (k, endst, ", ".join("%s<-%s" % (d[1].rsplit('/', 1)[1], d[2]) for d in ds)),
              "    time td_%d = 0, tc_%d = 0; reg armed_%d = 0;" % (j, j, j),
              "    always @(negedge %s%s) if (ends == 0) inits = inits + 1; else begin   // ends == 0: power-up, no token yet" % (H, en),
              "        tc_%d = $time; armed_%d = 1; closes = closes + 1;" % (j, j),
              "        if ($time - td_%d < min_margin) begin min_margin = $time - td_%d; min_lut = \"%s\"; end" % (j, j, k),
              "        if (closes <= 40 || closes %% 500 == 0) $display(\"IXMON_CLOSE n=%%0d lut=%s margin=%%0d t=%%0t\", closes, $time - td_%d, $time);" % (k, j),
              "        if (closes % 2000 == 0) $display(\"IXMON_SUM closes=%0d min_margin=%0d min_lut=%0s late=%0d max_late=%0d ends=%0d\", closes, min_margin, min_lut, late, max_late, ends);",
              "    end",
              "    always @(posedge %s%s) armed_%d = 0;" % (H, en, j)]
        for d in ds:
            L += ["    always @(%s%s) begin" % (H, d[0]),
                  "        td_%d = $time;" % j,
                  "        if (armed_%d && t_end < tc_%d) begin late = late + 1;" % (j, j),
                  "            if ($time - tc_%d > max_late) max_late = $time - tc_%d;" % (j, j),
                  "            if (late <= 40) $display(\"IXMON_LATE lut=%s pin=%s after=%%0d t=%%0t\", $time - tc_%d, $time); end" % (k, d[1].rsplit('/', 1)[1], j),
                  "    end"]
    L += ["    always #1000000 $display(\"IXMON_SUM closes=%0d min_margin=%0d min_lut=%0s late=%0d max_late=%0d ends=%0d inits=%0d t=%0t\", closes, min_margin, min_lut, late, max_late, ends, inits, $time);",
          "endmodule"]
    open(out, "w").write("\n".join(L) + "\n")
    print("ix monitor: %s, %d latch LUT(s), %d D pins, %d upstream pins -> %s" % (
        link, len(lat_keys), sum(len(v["D"]) for v in by.values()), len(up_w), out))


if __name__ == "__main__":
    main()
