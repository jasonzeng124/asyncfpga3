#!/usr/bin/env python3
"""fuzz.py SEED0 N [JOBS] -- random small netlists (LUT O6/O5, MUX, CARRY4, FF, LAT; every pin behind its own ICBUF as
in real routes), random delays with many 0 / 1 / 2 ps values (ICBUF D, LUT / MUX / CARRY4 arcs, TCKQ, BUFG, the
harness's clock ICBUFs), pulses from XOR / AND of fclk copies (widths down to 0-2 ps), feedback loops, odd FCLK_PS.
Each case runs through tgen.case (vvp + nettrace vs gen default and -faithful).  Classes: VALUE (L1 or L2 differs before
the last step), ORDER (L3 only), LOG (run.log lines differ), SAME.  Writes fuzz/summary.tsv."""
import sys, os, random, json, shutil, multiprocessing as mp
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from tgen import NL, case, SCR
sys.path.insert(0, os.path.join(SCR, 'src'))
from netparse import CARRY_DEF
from exps import celem
META = os.environ.get('FUZZ_META') == '1'
RAM = os.environ.get('FUZZ_RAM') == '1'
RMON = os.environ.get('FUZZ_RMON') == '1'
from tgen import bench_lines
PLUS = os.environ.get('FUZZ_PLUS') == '1'


def lutfn_k(R, pins):
    """INIT depending only on the connected pins (a random truth table over them)"""
    tt = {}
    init = 0
    for i in range(64):
        key = tuple((i >> (p - 1)) & 1 for p in pins)
        if key not in tt:
            tt[key] = R.randint(0, 1)
        if tt[key]:
            init |= 1 << i
    return init


def build(seed):
    R = random.Random(seed)
    sd = lambda: R.choice([0, 0, 1, 1, 2, 3, R.randint(4, 60), R.randint(60, 400)])
    arc = lambda: R.choice([0, 1, 1, 2, 3, R.randint(4, 80), R.randint(80, 600)])
    nl = NL(clk_ic=R.choice([0, 1, 300, R.randint(2, 500)]), bufg=R.choice([0, 1, 200]), aclk_ic=R.choice([0, 1, 150]))
    f = nl.fclk
    pool = [f, nl.clk]
    fb = [nl.net() for _ in range(R.randint(0, 2))]
    pool += fb
    for _ in range(R.randint(2, 4)):          # pulses / shifted clocks
        fn = R.choice([lambda a, b: a ^ b, lambda a, b: a & (1 - b), lambda a, b: a, lambda a, b: a | b])
        T = [arc(), arc()]
        init = sum(1 << i for i in range(64) if fn(i & 1, (i >> 1) & 1))
        pool.append(nl.lut(init, [(R.choice(pool[:2]), sd()), (f, sd())], T=T))
    c0, c1 = nl.const(0), nl.const(1)
    outs = []
    pick = lambda: R.choice(pool)
    for _ in range(R.randint(4, 12)):
        k = R.random()
        if META and R.random() < 0.25:        # a C-element (META LUT with its feedback pin): FID_RESOLVE's runt law
            o = celem(nl, (pick(), sd()), (pick(), sd()), loopD=R.choice([0, 1, R.randint(2, 300)]),
                      tfb=R.choice([1, 2, R.randint(3, 400)]), ouse=R.choice([5, 6, 6]), seed=R.randint(1, 99))
            pool.append(o); outs.append(o)
            continue
        if k < 0.42:
            ouse = 5 if R.random() < 0.2 else 6
            npin = R.randint(1, 5 if ouse == 5 else 6)
            pins = sorted(R.sample(range(1, 6 if ouse == 5 else 7), npin))
            ins = [None] * (5 if ouse == 5 else 6)
            T = [None] * len(ins)
            for p in pins:
                ins[p - 1] = (pick(), sd())
                T[p - 1] = arc()
            o = nl.lut(lutfn_k(R, pins), ins, T=T, ouse=ouse)
        elif k < 0.55:
            o = nl.mux((pick(), sd()), (pick(), sd()), (pick(), sd()), T=(arc(), arc(), arc()))
        elif k < 0.65:
            ins = {p: (pick(), sd()) for p in ('CIN', 'CYINIT', 'DI0', 'DI1', 'DI2', 'DI3', 'S0', 'S1', 'S2', 'S3')}
            arcs = {a: arc() for a in R.sample(sorted(CARRY_DEF), R.randint(0, 20))}
            outs4 = R.sample(['O0', 'O1', 'O2', 'O3', 'CO0', 'CO1', 'CO2', 'CO3'], R.randint(1, 4))
            r = nl.carry4(ins, arcs, outs=outs4)
            pool += list(r.values())
            outs += list(r.values())
            continue
        elif k < 0.85:
            o = nl.ff((pick(), sd()), (pick(), sd()), ce=(pick(), sd()) if R.random() < 0.3 else None,
                      sr=(pick(), sd()) if R.random() < 0.3 else None, init=R.randint(0, 1), srval=R.randint(0, 1),
                      asyn=R.randint(0, 1), tckq=R.choice([0, 1, 2, R.randint(3, 200)]),
                      tsu=R.choice([None, R.randint(1, 60)]), thd=R.choice([None, R.randint(1, 60)]), seed=R.randint(1, 999))
        else:
            o = nl.lat((pick(), sd()), (pick(), sd()), ce=(pick(), sd()) if R.random() < 0.3 else None,
                       sr=(pick(), sd()) if R.random() < 0.3 else None, init=R.randint(0, 1), srval=R.randint(0, 1),
                       ghigh=R.randint(0, 1), tckq=R.choice([0, 1, 2, R.randint(3, 200)]))
        pool.append(o)
        outs.append(o)
    for n in fb:                              # close the loops: a LUT of two pool nets drives each feedback net
        a, b = pick(), pick()
        nl.lut(lutfn_k(R, [1, 2]), [(a, sd()), (b, sd())], T=[arc() + 1, arc() + 1], out=n)
    fclk = R.choice([R.randint(200, 3000), R.randint(200, 3000) | 1, 2000])
    plus = '+FCLK_PS=%d +TEND=%d' % (fclk, R.choice([6, 10, 15]))
    if PLUS:                                  # the models' plusargs (fid_core.vh / prims.v), random values
        plus += ' +FID_LEVEL_PS=%d' % R.choice([-100, -7, -4, -3, -1, 1, 2, 3, 5, 7, 40, 100])
        if R.random() < 0.5: plus += ' +META_SEED=%d' % R.randint(0, 50)
        if R.random() < 0.3: plus += ' +META_TAU=%d +META_WIN=%d' % (R.randint(1, 400), R.randint(1, 400))
        if R.random() < 0.2: plus += ' +META_X=1'
        if R.random() < 0.2: plus += ' +META_INIT=%d +META_INIT_T=%d' % (R.randint(0, 1), R.randint(0, 3000))
        if R.random() < 0.3: plus += ' +META_TAU_FF=%d +META_FFW=%d' % (R.randint(1, 300), R.randint(1, 120))
        if R.random() < 0.3: plus += ' +FF_MPW=%d +FF_MPW_WIN=%d' % (R.randint(0, 200), R.randint(0, 100))
        if R.random() < 0.1: plus += ' +META_OFF=1'
    if RAM:                                   # one RAMB18 (port A), every pin from the pool through its own ICBUF
        pt = {'CLKARDCLK': nl.ic(pick(), sd()), 'ENARDEN': nl.ic(R.choice([c1, c1, pick()]), sd()),
              'RSTRAMARSTRAM': nl.ic(R.choice([c0, c0, pick()]), sd())}
        we = pick()
        for i in range(4):
            pt['WEA%d' % i] = nl.ic(we, sd())
        for i in range(14):
            pt['ADDRARDADDR%d' % i] = nl.ic(pick() if 4 <= i < 7 else c0, sd())
        for i in range(4):
            pt['DIADI%d' % i] = nl.ic(pick(), sd())
            pt['DOADO%d' % i] = nl.net()
        prm = {'TCLK_DO': R.choice([0, 1, R.randint(2, 600)])}
        for k in ('ADDR', 'DI', 'WE', 'EN', 'RST'):
            prm['TSU_' + k] = R.choice([0, 1, R.randint(2, 80)])
            prm['THD_' + k] = R.choice([0, 1, R.randint(2, 80)])
        nl.raw('RAMB18E1_RAMB18E1', prm, pt, 'ram0')
    rm = None
    if RMON:
        rm = (R.sample(outs, min(len(outs), R.randint(1, 6))), nl.ps_out('MAXIGP0ARESETN'))
    return nl, plus, rm


def classify(res):
    if 'verdict' not in res:
        return 'BUILD', res.get('gen') or res.get('vvp')
    cl = []
    for k in ('default', 'faithful'):
        r = res[k]
        tend = max(r['last_t_v'] or 0, r['last_t_g'] or 0)
        f1, f2 = r['first_diff']['L1'], r['first_diff']['L2']
        if (f1 is not None and f1 < tend) or (f2 is not None and f2 < tend):
            cl.append('VALUE-' + k)
        elif r['first_diff']['L3'] is not None and r['first_diff']['L3'] < tend:
            cl.append('ORDER-' + k)
    if not res['log_same'] or not res['log_same_faithful']:
        d = os.path.join(SCR, 'fuzz', res['name'])
        lv = bench_lines(open(os.path.join(d, 'v.log')).read())
        lg = bench_lines(open(os.path.join(d, 'g.log')).read())
        lf = bench_lines(open(os.path.join(d, 'gf.log')).read())
        cl.append('LOGORDER' if sorted(lv) == sorted(lg) == sorted(lf) else 'LOG')
    return ','.join(cl) or 'SAME', res['verdict']


def one(seed):
    nl, plus, rm = build(seed)
    base = os.path.join(SCR, 'fuzz')
    try:
        res = case('fz%d' % seed, nl, plus, base=base, rmon=rm)
    except Exception as e:
        return seed, 'ERROR', repr(e)[:200], plus
    c, v = classify(res)
    d = os.path.join(base, 'fz%d' % seed)
    if c in ('SAME', 'ORDER-default,ORDER-faithful', 'ORDER-faithful', 'ORDER-default'):
        for x in ('run.vvp', 'gbuild', 'v.tr', 'g.tr', 'gf.tr'):
            p = os.path.join(d, x)
            if os.path.isdir(p):
                shutil.rmtree(p, ignore_errors=True)
            elif os.path.exists(p):
                os.remove(p)
    return seed, c, v, plus


if __name__ == '__main__':
    s0, n = int(sys.argv[1]), int(sys.argv[2])
    jobs = int(sys.argv[3]) if len(sys.argv) > 3 else 4
    os.makedirs(os.path.join(SCR, 'fuzz'), exist_ok=True)
    out = open(os.path.join(SCR, 'fuzz', 'summary_%d_%d.tsv' % (s0, n)), 'w')
    with mp.Pool(jobs) as p:
        for seed, c, v, plus in p.imap_unordered(one, range(s0, s0 + n)):
            line = '%d\t%s\t%s\t%s' % (seed, c, v, plus)
            print(line, flush=True)
            out.write(line + '\n'); out.flush()
