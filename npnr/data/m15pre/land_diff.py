#!/usr/bin/env python3
# land_diff.py RESEARCH_TREE PORT_TREE [M14_TREE] -- m15pre check 5 (land.sh's reading part): research's v34.1d rule code at
# RESEARCH_TREE against what the C++ port (npnr-m15 = npnr-m14 + npnr-polf) assumed, which is the combined test tree
# PORT_TREE (runs/m15/res = ea5c9fd7c4c + sdf_unescape_all + kwin_start + research's polf patch b4472d82 + find_chains
# by name, emulated) plus the provisional parts that have no research code yet (rule F', elem_arc on LUT hops;
# repo/npnr/data/polf/README.md section 3).  Prints every point to re-align, numbered, each SAME / DIFFERS / NOT FOUND with
# the evidence (function-level diffs by ast).  Reads only.
import ast, difflib, os, re, sys

RT, PT = sys.argv[1], sys.argv[2]
MT = sys.argv[3] if len(sys.argv) > 3 else None
FILES = ["cells/verify/tighten.py", "research/tools/corner_audit.py", "research/tools/signoff_size.py",
         "research/tools/signoff_audit.py", "research/tools/corner_sdf.py", "cells/verify/arb_fork.py",
         "research/tools/inplace/size_io.py", "research/tools/inplace/size_step.sh", "research/tools/auto/merge_rules.py"]
pts = []          # (n, title, verdict, evidence lines)

def read(t, f):
    try:
        return open(os.path.join(t, f), encoding="utf-8", errors="replace").read()
    except OSError:
        return None

def funcs(src):
    """top-level and nested function defs: name -> source text (first definition wins)"""
    out = {}
    if src is None:
        return out
    try:
        tree = ast.parse(src)
    except SyntaxError:
        return out
    lines = src.splitlines()
    for node in ast.walk(tree):
        if isinstance(node, (ast.FunctionDef, ast.AsyncFunctionDef)) and node.name not in out:
            out[node.name] = "\n".join(lines[node.lineno - 1:node.end_lineno])
    return out

def udiff(a, b, na, nb, limit=60):
    d = list(difflib.unified_diff((a or "").splitlines(), (b or "").splitlines(), na, nb, lineterm="", n=1))
    return d[:limit] + (["... (%d more diff lines)" % (len(d) - limit)] if len(d) > limit else [])

def point(title, verdict, ev=()):
    pts.append((len(pts) + 1, title, verdict, list(ev)))

R = {f: read(RT, f) for f in FILES}
P = {f: read(PT, f) for f in FILES}
RF = {f: funcs(R[f]) for f in FILES if f.endswith(".py")}
PF = {f: funcs(P[f]) for f in FILES if f.endswith(".py")}
TI = "cells/verify/tighten.py"; CA = "research/tools/corner_audit.py"

print("## file level (research tree vs the port's combined test tree)")
for f in FILES:
    a, b = P[f], R[f]
    st = "missing in research" if b is None else ("SAME" if a == b else "DIFFERS")
    extra = ""
    if f.endswith(".py") and a is not None and b is not None and a != b:
        new = sorted(set(RF[f]) - set(PF[f])); gone = sorted(set(PF[f]) - set(RF[f]))
        chg = sorted(n for n in set(RF[f]) & set(PF[f]) if RF[f][n] != PF[f][n])
        extra = "; functions new %s, removed %s, changed %s" % (new or "-", gone or "-", chg or "-")
    print("  %-40s %s%s" % (f, st, extra))

# 1-2: the name orders (v34.1d part 1)
fc_r, fc_p = RF[TI].get("find_chains"), PF[TI].get("find_chains")
if fc_r is None:
    point("find_chains in sorted base-name order (compat name orders: line order canonical)", "NOT FOUND", ["no find_chains in research's tighten.py"])
else:
    srt = bool(re.search(r"for\s+\w+\s+in\s+sorted\(\s*links\s*\)", fc_r))
    point("find_chains in sorted base-name order (the C++ compat build's line order by name, COMPAT_CPYTHON_ORDER 0)",
          "SAME (sorted(links))" if srt else "DIFFERS: research's find_chains is not `for b in sorted(links)`",
          [l for l in udiff(fc_p, fc_r, "port/find_chains", "research/find_chains")])
calls = []
for f in FILES:
    s = R[f]
    if s is None or not f.endswith(".py"):
        continue
    for i, l in enumerate(s.splitlines(), 1):
        if "storage_nodes(" in l and not re.match(r"\s*def\s+storage_nodes", l):
            calls.append((f, i, l.strip(), "sorted(" in l))
uns = [c for c in calls if not c[3]]
point("sorted(storage_nodes()) at every use (the C++ set order canonical = sorted; res2 / the combined tree left it a set)",
      "SAME (every use sorted)" if calls and not uns else ("NOT FOUND (no storage_nodes call)" if not calls else
      "DIFFERS: %d use(s) not wrapped in sorted(): check each against the C++ walk seeds (rulec_level / Options::set_order)" % len(uns)),
      ["%s:%d %s %s" % (f, i, "[sorted]" if s_ else "[UNSORTED]", l[:150]) for f, i, l, s_ in calls])

# 3: polf (research polf_rule_f_polarity.patch b4472d82, ported in rulec_walk.cc / rulec_ctx.h)
ev = []; same = True
for n in ("arc_unateness", "shortest_to_pol", "audit_fastfall"):
    a, b = PF[TI].get(n), RF[TI].get(n)
    if b is None:
        same = False; ev.append("%s: NOT in research's tighten.py" % n); continue
    if a != b:
        same = False; ev += ["%s differs:" % n] + udiff(a, b, "port/" + n, "research/" + n)
point("polf (arc_unateness, shortest_to_pol, audit_fastfall's t_back) = research's polf patch b4472d82 as ported "
      "(rulec_walk.cc make_polsetup / shortest_to_pol, rulec_ctx.h Ctx::rule_f)",
      "SAME" if same else "DIFFERS (re-align rulec_walk.cc / rulec_ctx.h to the diffs below; elem_arc changes in "
      "shortest_to_pol are point 9)", ev)

# 4-8: rule F' (PROVISIONAL in the port: formal A124 condition 1, research frdiag.py)
fp_lines = []
for f in (TI, CA, "research/tools/signoff_size.py", "research/tools/signoff_audit.py"):
    s = R[f]
    if s is None:
        continue
    for i, l in enumerate(s.splitlines(), 1):
        if re.search(r"(?<![A-Za-z])F'(?![a-z])|(?<![A-Za-z])F\\'(?![a-z])|fprime|FPRIME|f_prime|F_PRIME|rule_fp", l):
            fp_lines.append("%s:%d %s" % (f, i, l.strip()[:170]))
fp_funcs = sorted(n for n in RF[TI] if re.search(r"fprime|fp_|f_prime|fill_before|fastrise", n, re.I) and n not in PF[TI])
if not fp_lines and not fp_funcs:
    for t in ("F' row key: the port writes `F' <line base>` (rule \"F'\")",
              "F' row text: \"N links filled (FASTRISE, rise) T reusable (its input's fall) R guard G margin M\"",
              "F' formula: t_fill = rise through the line (F's code, rise for fall); t_exit = T.early(src)[tail]; "
              "t_back = shortest_to_pol(tail RISE -> src FALL); margin = t_exit + t_back - t_fill - guard (0 at sign-off)",
              "F' gating: GATE_ONLY in the port (never sized; a negative row fails the exit code, as F's)",
              "F' gaps / vacuous lines: `F'?` gap of kind F'-unmeasured (several tap nets, chain not in the SDF, walk limit); "
              "an exhaustive no-path line is vacuous, no row"):
        point(t, "NOT FOUND in research's tree (no F' code yet): keep the port's provisional choice")
else:
    ev = ["research lines naming F' / fprime:"] + fp_lines[:40] + ["new research functions: %s" % (fp_funcs or "-")]
    for n in fp_funcs:
        ev += ["--- research %s:" % n] + RF[TI][n].splitlines()[:80]
    keys = [l for l in fp_lines if re.search(r"[\"']F'? ?\{|[\"']F' |\"F'\"|'F\\''", l)]
    point("F' row key and rule name (port: key `F' <line base>`, rule \"F'\")", "CHECK: compare with research's literals",
          keys[:12] or ["(no literal key found: read the functions below)"])
    txt = [l for l in fp_lines if re.search(r"filled|FASTRISE|reusable", l)]
    point("F' row text (port: \"N links filled (FASTRISE, rise) T reusable (its input's fall) R guard G margin M\"; "
          "rulec_rules.cc after F)", "CHECK: compare with research's text", txt[:12] or ["(no text literal found)"])
    point("F' formula (port: t_fill = rise through the line; t_exit = T.early(src)[tail]; t_back = "
          "shortest_to_pol(tail RISE -> src FALL); margin = t_exit + t_back - t_fill - guard)",
          "CHECK: read research's function(s) below against rulec_ctx.h Ctx::rule_fprime", ev)
    sized = [l for l in (R[CA] or "").splitlines() if re.search(r"SIZED_RULES|GATE_ONLY|GATING", l)]
    psized = [l for l in (P[CA] or "").splitlines() if re.search(r"SIZED_RULES|GATE_ONLY|GATING", l)]
    point("F' gating (port: GATE_ONLY, never sized; rulec_size.cc GATE_ONLY, rulec_verdict.cc)",
          "SAME (no change to these lines)" if sized == psized else "DIFFERS: corner_audit.py's rule lists moved",
          ["research: " + l.strip()[:170] for l in sized] + ["port:     " + l.strip()[:170] for l in psized])
    gaps = [l for l in fp_lines if re.search(r"unmeasured|F'\?|vacuous|no rule F walk|NA", l)]
    point("F' gaps and vacuous lines (port: `F'?` / F'-unmeasured; exhaustive no-path = no row)",
          "CHECK: compare with research's gap kinds", gaps[:12] or ["(no F' gap literal found)"])

# 9-10: elem_arc (PROVISIONAL: formal A124 condition 2)
ea_lines = []
for f in (TI, CA):
    s = R[f]
    if s is None:
        continue
    for i, l in enumerate(s.splitlines(), 1):
        if "elem_arc" in l:
            ea_lines.append("%s:%d %s" % (f, i, l.strip()[:170]))
pea = [l for l in (P[TI] or "").splitlines() if "elem_arc" in l]
if len(ea_lines) == len(pea) and RF[TI].get("shortest_to_pol") == PF[TI].get("shortest_to_pol"):
    point("elem_arc on LUT hops in shortest_to_pol (port: every hop through a SLICE_LUTX instance charged elem_arc = "
          "min over back[out] from the same instance)", "NOT FOUND in research's walk (the polf patch's elem_arc on forced "
          "elements only): keep the port's provisional LUT charge, or drop it (--no-elem-arc) if research does not take it",
          ea_lines[:10])
else:
    ev = ea_lines[:30]
    for n in ("elem_arc", "shortest_to_pol"):
        if n in RF[TI]:
            ev += ["--- research %s vs port:" % n] + udiff(PF[TI].get(n), RF[TI][n], "port/" + n, "research/" + n, 80)
    point("elem_arc on LUT hops (port: rulec_walk.cc shortest_to_pol(..., lut_min), LUT set = routed-netlist SLICE_LUTX)",
          "CHECK: research's walk changed: re-align the LUT test and the charge", ev)
    luts = [l for l in ea_lines if re.search(r"LUT|lut", l)]
    point("elem_arc's LUT set and minimum (port: SLICE_LUTX instances; min over every in-arc in the graph, not only "
          "driven inputs)", "CHECK", luts[:12] or ["(no LUT test next to elem_arc: read the diff of point 9)"])

# 11: the un-escape parts 1-2 (should be ours as written)
ue = []
for f in (TI, "research/tools/corner_sdf.py", "cells/verify/arb_fork.py"):
    a, b = PF.get(f, {}), RF.get(f, {})
    for n in ("unescape", "unesc", "_unesc", "unescape_name"):
        if n in a or n in b:
            ue.append("%s %s: %s" % (f, n, "SAME" if a.get(n) == b.get(n) else "DIFFERS"))
point("sdf_unescape parts 1-2 in research's tree (the C++ twins rulec_graph.cc unescape, rulec_round.cc unesc, rulec_arb.cc unesc)",
      "SAME" if ue and all(x.endswith("SAME") for x in ue) else "CHECK", ue or ["(no un-escape function found by name)"])

# 12: every other changed function of the REV-hashed rule files (each one the C++ may twin)
other = []
for f in FILES:
    if not f.endswith(".py") or R[f] is None or P[f] is None:
        continue
    for n in sorted(set(RF[f]) | set(PF[f])):
        if n in ("find_chains", "arc_unateness", "shortest_to_pol", "audit_fastfall", "elem_arc", "unescape", "unesc") or n in fp_funcs:
            continue
        if RF[f].get(n) != PF[f].get(n):
            other.append("%s %s: %s" % (f, n, "new" if n not in PF[f] else ("removed" if n not in RF[f] else "changed")))
point("other functions of the rule files that differ from the combined test tree (each needs a look for a C++ twin)",
      "NONE" if not other else "%d to read" % len(other), other[:60])

print("\n## points to re-align (port assumption -> research's code)")
for n, t, v, ev in pts:
    print("%2d. %s\n    -> %s" % (n, t, v))
    for e in ev:
        print("       " + e)
