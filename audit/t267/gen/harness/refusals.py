#!/usr/bin/env python3
"""refusals.py -- what gen_sim.py does with netlists outside what it ports: LOUD (non-zero exit + message: build.sh
`set -eu` stops) or SILENT (builds; then compare with vvp when it matters).  Each variant is a mutation of one small
harness netlist (tgen.NL)."""
import os, sys, re, json, shutil, subprocess
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from tgen import NL, SCR, SRC, case, sh
from exps import lutfn, celem

BASE = os.path.join(SCR, 'refuse')


def base_nl():
    nl = NL()
    f = nl.fclk
    nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(f, 100), (f, 130)], T=[124, 124])
    return nl


def mut(txt, old, new, count=1):
    assert old in txt, old
    return txt.replace(old, new, count)


def variants():
    V = {}
    t = base_nl().text()
    lut_line = [l for l in t.split('\n') if 'SLICE_LUTX' in l][0]
    V['unknown_cell'] = t.replace('endmodule', "  FOO_CELL #(.D(1)) u0 (.I(n1), .O(n2));\nendmodule", 1)
    V['lut_unknown_param'] = mut(t, ".OUSE(6)", ".OUSE(6), .TFOO(3)")
    V['lut_ouse0_dual'] = mut(t, ".OUSE(6)", ".OUSE(0)")
    V['lut_init_x'] = re.sub(r"\.INIT\(64'h[0-9a-f]+\)", ".INIT(64'hxxxxxxxxxxxxxxxx)", t, 1)
    V['two_bufg'] = mut(t, 'module top ();', "module top ();\n  wire nb1;\n  wire nb2;\n  BUFGCTRL #(.TI0O(200)) bufg2 (.I0(nb1), .O(nb2));")
    V['bufg_other_ports'] = re.sub(r"(BUFGCTRL #\(\.TI0O\(200\)\) bufg \()", r"\1.I1(n1), .S0(n1), .CE0(n1), ", t, 1)
    V['assign_plain'] = mut(t, 'module top ();', "module top ();\n  wire nq;\n  assign nq = n1;")
    V['paren_port'] = re.sub(r"\.A1\((n\d+)\)", r".A1((\1))", t, 1)
    V['ff_tcki'] = None
    V['delay_real'] = re.sub(r"\.D\(100\)", ".D(100.5)", t, 1)
    V['delay_x'] = re.sub(r"\.D\(100\)", ".D(1'bx)", t, 1)
    return V


def more():
    """netlists built with NL (structural refusals)"""
    M = {}
    nl = NL(); f = nl.fclk
    w = nl.ic(f, 100)
    nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1), [(w, None)], T=[124])
    nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1), [(w, None)], T=[124])
    M['wnet_two_pins'] = nl
    nl = NL(); f = nl.fclk
    nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1), [(f, None)], T=[124])
    M['pin_not_icbuf'] = nl
    nl = NL(); f = nl.fclk
    o = nl.net()
    nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: (a1 & a2) | (a1 & a3) | (a2 & a3)), [(f, 10), (f, 20), (o, 150)],
           T=[124, 124, 200], meta=1, tloop=350, fb=0, out=o)
    M['meta_no_fb'] = nl
    nl = NL(); f = nl.fclk
    nl.ff((f, 100), (f, 30), tckq=100)
    M['ff_tcki'] = nl
    nl = NL(); f = nl.fclk
    c0, c1 = nl.const(0), nl.const(1)
    pt = {'CLKARDCLK': nl.ic(f, 50), 'ENARDEN': c1, 'RSTRAMARSTRAM': c0, 'CLKBWRCLK': nl.ic(f, 60)}
    for i in range(4):
        pt['WEA%d' % i] = c0
    for i in range(14):
        pt['ADDRARDADDR%d' % i] = c0
    nl.raw('RAMB18E1_RAMB18E1', {'PORTB': 1}, pt, 'ram0')
    M['ram_portb'] = nl
    return M


def gen_code(d):
    rc, out = sh('python3 -I %s/gen_sim.py code netlist_split.v gbuild' % SRC, cwd=d)
    return rc, (out.strip().split('\n') or [''])[-1][:200]


if __name__ == '__main__':
    os.makedirs(BASE, exist_ok=True)
    res = {}
    V = variants()
    M = more()
    for k, txt in list(V.items()) + list(M.items()):
        if txt is None:
            continue
        d = os.path.join(BASE, k)
        shutil.rmtree(d, ignore_errors=True); os.makedirs(d)
        if k == 'ff_tcki':
            txt = txt.text().replace(".TCKQ(100)", ".TCKQ(100), .TCKI(5)")
        elif isinstance(txt, NL):
            txt = txt.text()
        open(os.path.join(d, 'netlist_split.v'), 'w').write(txt)
        rc, msg = gen_code(d)
        # does vvp take it?
        rcv, outv = sh('iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I%s/gls -o run.vvp %s/gls/tb_ps.v netlist_split.v '
                       '%s/gls/prims.v %s/gls/ps7_bench.v' % (SCR, SCR, SCR, SCR), cwd=d)
        res[k] = dict(gen_rc=rc, gen_msg=msg, iverilog_rc=rcv, iverilog_msg=outv.strip().split('\n')[-1][:160] if rcv else '')
        if rc == 0 and rcv == 0:      # accepted by both: run both and compare traces
            r = case('rf_' + k, txt, '+FCLK_PS=2000 +TEND=12', base=BASE)
            res[k]['run'] = r.get('verdict')
            msg += ' || ' + str(r.get('verdict'))
        print('%-20s gen rc=%d %-70s | iverilog rc=%d %s' % (k, rc, msg[:70], rcv, res[k]['iverilog_msg'][:60]))
    json.dump(res, open(os.path.join(BASE, 'refusals.json'), 'w'), indent=1)
