#!/usr/bin/env python3
"""test_derive_ro.py TREE [--neg] -- sosize v4: an A'j row's request-walk derivation (corner_audit.walk_derive, formal
A114 F2) must be made with the req_only its walk was made with.

rule_a_joined's capture walks ea / ef are wk(S, False[, floor]): walk_floor with req_only = req_pin (wk's default
ro=True; CA_JOINAWARE since 2026-11-17): a link C node seeded at a level reads its request pin alone. HEAD's derive()
calls for "own" and "cred" passed ro=False, so walk_derive re-read such a node over ALL its in-edges: when its c_next
(an acknowledge, a lap) reached it before its request, the re-read minimum was earlier than the walk's arrival and the
derivation raised -- a fail-closed on a correct walk (lfsr_s1's round-2 route: ulink_n52__0_folink.ctl.u.u/O6 at level 3
is 7074 from its request, 7007 from its c_next).

Part 1 (constructed walk, TREE's walk_floor / walk_derive): launch S/O; a link C node X/O (a stop, req_only X/I0) with
its c_next X/I1 at 1000 ps and its request X/I0 at 1067 ps; X/O -> C/I0 (100) -> C/O, the capture event, at level 1.
  a  the walk seeds X/O at 1067 (its request), C/O at 1167;
  b  walk_derive with the walk's req_only: no raise, X/O's only input is X/I0 (1067);
  c  walk_derive without req_only (HEAD's call): raises "X/O at level 1 is 1067, its inputs give 1000 (m)" -- the
     mechanism, 67 ps (a check on the tool, not on the caller);
  d  fail-closed stays: the walk's X/O arrival raised by 67 ps (1134) and derived with its own req_only: raises.
Part 2 (TREE's rule_a_joined, the caller): every derive(launch, (walk, preds), floor, ro, targets) call whose walk is
a variable pair assigned from wk(...) in rule_a_joined passes the same ro as that wk call (wk's default ro=True). Read
from the source (ast): HEAD's two calls (own, cred) pass False for walks made with the default -> FAIL; patched PASS.
--neg: part 1 d run WITHOUT the +67 ps (the injected mismatch removed): it must then not raise, so the test FAILS (the
check in d has teeth); part 2 is replaced by HEAD's two False arguments put back into the patched source text.
PASS / FAIL per check; exit 0 iff all PASS."""
import ast, copy, os, pathlib, sys, tempfile

tree, neg = pathlib.Path(sys.argv[1]).resolve(), "--neg" in sys.argv
sys.path.insert(0, str(tree / "research" / "tools"))
sys.path.insert(0, str(tree / "cells" / "verify"))
sys.argv = [sys.argv[0], os.path.join(tempfile.gettempdir(), "none.sdf")]
import skew                                       # noqa: E402
import corner_audit as CA                         # noqa: E402

res = []


def check(name, ok, why=""):
    res.append(ok)
    print("%s %s%s" % ("PASS" if ok else "FAIL", name, "" if ok else ": " + why))


ARCS = {("S/O", "X/I1"): 1000, ("S/O", "X/I0"): 1067, ("X/I0", "X/O"): 0, ("X/I1", "X/O"): 0,
        ("X/O", "C/I0"): 100, ("C/I0", "C/O"): 0}
E, BINC = {}, {}
for (a, b), w in ARCS.items():
    E.setdefault(a, []).append((b, w))
    BINC.setdefault(b, []).append((a, w))
STOPS, RO = {"S/O", "X/O"}, {"X/O": "X/I0"}
lv, pr = CA.walk_floor(skew, E, STOPS, BINC, set(), "S/O", False, set(), None, RO)
check("1a walk: X/O seeded from its request at level 1 (1067), C/O 1167",
      lv[1].get("X/O") == 1067 and lv[1].get("C/O") == 1167, "levels %s" % lv)


def derive(levels, ro):
    try:
        return CA.walk_derive(skew, E, STOPS, BINC, set(), "S/O", set(), levels, pr, None, ro, ["C/O"]), None
    except ValueError as ex:
        return None, str(ex)


d, ex = derive(lv, RO)
xo = [n for n in (d or {"n": []})["n"] if n[1] == "X/O"]
check("1b derivation with the walk's req_only: no raise, X/O's inputs = [X/I0 1067]",
      d is not None and len(xo) == 1 and [x for _, x in xo[0][4]] == [1067], ex or str(xo))
d, ex = derive(lv, None)
check("1c derivation without req_only (HEAD's call) raises 'is 1067, its inputs give 1000 (m)'",
      d is None and "X/O at level 1 is 1067, its inputs give 1000 (m)" in (ex or ""), ex or "no raise")
bad = copy.deepcopy(lv)
if not neg:
    bad[1]["X/O"] += 67                           # the injected +67 ps: the record no longer matches its inputs
d, ex = derive(bad, RO)
check("1d%s fail-closed stays: X/O recorded +67 ps (1134), derived with its own req_only, raises" % (" NEG" if neg else ""),
      d is None and "X/O at level 1 is 1134, its inputs give 1067 (m)" in (ex or ""), ex or "no raise")

src = (tree / "research" / "tools" / "corner_audit.py").read_text()
if neg:
    src = src.replace("own_d = derive(S, (ea, eap), None, True,", "own_d = derive(S, (ea, eap), None, False,") \
             .replace("derive(S, (ef, efp), floor, True,", "derive(S, (ef, efp), floor, False,")
fn = next(n for n in ast.walk(ast.parse(src)) if isinstance(n, ast.FunctionDef) and n.name == "rule_a_joined")


def ro_of(call):                                  # wk(launch, lng, floor=None, ro=True) -> its ro (an ast node / True)
    if len(call.args) >= 4:
        return ast.unparse(call.args[3])
    for k in call.keywords:
        if k.arg == "ro":
            return ast.unparse(k.value)
    return "True"


walks = {}                                        # "a, b" (target names of a wk() assignment) -> ro
for n in ast.walk(fn):
    if isinstance(n, ast.Assign) and isinstance(n.value, ast.Call) and getattr(n.value.func, "id", "") == "wk":
        walks[ast.unparse(n.targets[0]).strip("()")] = ro_of(n.value)
    if isinstance(n, ast.Assign) and isinstance(n.value, ast.IfExp) and isinstance(n.value.body, ast.Call) \
            and getattr(n.value.body.func, "id", "") == "wk":      # ef, efp = wk(S, False, floor) if floor else (ea, eap)
        walks[ast.unparse(n.targets[0]).strip("()")] = ro_of(n.value.body)
calls, bad2 = 0, []
for n in ast.walk(fn):
    if isinstance(n, ast.Call) and getattr(n.func, "id", "") == "derive" and len(n.args) >= 4 \
            and isinstance(n.args[1], ast.Tuple):
        w = ast.unparse(n.args[1]).strip("()")
        if w in walks:
            calls += 1
            if ast.unparse(n.args[3]) != walks[w]:
                bad2.append("derive(%s ...) ro=%s, its walk wk(...) ro=%s" % (w, ast.unparse(n.args[3]), walks[w]))
check("2%s rule_a_joined: each derivation of a wk() walk uses that walk's ro (%d call(s) checked)" % (
    " NEG" if neg else "", calls), calls >= 2 and not bad2, "; ".join(bad2) or "fewer than 2 calls found")
print("test_derive_ro%s (%s): %s" % (" NEG" if neg else "", tree, "PASS" if all(res) else "FAIL"))
sys.exit(0 if all(res) else 1)
