import sys; sys.path.insert(0, "/tmp/bot/speed/search")
from replay import *
dyn = load_dyn()
print("dyn tasks", len(dyn))
c = collections.Counter(); bad = []
for t in dyn:
    okJ = None
    for J in (4, 8, 2, 6, 3, 5, 1):
        res = dyn_policy(t, J, "today", "today")
        if res["unknown"]: continue
        if set(res["r"].tested) == set(t["rec"]) and res["E"] == t["E"] and res["FF"] == t["FF"]:
            okJ = J; break
    t["J"] = okJ
    c[okJ] += 1
    if okJ is None: bad.append(t)
print("J inferred:", c)
for t in bad[:15]:
    res = dyn_policy(t, 4, "today", "today")
    r = res["r"]
    print(t["req"], t["tid"], t["kernel"], t["seed"], t["status"], "E", t["E"], t["FF"], "rec", len(t["rec"]), "replay", res.get("E"), res.get("FF"), "unk", res.get("missing"), "runs", r.runs(),
          "extra_in_rec", sorted(set(t["rec"]) - set(r.tested))[:6])
