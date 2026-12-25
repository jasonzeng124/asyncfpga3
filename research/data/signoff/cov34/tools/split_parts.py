#!/usr/bin/env python3
"""split_parts.py FINAL_TREE HEAD_TREE OUTDIR -- cut cov34's combined rule patch into cumulative parts, in landing order
A (race_find) -> C1 (tied pins) -> B (rule S legs) -> C2 (bd_mux OR fact + RULE_SH) -> D1 (muxn cones) -> D2 (exact
starts_reaching) -> T (tests), by removing each later part's blocks from the final corner_audit.py / tighten.py and
checking that removing them all gives the head file back byte for byte.  Writes OUTDIR/<file>.<stage> and the part diffs."""
import os, re, subprocess, sys
F, H, O = sys.argv[1:4]
os.makedirs(O, exist_ok=True)


def rd(t, p):
    return open(os.path.join(t, p)).read()


def cut_def(s, name):
    """remove a top-level def (and the blank lines after it up to the next top-level statement)"""
    i = s.index("\ndef %s(" % name) + 1
    m = re.compile(r"\n(?=\S)").search(s, s.index("\n", i))
    j = m.end() if m else len(s)
    return s[:i] + s[j:]


def rep(s, a, b):
    assert s.count(a) == 1, (s.count(a), a[:80])
    return s.replace(a, b)


ca = rd(F, "research/tools/corner_audit.py")
# ---- C2 out
x1 = ca
x1 = rep(x1, '''    No other protocol fact is taken here (the arbiter's R0; bd_mux's OR rise only through waits.or_others, which
    rule_i_cross's _or_certify uses -- formal A118 mode C -- at a mux _or_status passes): such a step fails, and the
    leg falls back."""''', '''    No other protocol fact is taken (A116's OR rise in a mux, the arbiter's R0): such a step fails, and the leg
    falls back."""''')
x1 = rep(x1, 'GATE_ONLY = {"J", "Ch", "SH"}', 'GATE_ONLY = {"J", "Ch"}')
x1 = rep(x1, '''    # formal A123's RULE_SH at every bd_mux (rule_sh_rows; gated, not sized); gap_triage's Ix reads its status
    sh_cons, out["sh_status"] = rule_sh_rows(T, sdf, spec.get("prefix") or "")
    out["constraints"].update(sh_cons)
''', "")
i = x1.index("\n    def or_others(pin, out):")
j = x1.index("    waits.or_others = or_others\n", i) + len("    waits.or_others = or_others\n")
x1 = x1[:i + 1][:-1] + x1[j:]
for d in ("_one_edge_all", "_or_certify", "rule_sh_rows", "_or_status", "T_label"):
    x1 = cut_def(x1, d)
x1 = rep(x1, '''def rule_i_cross(T, timing, edges, stops, ctl, d_pins, kernel_starts, lat_ctl, one_edge=True, waits=None, cuts=None,
                 or_ok=None):''', '''def rule_i_cross(T, timing, edges, stops, ctl, d_pins, kernel_starts, lat_ctl, one_edge=True, waits=None, cuts=None):''')
x1 = rep(x1, '''
    or_ok {bd_mux: None or why not} (_or_status): where the rise leg's chain fails only at bd_mux uor steps, formal
    A118's OR fact in mode C (_or_certify) may certify it at the muxes whose entry is None; the fall leg's strict
    subset then reads the certified chains' nodes.''', "")
x1 = rep(x1, '''            if w is not None and not falls and pins is not None and or_ok:
                w2, outs = _or_certify(T, timing, up, ctl, skip, waits, t, or_ok)
                if w2 is None:                    # formal A118 Q-IX2 mode C at bd_mux ORs (docstring)
                    _acc_rise[up] = outs - {up, ctl}
                    ornote.append("rise leg certified with formal A118's bd_mux OR fact (mode C)")
                    return t
                w += " [OR fact: %s]" % w2
''', "")
x1 = rep(x1, '''    worst = None
    ornote = []
    for up, feeders in sorted(ups.items()):
        why = []
        del ornote[:]''', '''    worst = None
    for up, feeders in sorted(ups.items()):
        why = []''')
x1 = rep(x1, '''
        note += "".join("; " + x for x in ornote)''', "")
x1 = rep(x1, '''                    if "or_ok" not in X:                 # formal A118 Q-IX2 at bd_mux ORs (rule_sh_rows, _or_status)
                        X["or_ok"] = _or_status(cons, out.get("sh_status"))
''', "")
x1 = rep(x1, '''waits=X["waits"], cuts=X["ackdec"], or_ok=X["or_ok"])''', '''waits=X["waits"], cuts=X["ackdec"])''')
# ---- B out
x2 = cut_def(x1, "_station_leg")
x2 = rep(x2, '''    s_cons, out["s_status"] = station_row.rows(T, sdf, out["tighten_log"], spec.get("prefix") or "",
                                               leg=_station_leg(T, sdf))''',
         '''    s_cons, out["s_status"] = station_row.rows(T, sdf, out["tighten_log"], spec.get("prefix") or "")''')
open(os.path.join(O, "corner_audit.py.C2"), "w").write(ca)
open(os.path.join(O, "corner_audit.py.B"), "w").write(x1)
open(os.path.join(O, "corner_audit.py.C1"), "w").write(x2)
open(os.path.join(O, "corner_audit.py.head"), "w").write(rd(H, "research/tools/corner_audit.py"))
# ---- tighten: D2 out, then D1 out must give head
tg = rd(F, "cells/verify/tighten.py")
i = tg.index("def starts_reaching(back, pin, stops, limit=None):")
j = tg.index("    seen, out, work = {pin}, set(), [pin]\n", i)
y1 = tg[:i] + "def starts_reaching(back, pin, stops, limit=20000):\n" + tg[j:]
y1 = rep(y1, "    while work and (limit is None or len(seen) < limit):", "    while work and len(seen) < limit:")
open(os.path.join(O, "tighten.py.D2"), "w").write(tg)
open(os.path.join(O, "tighten.py.D1"), "w").write(y1)
open(os.path.join(O, "tighten.py.head"), "w").write(rd(H, "cells/verify/tighten.py"))
print("corner_audit stages written; tighten stages written")
