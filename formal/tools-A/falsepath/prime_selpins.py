import json, sys
# map s1's select pins (by the net they read) onto another route's pins of the same cells
def load(p):
    m = list(json.load(open(p))["modules"].values())[0]
    names = {}
    for n, d in m["netnames"].items():
        for b in d["bits"]:
            names.setdefault(b, n)
    return m, names
ref, rnames = load(sys.argv[1]); P = "bridge_i.udut."
want = sys.argv[3].split(",")
nets = {}
for w in want:
    c, pin = w.split("/")
    bit = ref["cells"][P + c]["connections"][pin][0]
    nets[w] = rnames[bit]
tgt, tnames = load(sys.argv[2])
out = []
for w in want:
    c, pin = w.split("/")
    conns = tgt["cells"][P + c]["connections"]
    hit = [p for p, b in conns.items() if b and tnames.get(b[0]) == nets[w] and p.startswith("A")]
    assert len(hit) == 1, (w, nets[w], hit)
    out.append(c + "/" + hit[0])
print(",".join(out))
