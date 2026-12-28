#!/usr/bin/env python3
"""perinput_table.py -- helper benchfall: the per-input experiments (hand-written monitors on the request's per-sink
copies) against the same route's base run: run-1 window per batch and the sum delta.  Rows: (route dir, experiment dir,
what it does)."""
import os, re
G = "/tmp/bot/tmp/bf/gls/"
EXP = [
    ("test_memory_12_s2_x2", "smax_tm12s2_perarg", "per-input ideal: a_start's copies fall at a_start's ack + D, start's own copies at start's ack + D"),
    ("test_memory_12_s2_x2", "smax_tm12s2_perarg_holdA", "positive control: a_start's copies held 50 ns past their fall"),
    ("test_memory_12_s2_x2", "smax_tm12s2_perarg_holdB", "positive control: start's own copies held 50 ns past their fall"),
    ("test_memory_10_s1_x2", "smax_tm10s1_hold_n", "positive control: n's copies (ulink_n_arg1) held 50 ns past their fall"),
    ("test_memory_10_s1_x2", "smax_tm10s1_hold_a", "positive control: a_start's copies (umem_controller1_uhold) held 50 ns"),
    ("test_memory_10_s1_x2", "smax_tm10s1_hold_end", "positive control: the end-hold copies (start passed to end) held 50 ns"),
    ("test_memory_10_s1_x2", "smax_tm10s1_hold_k", "positive control: the pins merged with start's request (ucmpi0 join, cond_br2, cond_br4) held 50 ns"),
    ("test_memory_10_s1_x2", "smax_tm10s1_ideal_na", "per-input ideal (variant i): n's and a_start's copies fall at their own acks + D (acks latched at the C-tree); merged pins at the normal fall"),
]


def run1(p):
    out, pend = [], []
    if not os.path.exists(p):
        return None
    for l in open(p, errors="replace"):
        if l.startswith("KWIN "):
            pend.append(int(re.search(r"win=(\d+)", l).group(1)))
        elif l.startswith("BENCHRES "):
            out.append(pend[0] if pend else None); pend = []
    return out


print("| route | experiment | run-1 windows ps per vector | delta vs base ps (per vector) | sum delta ps | errors |")
print("|---|---|---|---|---|---|")
for r, e, what in EXP:
    b, x = run1(G + r + "/smax_base/run.log"), run1(G + r + "/" + e + "/run.log")
    if x is None:
        print("| %s | %s | not run | | | |" % (r, what)); continue
    err = sum(1 for l in open(G + r + "/" + e + "/run.log", errors="replace") if "BFALL-ERROR" in l)
    v = open(G + r + "/" + e + "/log.txt").read()
    ok = re.search(r"^(PASS \d+/\d+)", v, re.M)
    d = [xi - bi for xi, bi in zip(x, b)]
    print("| %s | %s | %s | %s | %+d | %d (%s) |" % (r, what, ",".join(map(str, x)), ",".join("%+d" % y for y in d), sum(d), err, ok.group(1) if ok else "NO PASS"))
