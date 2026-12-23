#!/usr/bin/env python3
"""Mutation tests (T272 helper f). For each mutation: copy the Signoff file (auditor's copy in proj, Mathlib header
swapped), apply ONE textual change inside ONE named declaration, elaborate it standalone with `lake env lean`, and
report whether Lean rejects it (KILLED = good) and where. Usage: mutate.py <proj> <outdir>"""
import os, re, subprocess, sys
P, OUT = sys.argv[1], sys.argv[2]
LEAN = os.path.expanduser("~/.elan/toolchains/leanprover--lean4---v4.35.0/bin")
M = [  # (id, file, declaration, old, new, count-in-decl (0 = all))
 ("S1", "Starts", "posthoc_overstates", "m 0 + c 0 = 200", "m 0 + c 0 = 201", 1),
 ("S2", "Starts", "posthoc_overstates", "sound Finset.univ Finset.univ_nonempty m c = -50", "sound Finset.univ Finset.univ_nonempty m c = -49", 1),
 ("S3", "Starts", "sizer_ships_negative", "(m 100) c = -290", "(m 100) c = -289", 1),
 ("S4", "Starts", "sizer_ships_negative", "m 100 0 + c 0 = 0", "m 99 0 + c 0 = 0", 1),
 ("S5", "Starts", "posthoc_exact_of_gap", "(hgap : ∀ i ∈ S, i ≠ i0 → m i0 + c i0 ≤ m i)", "(hgap : ∀ i ∈ S, i ≠ i0 → m i0 ≤ m i)", 1),
 ("S6", "Starts", "prune_exact", "m i < m i0 + c i0", "m i < m i0", 0),
 ("S7", "Starts", "sound_bound", "(hT : ∀ i ∈ S, m i + c i ≤ T i)", "(hT : ∀ i ∈ S, m i ≤ T i)", 1),
 ("I1", "Ix", "c2_waits", "0x00E8", "0x00EA", 0),
 ("I2", "Ix", "link_ctl_waits", "0x00B2", "0x00B3", 0),
 ("I3", "Ix", "arbiter_waits", "0xFFF0FFB2", "0xFFF2FFB2", 0),
 ("I4", "Ix", "mux_join_waits", "0x0000AE08", "0x0000AE0A", 0),
 ("I5", "Ix", "or_waits", "0xE", "0x8", 0),
 ("I6", "Ix", "station_waits", "0x0C0C0C0C", "0x0C0D0C0C", 0),
 ("I7", "Ix", "steer_waits", "0x22222222", "0x22222223", 0),
 ("I8", "Ix", "c4_waits", "0x00000000FFFE8000", "0x00000000FFFE8008", 0),
 ("I9", "Ix", "fallback_misses", "some 6000", "some 6001", 1),
 ("I10", "Ix", "fallback_misses", "some 200", "some 199", 1),
 ("I11", "Ix", "exArc", "| 1, 3 => some 100", "| 1, 3 => some 3000", 1),
 ("I12", "Ix", "preq_ignores_pack", "(0x0C0C0C0C : ℕ).testBit (m ^^^ 1)", "(0x0C0C0C0C : ℕ).testBit (m ^^^ 2)", 1),
 ("I13", "Ix", "delay_waits", "¬ Needs 2 0x8 (fx []) 0 false true", "Needs 2 0x8 (fx []) 0 false true", 1),
 ("C1", "Corner", "critical_pair_credit_unsound", "tR δ - tD δ = -40", "tR δ - tD δ = -41", 1),
 ("C2", "Corner", "join_breaks_interior", "joinMargin (1 / 2) = -90", "joinMargin (1 / 2) = -89", 1),
 ("C3", "Corner", "critical_pair_credit_unsound", "marginB_critical = 50", "marginB_critical = 51", 1),
 ("C4", "Corner", "join_dip_bound", "- |q1 - q2| / 4", "- |q1 - q2| / 5", 1),
 ("W1", "Walks", "offpath_join_breaks", "laterPin (1 / 2) - dataE (1 / 2) = -80", "laterPin (1 / 2) - dataE (1 / 2) = -79", 1),
 ("W2", "Walks", "cross_dip_le", "(u + v) / 4", "(u + v) / 5", 1),
 ("W3", "Walks", "chord_join_cross", "(max D₁ D₂ + (f₁ 0 - f₂ 0) * (f₂ 1 - f₁ 1) / ((f₁ 0 - f₂ 0) + (f₂ 1 - f₁ 1)))", "(max D₁ D₂ + (f₁ 0 - f₂ 0) * (f₂ 1 - f₁ 1) / ((f₁ 0 - f₂ 0) + (f₂ 1 - f₁ 1)) / 2)", 1),
 ("R1", "Credit", "interior_leader", "inB (1 / 2) - inA (1 / 2) = 90", "inB (1 / 2) - inA (1 / 2) = 91", 1),
 ("R2", "Credit", "credit_readings", "(hDF : 0 ≤ DF)", "(hDF : True)", 1),
]
DECL = re.compile(r"^(theorem|def|noncomputable def|lemma|instance)\s", re.M)
res = []
for mid, mod, decl, old, new, cnt in M:
    src = open(os.path.join(P, "Formal/Signoff/%s.lean" % mod)).read()
    m = re.search(r"^(?:noncomputable )?(?:theorem|def) %s\b" % re.escape(decl), src, re.M)
    assert m, (mid, decl)
    nxt = DECL.search(src, m.end())
    end = nxt.start() if nxt else len(src)
    body = src[m.start():end]
    n = body.count(old)
    assert n >= 1, (mid, "old text not in decl", old)
    body2 = body.replace(old, new) if cnt == 0 else body.replace(old, new, cnt)
    msrc = src[:m.start()] + body2 + src[end:]
    if mod == "Credit":   # Credit imports Walks (unchanged, built)
        pass
    f = os.path.join(OUT, "%s_%s_%s.lean" % (mid, mod, decl))
    open(f, "w").write(msrc)
    r = subprocess.run(["lake", "env", "lean", f], cwd=P, capture_output=True, text=True,
                       env=dict(os.environ, PATH=LEAN + ":" + os.environ["PATH"], LEAN_NUM_THREADS="1"), timeout=1800)
    errs = [l for l in (r.stdout + r.stderr).splitlines() if re.search(r"(^|: )error", l)]
    killed = r.returncode != 0 or bool(errs)
    first = errs[0].split(os.sep)[-1][:160] if errs else ""
    line = "%-4s %-7s %-30s %-8s replaced %d x: %r -> %r | %s" % (mid, mod, decl, "KILLED" if killed else "SURVIVED",
                                                                    n if cnt == 0 else cnt, old, new, first)
    print(line, flush=True)
    res.append(line)
open(os.path.join(OUT, "RESULTS.txt"), "w").write("\n".join(res) + "\n")
