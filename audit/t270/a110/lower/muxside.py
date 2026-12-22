"""muxside.py FILE.mlir...: in Dynamatic's handshake.mlir (output of --lower-cf-to-handshake, before materialize), flag a mux
input whose side (trueResult / falseResult of a cond_br) differs from the side of the control_merge input at the same
position. That is A110's signature (gy7: cmerge [.., %falseResult_33, %trueResult_32], mux3 [.., %trueResult_24, ..]).
Prints one line per file: hits, muxes checked."""
import re, sys
side = lambda v: "T" if v.startswith("%trueResult") else "F" if v.startswith("%falseResult") else None
for path in sys.argv[1:]:
    txt = open(path).read()
    cm = {m.group(1): [s.strip() for s in m.group(2).split(",")]
          for m in re.finditer(r"%\w+, (%index\w*) = control_merge \[([^\]]*)\]", txt)}
    hits, n = [], 0
    for m in re.finditer(r"(%\w+) = mux (%index\w*) \[([^\]]*)\][^\n]*handshake.name = \"(\w+)\"", txt):
        ins = [s.strip() for s in m.group(3).split(",")]
        c = cm.get(m.group(2))
        if c is None or len(c) != len(ins):
            continue
        n += 1
        for i, (a, b) in enumerate(zip(ins, c)):
            if side(a) and side(b) and side(a) != side(b):
                hits.append(f"{m.group(4)}[{i}]={a} vs cmerge {b}")
    print(f"{path}: hits={len(hits)} muxes={n} {'; '.join(hits)[:300]}")
