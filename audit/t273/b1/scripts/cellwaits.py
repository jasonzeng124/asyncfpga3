#!/usr/bin/env python3
"""cellwaits.py TREE -- auditor helper b1 (T273 B1-2): every LUT function the cell library (cells/rtl, frozen) and bdc
emit, put one at a time into a synthetic routed JSON in nextpnr's own format (LUT6_2 halves as <inst>$LUT5 / $LUT6
SLICE_LUTX cells with 32-bit INITs, X_ORIG_PORT permutation, A6 on VCC, ties on $PACKER_GND_DRV, rst on a SLICE_FFX net
that a reference link controller's I3 reads), and v2's own corner_audit._waiting_pins(T, json) asked, for every logical
input pin and both edges, whether the step input -> output WAITS.  Next to it: (a) my own truth-table decision (Lean's
`Needs`, evaluated here from the INIT with the RTL's ties, rst = 0 and the state pin at its present value), (b) what
formal A116 / A118 say about that step.  The INITs are typed here from cells/rtl and bdc/*.py at research 3b2977bb53
(checked against the auditor's extract_inits.out of T272 for the 19 Lean cells).

Output: one line per (cell, output, pin, edge): v2's answer (ACCEPT or REJECT: reason), own truth table (TT-waits /
TT-no), formal (A116-tt / A116-protocol / A118-precond / never / -), and a flag when v2 ACCEPTS a step that neither the
truth table nor an A116 protocol fact grants, or accepts one that A118 says needs a precondition."""
import json, os, random, sys, tempfile

TREE = sys.argv[1]
sys.path.insert(0, os.path.join(TREE, "cells/verify"))
sys.path.insert(0, os.path.join(TREE, "research/tools"))
sys.argv = [sys.argv[0]]
import tighten as T          # noqa: E402
import corner_audit as CA    # noqa: E402

random.seed(7)


def bits(init, n):
    return format(init, "0%db" % (1 << n))


# Each case: (label, [halves]); a half = (cell name, INIT int, n logical inputs, out port, {k: role}) where role is
# 'sig:<name>' (a signal; same name = same net across halves), 'state' (the cell's own output net), 'gnd', 'vcc',
# 'rst', or 'net:<name>' to tie to a named signal shared with other cells.
# formal: {(out, pinname, edge): verdict-string}; missing -> '-'
CASES = []


def case(label, halves, formal, extra=()):
    CASES.append((label, halves, formal, list(extra)))


# --- C-elements (bd_ce.v) ---
case("bd_c2 (ujoin)", [("j.ujoin.u", 0x00E8, 4, "O6", {0: "sig:a", 1: "sig:b", 2: "state", 3: "rst"})],
     {("a", "r"): "A116-tt", ("a", "f"): "A116-tt", ("b", "r"): "A116-tt", ("b", "f"): "A116-tt"})
case("bd_c2_set FFE8", [("j.ujs.u", 0xFFE8, 4, "O6", {0: "sig:a", 1: "sig:b", 2: "state", 3: "rst"})],
     {("a", "r"): "not-in-Lean", ("a", "f"): "not-in-Lean"})
case("bd_c2_norst E8E8 (I3 tied 0)", [("j.ujn.u", 0xE8, 3, "O6", {0: "sig:a", 1: "sig:b", 2: "state"})],
     {("a", "r"): "not-in-Lean", ("a", "f"): "not-in-Lean"})
case("bd_c3", [("j.uj3.u", 0x0000FE80, 5, "O6", {0: "sig:a", 1: "sig:b", 2: "sig:c", 3: "state", 4: "rst"})],
     {(p, e): "A116-tt" for p in "abc" for e in "rf"})
case("bd_c4", [("j.uj4.u", 0x00000000FFFE8000, 6, "O6",
                {0: "sig:a", 1: "sig:b", 2: "sig:c", 3: "sig:d", 4: "state", 5: "rst"})],
     {(p, e): "A116-tt" for p in "abcd" for e in "rf"})
# --- link controller, bd_c2n_split O6 half (canonicalised to <C>) ---
case("bd_link ctl (c2n_split O6)", [("w.ctl.u.u", 0x00B2, 4, "O6", {0: "sig:req_in", 1: "sig:c_next", 2: "state",
                                                                    3: "rst"})],
     {("req_in", "r"): "A116-tt", ("req_in", "f"): "A116-tt", ("c_next", "r"): "never (inverted)",
      ("c_next", "f"): "never (inverted)"})
case("bd_c2n_set FFB2 as ctl", [("ws.ctl.u.u", 0xFFB2, 4, "O6", {0: "sig:req_in", 1: "sig:c_next", 2: "state",
                                                                 3: "rst"})],
     {("req_in", "r"): "not-in-Lean", ("c_next", "r"): "never (inverted)"})
# --- bd_steer (bd_ctl.v): LUT6_2 8888_8888_2222_2222, I0 req, I1 s, I2-I4 tied 0; O5 req0, O6 req1 ---
case("bd_steer", [("st.u$LUT5", 0x22222222, 5, "O5", {0: "sig:req", 1: "sig:s", 2: "gnd", 3: "gnd", 4: "gnd"}),
                  ("st.u$LUT6", 0x88888888, 5, "O6", {0: "sig:req", 1: "sig:s", 2: "gnd", 3: "gnd", 4: "gnd"}),
                  ("st.uack", 0xE, 2, "O6", {0: "sig:ack0", 1: "sig:ack1"})],
     {("req", "r"): "A116-tt", ("req", "f"): "A116-protocol (s held)", ("s", "r"): "never (select)",
      ("s", "f"): "never (select)", ("ack0", "r"): "- (ack OR)", ("ack0", "f"): "- (ack OR)"})
# --- bd_mux (bd_mux.v): uj0 AE08 / uj1 EA80 (I0 x/y_req, I1 ctl_req, I2 s, I3 j, I4 rst), uor 4'hE ---
case("bd_mux", [("mx.uj0", 0x0000AE08, 5, "O6", {0: "sig:x_req", 1: "sig:ctl_req", 2: "sig:s", 3: "state", 4: "rst"}),
                ("mx.uj1", 0x0000EA80, 5, "O6", {0: "sig:y_req", 1: "sig:ctl_req", 2: "sig:s", 3: "state", 4: "rst"}),
                ("mx.uor", 0xE, 2, "O6", {0: "net:mx.uj0", 1: "net:mx.uj1"})],
     {("x_req", "r"): "A116-tt", ("x_req", "f"): "A116-tt", ("y_req", "r"): "A116-tt", ("y_req", "f"): "A116-tt",
      ("ctl_req", "r"): "A116-tt", ("ctl_req", "f"): "A116-protocol (s held)", ("s", "r"): "never (select)",
      ("s", "f"): "never (select)", ("mx.uj0", "r"): "A118-precond (OR rise: select held + mode C)",
      ("mx.uj0", "f"): "A116-tt; A118: per-input certificate (CA_IX_ORFALL)",
      ("mx.uj1", "r"): "A118-precond (OR rise: select held + mode C)",
      ("mx.uj1", "f"): "A116-tt; A118: per-input certificate (CA_IX_ORFALL)"})
case("bd_merge uor 4'hE", [("mg.uor", 0xE, 2, "O6", {0: "sig:x_req", 1: "sig:y_req"})],
     {("x_req", "r"): "never by TT (OR rise; exclusivity)", ("x_req", "f"): "A116-tt; A118 certificate"})
case("bd_merge usel 4'hE (x_req|x_ack)", [("mg.usel", 0xE, 2, "O6", {0: "sig:x_req", 1: "sig:x_ack"})], {})
# --- bd_delay (bd_latch.v) ---
case("bd_delay LUT1", [("l.chain.g[0].u", 0x2, 1, "O6", {0: "sig:a"})],
     {("a", "r"): "A116-tt", ("a", "f"): "A116-tt"})
case("FASTFALL / gated element 4'h8", [("l.chain.g[3].u", 0x8, 2, "O6", {0: "sig:s_prev", 1: "sig:tap"})],
     {("s_prev", "r"): "A116-tt", ("tap", "r"): "A116-tt (rise table drops the tap arc)",
      ("s_prev", "f"): "A116-protocol (first of prev / tap, both on chain)", ("tap", "f"): "A116-protocol"})
case("FASTRISE element 4'hE (uack lines)", [("l.uack.chain.g[3].u", 0xE, 2, "O6", {0: "sig:s_prev", 1: "sig:tap"})],
     {("s_prev", "r"): "no (OR rise)", ("s_prev", "f"): "A116-tt"})
case("SYMTRIM element 4'hA", [("l.chain.g[4].u", 0xA, 2, "O6", {0: "sig:s_prev", 1: "sig:tap"})],
     {("s_prev", "r"): "A116-tt", ("s_prev", "f"): "A116-tt", ("tap", "r"): "ignored", ("tap", "f"): "ignored"})
case("trimmed entry 4'hC (O = I1)", [("l.chain.g[5].u", 0xC, 2, "O6", {0: "sig:s_prev", 1: "sig:tap"})],
     {("tap", "r"): "(not in Lean: a LUT1 of the tap)", ("tap", "f"): "(not in Lean)"})
# --- divider (compute.py): uhold 4'he = join | ack; dtap[i] = tp[i-1] & tp[0] (not a .chain.g name) ---
case("compute.py uhold 4'he (I5)", [("dv.uhold", 0xE, 2, "O6", {0: "sig:join", 1: "sig:ack"})],
     {("join", "r"): "not in Lean (an OR)", ("join", "f"): "not in Lean (OR fall)"})
case("compute.py dtap 4'h8 (I5)", [("dv.dtap[3].u", 0x8, 2, "O6", {0: "sig:tp_prev", 1: "sig:tp0"})],
     {("tp_prev", "f"): "not in Lean; no protocol fact (not RE_LINK)"})
# --- station (mem.py): udone LUT6_2 00C8_00C8_0C0C_0C0C (I0 p_ack, I1 joined, I2 done, I3 rst, I4 0) ---
case("station udone", [("sta.udone$LUT6", 0x00C800C8, 5, "O6", {0: "sig:p_ack", 1: "sig:joined", 2: "state", 3: "rst",
                                                                 4: "gnd"}),
                       ("sta.udone$LUT5", 0x0C0C0C0C, 5, "O5", {0: "sig:p_ack", 1: "sig:joined",
                                                                 2: "net:sta.udone$LUT6", 3: "rst", 4: "gnd"})],
     {("p_ack", "r"): "A116-tt (done)", ("joined", "r"): "A116-tt", ("joined", "f"): "A116-tt (done); p_req: no",
      ("sta.udone$LUT6", "r"): "never (p_req's done, inverted)", ("sta.udone$LUT6", "f"): "never"})
case("mem.py uhold 00EA (I5; ack path)", [("sta.uhold", 0x00EA, 4, "O6", {0: "sig:z_ack", 1: "sig:p_ack", 2: "state",
                                                                           3: "rst"})], {})
case("mem.py ucapen 4'h1 (I5)", [("sta.ucapen", 0x1, 2, "O6", {0: "sig:done", 1: "sig:z_ack"})], {})
case("mem.py uhphase (I5)", [("hp.uhphase$LUT6", 0x00EA00EA, 5, "O6", {0: "sig:h_req", 1: "sig:ack", 2: "state",
                                                                        3: "rst", 4: "gnd"}),
                             ("hp.uhphase$LUT5", 0x0C0C0C0C, 5, "O5", {0: "sig:h_req", 1: "sig:ack",
                                                                        2: "net:hp.uhphase$LUT6", 3: "rst", 4: "gnd"})],
     {})
case("emit.py uspec 8'hE4 (I5)", [("sp.uspec", 0xE4, 3, "O6", {0: "sig:spec_abort", 1: "sig:z_short",
                                                               2: "sig:z_long"})], {})
# --- arbiter (bd_arb.v): ugrant LUT6_2 0C0C_0C0C_A0A0_A0A0 (I0 r1, I1 r2, I2 q, I3/I4 0); ustate FFF0_FFB2_ACAC_ACAC
#     (I0 r1, I1 r2, I2 q, I3 rst, I4 A0) ---
case("arbiter", [("ar.ustate$LUT6", 0xFFF0FFB2, 5, "O6", {0: "sig:r1", 1: "sig:r2", 2: "state", 3: "rst", 4: "sig:A0"}),
                 ("ar.ustate$LUT5", 0xACACACAC, 5, "O5", {0: "sig:r1", 1: "sig:r2", 2: "net:ar.ustate$LUT6", 3: "rst",
                                                           4: "sig:A0"}),
                 ("ar.ugrant$LUT5", 0xA0A0A0A0, 5, "O5", {0: "sig:r1", 1: "sig:r2", 2: "net:ar.ustate$LUT6",
                                                           3: "gnd", 4: "gnd"}),
                 ("ar.ugrant$LUT6", 0x0C0C0C0C, 5, "O6", {0: "sig:r1", 1: "sig:r2", 2: "net:ar.ustate$LUT6",
                                                           3: "gnd", 4: "gnd"})],
     {("r1", "r"): "A116-tt (grant); R0: A118-precond", ("r1", "f"): "R0: A118-precond (A0 high)",
      ("ar.ustate$LUT6", "r"): "never (q)", ("ar.ustate$LUT6", "f"): "never (q)", ("A0", "r"): "never (A0)",
      ("A0", "f"): "never (A0)"})
# --- bd_dr2bd hold half (bd_ctl.v): LUT6_2 EEEE_EEEE_B2B2_B2B2: O6 either = t|f, O5 d ---
case("bd_dr2bd either (O6 t|f)", [("dr.u$LUT6", 0xEEEEEEEE, 5, "O6", {0: "sig:t", 1: "sig:f", 2: "sig:d", 3: "gnd",
                                                                       4: "gnd"})], {})
# --- bd_src (bd_end.v): req = ~ack ---
case("bd_src LUT1 2'h1", [("src.u", 0x1, 1, "O6", {0: "sig:ack"})], {("ack", "r"): "never (inverted)"})
# --- bd_link_dc (bd_link.v, BD_LINK_DC only): ub F320, ua FA80, uld 0F08 (LUT6 with I4/I5 tied; roles by position) ---
case("bd_link_dc ub F320", [("dc.ctl.ub", 0xF320, 4, "O6", {0: "sig:i0", 1: "sig:i1", 2: "sig:i2", 3: "sig:i3"})], {})
case("bd_link_dc ua FA80", [("dc.ctl.ua", 0xFA80, 4, "O6", {0: "sig:i0", 1: "sig:i1", 2: "sig:i2", 3: "sig:i3"})], {})
case("bd_link_dc uld 0F08", [("dc.ctl.uld", 0x0F08, 4, "O6", {0: "sig:i0", 1: "sig:i1", 2: "sig:i2", 3: "sig:i3"})], {})


def own_needs(init, n, roles, k, rising):
    """Lean's Needs on the INIT: rst = 0, gnd = 0, vcc = 1, state = old; every other pin free."""
    old = 0 if rising else 1
    for a in range(1 << n):
        ok = True
        for j, r in roles.items():
            v = (a >> j) & 1
            if (r == "rst" or r == "gnd") and v != 0:
                ok = False
            if r == "vcc" and v != 1:
                ok = False
            if r == "state" and v != old:
                ok = False
        if not ok or ((a >> k) & 1) != old:
            continue
        if ((init >> a) & 1) != old:
            return False
    return True


def build(halves):
    """-> routed JSON dict, {(cell, k): physical pin name}, {signal name: net}"""
    nets = {"gnd": 1, "vcc": 2, "rst": 3}
    cells = {"$PACKER_GND_DRV": {"type": "PSEUDO_GND", "port_directions": {"Y": "output"}, "connections": {"Y": [1]}},
             "$PACKER_VCC_DRV": {"type": "PSEUDO_VCC", "port_directions": {"Y": "output"}, "connections": {"Y": [2]}},
             "rst_ff": {"type": "SLICE_FFX", "port_directions": {"Q": "output"}, "connections": {"Q": [3]}},
             # a reference link controller: its logical I3 is the rst net (how v2 finds rst)
             "ref.ctl.u.u": {"type": "SLICE_LUTX", "parameters": {"INIT": bits(0x00B2, 5)},
                             "attributes": {"X_ORIG_PORT_A1": "I3", "X_ORIG_PORT_A2": "I0", "X_ORIG_PORT_A3": "I1",
                                            "X_ORIG_PORT_A4": "I2", "X_ORIG_PORT_A5": "I4", "X_ORIG_PORT_O6": "O"},
                             "port_directions": {"A1": "input", "A2": "input", "A3": "input", "A4": "input",
                                                 "A5": "input", "O6": "output"},
                             "connections": {"A1": [3], "A2": [90], "A3": [91], "A4": [92], "A5": [1], "O6": [92]}}}
    nxt = [100]

    def net(name):
        if name not in nets:
            nets[name] = nxt[0]
            nxt[0] += 1
        return nets[name]
    phys = {}
    for cn, init, n, out, roles in halves:
        perm = ["A%d" % i for i in range(1, 6 if n <= 5 else 7)]
        random.shuffle(perm)
        conns, dirs, attrs = {}, {}, {"X_ORIG_PORT_" + out: "O", "X_ORIG_TYPE": "LUT%d" % n}
        o = net(cn)
        conns[out] = [o]
        dirs[out] = "output"
        for k in range(n):
            ph = perm[k]
            r = roles.get(k, "gnd")
            b = {"gnd": 1, "vcc": 2, "rst": 3, "state": o}.get(r)
            if b is None:
                b = net(r.split(":", 1)[1])
            conns[ph] = [b]
            dirs[ph] = "input"
            attrs["X_ORIG_PORT_" + ph] = "I%d" % k
            phys[(cn, k)] = ph
        if n <= 5:                       # A6 of a LUT5 half / small LUT: on VCC, no logical port
            conns["A6"] = [2]
            dirs["A6"] = "input"
        cells[cn] = {"type": "SLICE_LUTX", "parameters": {"INIT": bits(init, n)}, "attributes": attrs,
                     "port_directions": dirs, "connections": conns}
    return {"modules": {"top": {"cells": cells}}}, phys, nets


def main():
    flagged = 0
    rows = []
    for label, halves, formal, extra in CASES:
        rj, phys, nets = build(halves)
        with tempfile.TemporaryDirectory(prefix="cw") as td:
            jp = os.path.join(td, "x_routed.json")
            json.dump(rj, open(jp, "w"))
            waits = CA._waiting_pins(T, jp)
            for cn, init, n, out, roles in halves:
                for k, r in sorted(roles.items()):
                    if not (r.startswith("sig:") or r.startswith("net:")):
                        continue
                    pname = r.split(":", 1)[1]
                    for e, rising in (("r", True), ("f", False)):
                        why = waits("%s/%s" % (cn, phys[(cn, k)]), "%s/%s" % (cn, out), rising)
                        tt = own_needs(init, n, roles, k, rising)
                        fm = formal.get((pname, e), "-")
                        v2 = "ACCEPT" if why is None else "REJECT: " + why
                        flag = ""
                        if why is None and not tt and "protocol" not in fm:
                            flag = "<< v2 accepts a step the truth table does not give and formal grants no fact for"
                        if why is None and ("A118" in fm or "certificate" in fm):
                            flag = "<< v2 accepts; formal (A118) asks a precondition / certificate here"
                        if why is not None and tt and fm.startswith("A116-tt"):
                            flag = "<< v2 rejects a truth-table wait (fail-closed only)"
                        if flag:
                            flagged += 1
                        rows.append("%-34s %-18s I%d %-14s %s | own TT: %-8s | formal: %s %s" % (
                            label, "%s/%s" % (cn.split(".", 1)[1], out), k, pname, e + " " + v2[:150],
                            "waits" if tt else "no", fm, flag))
    print("\n".join(rows))
    print("FLAGGED %d" % flagged)


if __name__ == "__main__":
    main()
