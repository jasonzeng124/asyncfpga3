#!/usr/bin/env python3
"""cmp.py MODE ROUTE ARM_A ARM_B [--show N] -- compare EVERY regular file the two arms left (work/MODE/ROUTE/ARM and the
RUNS tree runs/MODE_ROUTE_ARM, plus ARM.stdout), byte for byte after normalising only: the arm's tree path and runs path,
ISO timestamps, wall/cpu seconds, the rule_code / code_dirty tokens and code.txt (the arms' code differs by design),
the _walkc .so tag. Prints SAME/DIFF per file and a summary line."""
import os, re, sys, hashlib
V = "/tmp/bot/t273/v34"
mode, route, A, B = sys.argv[1:5]
show = int(sys.argv[sys.argv.index("--show") + 1]) if "--show" in sys.argv else 6
SKIP = {"code.txt", "time.txt"}
def norm(b, arm):
    try:
        s = b.decode()
    except UnicodeDecodeError:
        return b
    s = s.replace(f"{V}/runs/{mode}_{route}_{arm}", "RUNS").replace(f"{V}/{arm}/", "TREE/").replace(f"{V}/{arm}", "TREE")
    s = s.replace(f"{V}/work/{mode}/{route}/{arm}", "OUT")
    s = re.sub(r"\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d(\.\d+)?Z?", "TS", s)
    s = re.sub(r"rule_code=\w+", "rule_code=X", s); s = re.sub(r"code_dirty=\d", "code_dirty=X", s)
    s = re.sub(r"code_head=\w+", "code_head=X", s)
    s = re.sub(r"wall_s=\d+", "wall_s=X", s); s = re.sub(r"_walkc-[0-9a-f]{16}", "_walkc-TAG", s)
    s = re.sub(r"\b\d+(\.\d+)? ?s (wall|cpu)\b", "N s \\2", s)
    s = re.sub(r"(wall|elapsed|took|in) \d+(\.\d+)? ?s\b", "\\1 N s", s)
    s = re.sub(r"(\d+ nets), \d+ s\b", "\\1, N s", s)   # xray_delay wall seconds
    s = re.sub(r'"code": "[0-9a-f]{16}"', '"code": "X"', s)   # signoff_audit result.json: its tools' hash (differs by tree)
    return s.encode()
def files(arm):
    out = {}
    for root, tag in ((f"{V}/work/{mode}/{route}/{arm}", "out"), (f"{V}/runs/{mode}_{route}_{arm}", "runs")):
        for dp, dn, fn in os.walk(root):
            for f in fn:
                p = os.path.join(dp, f)
                rel = tag + "/" + os.path.relpath(p, root)
                if os.path.islink(p):
                    out[rel] = ("L", os.readlink(p)); continue
                out[rel] = ("F", p)
    so = f"{V}/work/{mode}/{route}/{arm}.stdout"
    if os.path.exists(so): out["stdout"] = ("F", so)
    return out
fa, fb = files(A), files(B)
same = diff = 0; rep = []
for k in sorted(set(fa) | set(fb)):
    if os.path.basename(k) in SKIP or k.endswith(".time"): continue   # .time: /usr/bin/time wall + cpu of a step
    if k not in fa or k not in fb:
        diff += 1; rep.append(f"ONLY-{'A' if k in fa else 'B'} {k}"); continue
    ta, pa = fa[k]; tb, pb = fb[k]
    if ta == "L" or tb == "L":
        na, nb = norm((pa if ta == "L" else "F").encode(), A), norm((pb if tb == "L" else "F").encode(), B)
        if na == nb: same += 1
        else: diff += 1; rep.append(f"DIFF-LINK {k}: {pa} | {pb}")
        continue
    ba, bb = open(pa, "rb").read(), open(pb, "rb").read()
    na, nb = norm(ba, A), norm(bb, B)
    if na == nb: same += 1; continue
    diff += 1
    la, lb = na.split(b"\n"), nb.split(b"\n")
    sa, sb = sorted(la), sorted(lb)
    kind = "ORDER-ONLY" if sa == sb else "DIFF"
    rep.append(f"{kind} {k} ({len(la)} vs {len(lb)} lines)")
    if kind == "DIFF":
        n = 0
        import difflib
        for l in difflib.unified_diff([x.decode(errors='replace') for x in la], [x.decode(errors='replace') for x in lb], lineterm="", n=0):
            if l.startswith(("---", "+++")): continue
            rep.append("    " + l[:300]); n += 1
            if n >= show: break
print("\n".join(rep))
print(f"SUMMARY {mode} {route} {A} vs {B}: files compared {same + diff}, SAME {same}, DIFFERENT {diff}")
