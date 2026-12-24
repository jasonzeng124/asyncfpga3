import sys; sys.path.insert(0, "/tmp/bot/speed/search")
from replay import *
ours = load_ours()
print("our tasks", len(ours))
c = collections.Counter(); bad = []
for t in ours:
    okJ = None
    rowset = collections.Counter((r[0], int(r[1])) for r in t["rows"])
    for J in (2, 4, 3, 1, 6, 8):
        res = our_policy(t, J, "today")
        if res["unknown"]: continue
        if res["E"] == t["E"] and res["FF"] == t["FF"] and set(res["r"].tested) == set(rowset):
            okJ = J; break
    t["J"] = okJ; c[okJ] += 1
    if okJ is None: bad.append(t)
print("J inferred:", c)
cc = collections.Counter()
for t in bad:
    res = our_policy(t, 2, "today")
    rowset = set((r[0], int(r[1])) for r in t["rows"])
    why = "unknown" if res["unknown"] else ("edge" if (res["E"], res["FF"]) != (t["E"], t["FF"]) else "runset")
    cc[(t["req"], why)] += 1
    if len([1 for k in cc if k[1]==why]) <= 3 and cc[(t["req"], why)] == 1:
        print(t["req"], t["tid"], t["kernel"], t["seed"], "rec E", t["E"], t["FF"], "runs", t["runs"], len(rowset), "| replay", res.get("E"), res.get("FF"), res.get("missing"), "| L", t["L"][:8], len(t["L"]),
              "| rec-replay", sorted(rowset - set(res["r"].tested))[:5], "replay-rec", sorted(set(res["r"].tested) - rowset)[:5])
print(cc)
