import sys, json, pathlib
sys.path.insert(0, "/tmp/bot/tmp/wt_pf/cells/verify")
sys.argv = [sys.argv[0], sys.argv[1]] + sys.argv[2:]
import tighten as T
unate = T.arc_unateness(pathlib.Path(sys.argv[1]))
j = json.load(open(sys.argv[2]))
top = list(j["modules"].values())[0]
cells = T.canon_routed_cells(top["cells"])
pins = [l.strip().lstrip("#").strip() for l in open(sys.argv[3]) if l.startswith("#    ")]
pins = ["bridge_i.udut." + p if not p.startswith("bridge_i") else p for p in pins]
for a, b in zip(pins, pins[1:]):
    ia, ib = T.pin_split(a)[0], T.pin_split(b)[0]
    if ia == ib:
        c = cells.get(ia, {})
        init = c.get("parameters", {}).get("INIT", "?")
        orig = {k: v for k, v in c.get("attributes", {}).items() if k.startswith("X_ORIG_PORT")}
        print("cell", ia.replace("bridge_i.udut.", ""), T.pin_split(a)[1], "->", T.pin_split(b)[1], "unate", unate.get((a, b)), "INIT", init[-16:] if init != "?" else "?", c.get("type"), orig.get("X_ORIG_PORT_" + T.pin_split(a)[1]))
