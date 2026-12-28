#!/usr/bin/env python3
"""gen_stage_mon.py -- the bundling margin at the FIRST stage of EVERY storage instance of a kernel (every bd_link, and
stage 0 of every bd_pipe), measured at the pins where the bits land, on the gate-level netlist of one bench route.

    STAGEMON=1 research/tools/regionmon/regionmon.sh ...   (or PS_MON_GEN=<this> research/tools/eventgraph/bench_gate.sh ...)
    cells/gls/ps/build_ps.sh runs it as `gen_stage_mon.py ROUTED_JSON nets.map OUT.v` in the GLS work dir, after gen.py
    (names.map and netlist_baked.v are read from there).

Why (audit T264, 2026-12-14): gen_region_mon.py watches only `ulink_<v>_folink` fed by `<r>_zdata[..]`, at the driver
pins.  A fused region's results also reach bd_pipe stage-0s and, through fork aliases, plain links (198 of the 422
region-fed stages of the flow v29 candidate's netlists), and a results-only gate passes a half-length region line.

The stage's cells are found by their routed-json names (`<inst>.` for a bd_link, `<inst>.one.u.` / `<inst>.many.stage[0].u.`
for a bd_pipe, from the kernel's *_kernel_bench.v) and their pins by nextpnr's X_ORIG_PORT_A<k> attributes, which say
which input of the original LUT a physical pin carries (cells/rtl/: bd_c2n_split I0 = req_in; bd_latch I1 = en, I0 =
d[i] and, in a pair, I3 = d[i+1], latched by the $LUT5 / $LUT6 half respectively).  So no net alias is needed (the
json drops `n7_u_data`-style aliases).  Each pin's wire in the GLS netlist is the private ICBUF output gen.py gives
that pin (names.map: BEL -> c_NNNNNN; netlist_baked.v: its .A<k>), checked against the json net's driver.

Per stage, it watches the request where it enters the controller LUT, each latched non-constant bit where it enters
its latch LUT, and that LUT's enable pin, and prints (ps):
  STAGEMON MIN <stage> <ps> <n> bit=<k>   a new least time the stage's data had been stable when the request rose
                                   (k: the bit that changed last, listed in the stage's `bits:` comment)
  STAGEMON LATE <stage> <ps> <n>   a data bit changed <ps> after the request rose, while it was high (first 5 per stage)
  STAGEMON ENMIN <stage> <ps> <n>  a new least time a latch LUT's bit had been stable when its enable rose
  STAGEMON OPEN <stage> <ps> <n>   a latch LUT's bit changed <ps> after its enable rose, while it was high (first 5)
  STAGEMON CLMIN <stage> <ps> <n>  a new least time a latch LUT's bit had been stable when its enable FELL (the latch
                                   closed): the latch's own setup condition, > 0 or the latch held a moving value
  STAGEMON HOLDMIN <stage> <ps> <n>  a new least time from a latch LUT's close to its bit's next change: its hold
(all to stagemon.log in the simulation's directory, never to stdout: see the module's comment) and, when a batch
ends (bench_busy falls), per stage:
  STAGEMON SUM <stage> <kind> rises=<n> min=<ps> late=<n> latemax=<ps> enmin=<ps> open=<n> openmax=<ps> clmin=<ps> holdmin=<ps>
LATE / OPEN are not faults by themselves: the library lets data trail its request into a transparent latch (a link's
request leads its own data by a latch arc by construction, cells/verify/skew.py's header), and the latch's condition is
CLMIN / HOLDMIN.  What LATE / OPEN at a stage measure is margin taken from the checks downstream of it (rule D / E
assume the data was stable when the latch opened).  The sender's half (data at the latch against its enable) is
checked by the sizer's corner audit for generated operators (research/tools/corner_audit.py CA_JOINAWARE=1, on by
default in size_step.sh / auto_size.sh: row A'j, at its bands 0.20 / 0.31, guard max(3 %, 50 ps)), not by tighten.py,
and not under bench_gate's worst corner's per-wire scatter (0.126).
Every change of a watched pin counts, a change to or from x included (the first token's data settling from x after
reset): conservative.  On collatz s1 at max this is the only difference from the audit's gen_linkmon.py (which counts
0 <-> 1 changes only): with its definition this monitor gives its MIN on all 14 stage-0s (n95 10827, n13 1849,
falseResult_5 2664; with x changes 9954 / 1673 / 2425, all at the first request rise).
<kind> is REGION when a latched bit is driven by a cell of a bdc_fused_* instance, else PLAIN.  Constant bits (GND /
VCC / unconnected) are left out; a stage with no live bit is listed in a comment (a token-only stage).  A stage whose
controller or latch pins cannot be resolved is an ERROR (exit 1), not an omission.
STAGEMON_CTRL=1 adds the negative controls, for every REGION stage and each region feeding it, as stages with kind
CTRL: the same data against the region's request taken BEFORE its line (`<r>.either`, at its driver) and HALFWAY along
it (the output of `<r>.udly.chain.g[N/2-1]`; none for a line of fewer than 2 elements).  `either` must show LATE
changes; `half` shows what a half-length line would leave (min and late), the audit's graded control.
"""
import glob, json, os, re, sys

PFX = "bridge_i.udut."
PAR = r"#\((?:[^()]|\([^()]*\))*\)"


def die(msg):
    sys.exit("gen_stage_mon: ERROR " + msg)


def main():
    rj, nmap, out = sys.argv[1:4]
    kv = glob.glob(os.path.join(os.path.dirname(os.path.abspath(rj)), "*_kernel_bench.v"))
    if len(kv) != 1:
        die("want exactly one *_kernel_bench.v beside %s, found %s" % (rj, kv))
    src = open(kv[0]).read()
    fused = set(re.findall(r"^\s*bdc_fused_\w+\s*" + PAR + r"\s*(\w+)\s*\(", src, re.M))
    stages = []
    for typ, ps, name in re.findall(r"^\s*(bd_link|bd_pipe)\s*(" + PAR + r")\s*(\w+)\s*\(", src, re.M):
        n = int((re.search(r"\.N\((\d+)\)", ps) or [0, "2"])[1]) if typ == "bd_pipe" else 1
        pre = PFX + name + "." + ("" if typ == "bd_link" else ("one.u." if n == 1 else "many.stage[0].u."))
        stages.append((name, typ, pre))
    if not stages:
        die("no bd_link / bd_pipe in %s" % kv[0])

    top = json.load(open(rj))["modules"]["top"]
    cells, nets = top["cells"], top["netnames"]
    drv = {}
    for cn, c in cells.items():
        for p, d in c.get("port_directions", {}).items():
            if d == "output":
                for b in c["connections"].get(p, []):
                    drv[b] = (cn, p)
    bel = lambda cn: cells[cn]["attributes"].get("NEXTPNR_BEL")

    def live(b):
        if isinstance(b, str) or b not in drv:
            return False
        d = drv[b][0]
        return not (d.startswith("$PACKER_") or cells[d]["type"] in ("GND", "VCC"))

    def orig(cn):
        r = {}
        for k, v in cells[cn]["attributes"].items():
            if k.startswith("X_ORIG_PORT_A"):
                for o in v.split():
                    r[o] = k[len("X_ORIG_PORT_"):]
        return r

    # the GLS netlist
    site2c = {}
    for line in open("names.map"):
        p = line.split()
        if len(p) == 2 and p[0].startswith("c_"):
            site2c[p[1]] = p[0]
    netv = open("netlist_baked.v").read()
    dec = {}
    for m in re.finditer(r"\b(c_\d+)\s*\(([^;]*)\);", netv):
        dec[m.group(1)] = dict(re.findall(r"\.(\w+)\(\s*([\w\[\]']+)\s*\)", m.group(2)))
    icin = dict((o, i) for i, o in re.findall(r"ICBUF\s*(?:" + PAR + r")?\s*ic_\d+\s*\(\s*\.I\((\w+)\),\s*\.O\((\w+)\)\s*\);", netv))
    by_pin = {}
    for line in open(nmap):
        if not line.startswith("#"):
            w, _, n_ = line.strip().partition(" ")
            by_pin.setdefault(n_, w)

    def out_wire(b):
        d = drv.get(b)
        return by_pin.get("%s/%s" % (bel(d[0]), d[1])) if d else None

    nchk = [0]

    def sink(cn, pin):
        """the GLS wire entering json cell cn's physical pin; its ICBUF must be fed by the json net's driver"""
        c = site2c.get(bel(cn))
        if c is None or pin not in dec.get(c, {}):
            die("%s: no decoded pin %s/%s" % (cn, bel(cn), pin))
        w = dec[c][pin]
        dw = out_wire(cells[cn]["connections"][pin][0])
        if dw is None or icin.get(w) != dw:
            die("%s pin %s: GLS wire %s is fed by %s, the json driver's wire is %s" % (cn, pin, w, icin.get(w), dw))
        nchk[0] += 1
        return w

    busy = out_wire((nets.get("bridge_i.bench_busy") or {"bits": [None]})["bits"][0])
    if busy is None:
        die("bridge_i.bench_busy has no driver wire")
    ctrl = os.environ.get("STAGEMON_CTRL") == "1"
    L = ["// GENERATED by research/tools/regionmon/gen_stage_mon.py for one route -- do not check in.",
         "`timescale 1ps/1ps", "module stage_mon;", "    wire bench_busy = tb_ps.dut.%s;" % busy,
         "    // its own file, not stdout: the bench writes BENCHMEM in pieces ($write), and a line printed between them",
         "    // splits the dump, so bench_gate reads the arrays as wrong (iir s1 v28, 2026-12-14: FAIL with, PASS without)",
         "    integer smfd; initial smfd = $fopen(\"stagemon.log\", \"w\");"]
    mons, tokens, nkind = [], [], {"REGION": 0, "PLAIN": 0}
    for name, typ, pre in stages:
        ctl = sorted(cn for cn in cells if cn.startswith(pre + "ctl.") and "I0" in orig(cn) and "O6" in cells[cn]["connections"])
        if not ctl:
            die("%s (%s): no controller LUT %sctl.*" % (name, typ, pre))
        ctl = ctl[0]
        rb = cells[ctl]["connections"][orig(ctl)["I0"]][0]
        cb = cells[ctl]["connections"]["O6"][0]
        if not live(rb):
            die("%s: request on %s is constant or undriven" % (name, ctl))
        lat = sorted(cn for cn in cells if cn.startswith(pre + "lat."))
        groups, dbits = [], []
        for cn in lat:
            op = orig(cn)
            if "I1" not in op or cells[cn]["connections"][op["I1"]] != [cb]:
                die("%s: latch LUT %s's enable pin is not the controller's output" % (name, cn))
            want = ["I3"] if (".pair[" in cn and cn.endswith("$LUT6")) else (
                ["I0"] if (".pair[" not in cn or cn.endswith("$LUT5")) else ["I0", "I3"])
            for o in want:
                if o not in op:
                    continue
                b = cells[cn]["connections"][op[o]]
                if b and live(b[0]):
                    groups.append((cn, sink(cn, op["I1"]), sink(cn, op[o]), b[0], op[o]))
                    dbits.append(b[0])
        if not groups:
            tokens.append(name)
            continue
        regs = sorted({drv[b][0][len(PFX):].split(".")[0] for b in dbits if drv[b][0].startswith(PFX)} & fused)
        kind = "REGION" if regs else "PLAIN"
        nkind[kind] += 1
        rw = sink(ctl, orig(ctl)["I0"])
        L.append("    // %s (%s %s%s): request at %s/%s, %d live bit(s) on %d latch LUT(s)" % (
            name, typ, kind, (" of " + ",".join(regs)) if regs else "", bel(ctl), orig(ctl)["I0"], len(dbits), len(groups)))
        mons.append((name, kind, rw, groups))
        if ctrl:
            for r_ in regs:
                ew = out_wire((nets.get(PFX + r_ + ".either") or {"bits": [None]})["bits"][0])
                ch = sorted((int(re.search(r"g\[(\d+)\]", cn).group(1)), cn) for cn in cells
                            if re.match(re.escape(PFX + r_ + ".udly.chain.g[") + r"\d+\]\.u$", cn))
                if ew is None:
                    die("control for %s: region %s has no either net" % (name, r_))
                mons.append(("CTRL_either_%s_%s" % (name, r_), "CTRL", ew, groups))
                if len(ch) < 2:     # a line of 0 / 1 element has no halfway point (v28 collatz s1's uselect10)
                    L.append("    // no half-line control for %s / %s: its line has %d element(s)" % (name, r_, len(ch)))
                    continue
                hw = out_wire(cells[ch[len(ch) // 2 - 1][1]]["connections"]["O6"][0])
                mons.append(("CTRL_half%d_%s_%s" % (len(ch) // 2, name, r_), "CTRL", hw, groups))
    if tokens:
        L.append("    // token-only stages (no live latched bit): %s" % " ".join(tokens))
    ends = []
    for i, (lk, kind, rw, groups) in enumerate(mons):
        v = "s%d" % i
        dws = [g[2] for g in groups]
        W = len(dws)
        L.append("    wire %s_r = tb_ps.dut.%s;" % (v, rw))
        L.append("    // %s bits: %s" % (lk, " ".join("%d=%s/%s" % (k, bel(g[0]), g[4]) for k, g in enumerate(groups))))
        L.append("    wire [%d:0] %s_d = {%s};" % (W - 1, v, ", ".join("tb_ps.dut." + w for w in reversed(dws))))
        L.append("    reg [%d:0] %s_p = {%d{1'bx}}; integer %s_lb = -1, %s_k;" % (W - 1, v, W, v, v))
        L.append("    realtime %s_td = 0, %s_tr = 0, %s_mn = 1.0e18, %s_bmn = 1.0e18, %s_ben = 1.0e18, %s_bom = 0, %s_blm = 0;" % ((v,) * 7))
        L.append("    realtime %s_cl = 1.0e18, %s_bcl = 1.0e18, %s_ho = 1.0e18, %s_bho = 1.0e18;" % ((v,) * 4))
        L.append("    integer %s_n = 0, %s_nl = 0, %s_bn = 0, %s_bl = 0, %s_bo = 0, %s_no = 0;" % ((v,) * 6))
        L.append("    always @(%s_d) begin %s_td = $realtime;" % (v, v))
        L.append("        for (%s_k = 0; %s_k < %d; %s_k = %s_k + 1) if (%s_d[%s_k] !== %s_p[%s_k]) %s_lb = %s_k; %s_p = %s_d;"
                 % (v, v, W, v, v, v, v, v, v, v, v, v, v))
        L.append("        if (%s_r === 1'b1 && %s_tr > 0) begin %s_nl = %s_nl + 1; %s_bl = %s_bl + 1;" % ((v,) * 6))
        L.append("            if ($realtime - %s_tr > %s_blm) %s_blm = $realtime - %s_tr;" % ((v,) * 4))
        L.append('            if (%s_nl <= 5) $fdisplay(smfd, "STAGEMON LATE %s %%0t %%0d bit=%%0d", $realtime - %s_tr, %s_n, %s_lb); end' % (v, lk, v, v, v))
        L.append("    end")
        L.append("    always @(posedge %s_r) begin %s_tr = $realtime;" % (v, v))
        L.append("        if (^%s_d !== 1'bx) begin %s_n = %s_n + 1; %s_bn = %s_bn + 1;" % ((v,) * 5))
        L.append("            if ($realtime - %s_td < %s_bmn) %s_bmn = $realtime - %s_td;" % ((v,) * 4))
        L.append("            if ($realtime - %s_td < %s_mn) begin %s_mn = $realtime - %s_td;" % ((v,) * 4))
        L.append('                $fdisplay(smfd, "STAGEMON MIN %s %%0t %%0d bit=%%0d", %s_mn, %s_n, %s_lb); end end' % (lk, v, v, v))
        L.append("    end")
        if kind != "CTRL":
            for gi, (cn, ew, dw, _b, _p) in enumerate(groups):
                g = "%s_g%d" % (v, gi)
                L.append("    wire %s_e = tb_ps.dut.%s, %s_d = tb_ps.dut.%s;   // %s" % (g, ew, g, dw, bel(cn)))
                L.append("    realtime %s_td = 0, %s_te = 0, %s_tc = 0; integer %s_k = 0; reg %s_ha = 0;" % ((g,) * 5))
                L.append("    always @(posedge %s_e) begin %s_te = $realtime; %s_k = %s_k + 1; %s_ha = 0;" % ((g,) * 5))
                L.append("        if (%s_d !== 1'bx && $realtime - %s_td < %s_ben) begin %s_ben = $realtime - %s_td;" % (g, g, v, v, g))
                L.append('            $fdisplay(smfd, "STAGEMON ENMIN %s %%0t %%0d", %s_ben, %s_k); end' % (lk, v, g))
                L.append("    end")
                L.append("    always @(negedge %s_e) if (%s_te > 0) begin %s_tc = $realtime; %s_ha = 1;" % ((g,) * 4))
                L.append("        if (%s_d !== 1'bx && $realtime - %s_td < %s_bcl) %s_bcl = $realtime - %s_td;" % (g, g, v, v, g))
                L.append("        if (%s_d !== 1'bx && $realtime - %s_td < %s_cl) begin %s_cl = $realtime - %s_td;" % (g, g, v, v, g))
                L.append('            $fdisplay(smfd, "STAGEMON CLMIN %s %%0t %%0d", %s_cl, %s_k); end' % (lk, v, g))
                L.append("    end")
                L.append("    always @(%s_d) begin %s_td = $realtime;" % (g, g))
                L.append("        if (%s_e === 1'b1 && %s_te > 0) begin %s_bo = %s_bo + 1; %s_no = %s_no + 1;" % (g, g, v, v, v, v))
                L.append("            if ($realtime - %s_te > %s_bom) %s_bom = $realtime - %s_te;" % (g, v, v, g))
                L.append('            if (%s_no <= 5) $fdisplay(smfd, "STAGEMON OPEN %s %%0t %%0d", $realtime - %s_te, %s_k); end' % (v, lk, g, g))
                L.append("        if (%s_ha && %s_e === 1'b0) begin %s_ha = 0;" % (g, g, g))
                L.append("            if ($realtime - %s_tc < %s_bho) %s_bho = $realtime - %s_tc;" % (g, v, v, g))
                L.append("            if ($realtime - %s_tc < %s_ho) begin %s_ho = $realtime - %s_tc;" % (g, v, v, g))
                L.append('                $fdisplay(smfd, "STAGEMON HOLDMIN %s %%0t %%0d", %s_ho, %s_k); end end' % (lk, v, g))
                L.append("    end")
        ends.append((v, lk, kind))
    L.append("    reg busy_q = 1'b0;")
    L.append("    always @(bench_busy) begin")
    L.append("      if (busy_q === 1'b1 && bench_busy === 1'b0) begin")
    for v, lk, kind in ends:
        L.append('        $fdisplay(smfd, "STAGEMON SUM %s %s rises=%%0d min=%%0t late=%%0d latemax=%%0t enmin=%%0t open=%%0d openmax=%%0t clmin=%%0t holdmin=%%0t", '
                 '%s_bn, %s_bmn, %s_bl, %s_blm, %s_ben, %s_bo, %s_bom, %s_bcl, %s_bho);' % ((lk, kind) + (v,) * 9))
        L.append("        %s_bn = 0; %s_bl = 0; %s_bo = 0; %s_bmn = 1.0e18; %s_ben = 1.0e18; %s_bom = 0; %s_blm = 0; %s_bcl = 1.0e18; %s_bho = 1.0e18;" % ((v,) * 9))
    L.append("      end")
    L.append("      busy_q = bench_busy;")
    L.append("    end")
    L.append("endmodule")
    open(out, "w").write("\n".join(L) + "\n")
    print("gen_stage_mon: %d storage instances; %d stages watched (%d REGION, %d PLAIN), %d token-only; %d pins checked%s" % (
        len(stages), nkind["REGION"] + nkind["PLAIN"], nkind["REGION"], nkind["PLAIN"], len(tokens), nchk[0],
        ", %d controls" % sum(1 for m in mons if m[1] == "CTRL") if ctrl else ""))


if __name__ == "__main__":
    main()
