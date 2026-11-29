#!/usr/bin/env python3
"""T190: generate the concrete runs (as chainOK certificates) for NonVac.lean with the auditor's own simulator.
  bh : brhash IN graph (Brhash.rulesIn), x = 5, n = 2, one start token        -> complete run, result on 90
  dl : brhash IN graph, x = 5, n = 2, NO start token                           -> a deadlocked Terminal store
  ox : brhash IN with rule 11 (sink 22) replaced by fork 22 [95] (95 plays an output in the bound's class), n = 0
  ox2: rs2p of ox under cX with K ++ [95] (built here from the Lean definition of rs2p; Lean re-evaluates rs2p itself)
usage: gen_nonvac.py > runs.lean"""
import sys, os
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sim
B = '/tmp/bot/wt-f190/formal/lean/Formal/Rewrite/PlainRoutePassInst/Brhash.lean'
R = sim.parse_block(open(B).read(), 'rulesIn')
assert R[11] == ('sink', 22) and R[10] == ('branch', 13, 7, 21, 22)
SLT = ('bin', ('cmpi', ('slt',)), 32, ('var', 0), ('var', 1))
SLTINC = ('bin', ('cmpi', ('slt',)), 32, ('var', 0), ('bin', ('addi',), 32, ('var', 1), ('lit', 1)))
INC = ('bin', ('addi',), 32, ('var', 0), ('lit', 1)); DEC = ('bin', ('addi',), 32, ('var', 0), ('lit', 4294967295))
def rs2p(rules, X):
    rs1 = list(rules); rs1[X['El']] = ('branch', X['cb'], X['nep'], X['t'], X['f'])
    rs1[X['C']] = ('comp', [X['y'], X['k']], X['c'], SLTINC); rs1 = rs1 + [('comp', [X['ne']], X['nep'], DEC)]
    rs2 = list(rs1); rs2[X['lb']] = ('fork', X['e'], [X['e0'], X['e1']]); rs2[X['ld']] = ('comp', [X['e0']], X['s0'], INC)
    rs2[X['C']] = ('comp', [X['e1'], X['k']], X['c'], SLT)   # rs2p's final form of C
    return rs2
X = dict(El=10, cb=13, ne=7, nep=92, t=21, f=22, C=48, y=79, k=72, c=80, lb=46, ld=47, e=74, s=77, s0=78, e0=93, e1=94)
RX = list(R); RX[11] = ('fork', 22, [95])
def emit(p, rules, N, st0):
    sched, stores, fin, term = sim.run(rules, st0)
    assert term
    print(f'-- {p}: {len(rules)} rules, start {sorted(st0.items())}, {len(sched)} firings; final {sorted(fin.items())}')
    print(f'def {p}_l0 : List (List Nat) := {sim.sp(N, st0)}')
    print(f'def {p}_is : List Nat := {sched}')
    print(f'def {p}_ms : List (List (List Nat)) := [\n  ' + ',\n  '.join('(' + sim.sp(N, x) + ')' for x in stores) + ']')
    print(f'def {p}_lF : List (List Nat) := {sim.sp(N, fin)}\n')
emit('bh', R, 92, {0: [5], 1: [2], 2: [0]})
emit('dl', R, 92, {0: [5], 1: [2]})
emit('ox', RX, 96, {0: [5], 1: [0], 2: [0]})
emit('ox2', rs2p(RX, X), 96, {0: [5], 1: [0], 2: [0]})
