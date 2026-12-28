#!/usr/bin/env python3
"""mk_results.py AN_TSV BF_TSV -- helper benchfall: the README's tables from bf_analyze.py's per-batch TSV (AN_TSV) and
benchfall.py table's per-route TSV (BF_TSV).  Call classes from the C (trips of the kernel's loop for each vector of the
suite's vector file, computed here from the C's loop bound; never from a run):
  while_loop_3   while (i*i < bound) i++         trips = smallest i >= 0 with i*i >= bound
  test_memory_10 for (i = 0; i < n - 1; i++)     trips = max(0, n - 1)
  test_memory_12 for (i = 0; i < N; i++), N = 4  trips = 4 (no operand)
  quadrec / varshift  for (i = 0; i < n; i++)    trips = max(0, n)   (operand 2; operand 1 is x); quadrec: its 7 vectors
                 with n <= 5 only (/tmp/bot/tmp/bf/vecq/quadrec_short.hex: vvp does not get through n = 33 / 64 / 256)
classes: 'trips 0', 'trips 1', 'trips >= 2'."""
import collections, csv, re, statistics as st, sys

R = "/tmp/bot/repo/"
VEC = {"while_loop_3": R + "research/data/suite/vec/while_loop_3.hex", "test_memory_10": R + "research/data/suite/vec/test_memory_10.hex",
       "test_memory_12": R + "research/data/suite/vec/test_memory_12.hex", "quadrec": "/tmp/bot/tmp/bf/vecq/quadrec_short.hex",
       "varshift": R + "kernels/varshift/vec.hex"}


def s32(h):
    v = int(h, 16)
    return v - (1 << 32) if v >= 1 << 31 else v


def operands(k):
    """[[operand ints] per call]"""
    L = open(VEC[k]).read().splitlines()
    if L and L[0].startswith("// benchvec"):
        words = int(re.search(r"words=(\d+)", L[0]).group(1))
        out, i = [], 0
        while i < len(L):
            if L[i].startswith("// call"):
                ops = []
                j = i + 1
                while len(ops) < words and j < len(L):
                    if not L[j].startswith("//"):
                        ops += [s32(x) for x in L[j].split()]
                    j += 1
                out.append(ops[:words])
            i += 1
        return out
    return [[s32(x) for x in l.split()] for l in L if l.strip() and not l.startswith("//")]


def trips(k, ops):
    if k == "while_loop_3":
        b, i = ops[0], 0
        while i * i < b:
            i += 1
        return i
    if k == "test_memory_10":
        return max(0, ops[0] - 1)
    if k == "test_memory_12":
        return 4
    if k in ("quadrec", "varshift"):
        return max(0, ops[1])
    raise KeyError(k)


def kname(route):
    return re.match(r"^(.*)_s(\d+)_(\w+)$", route).groups()


an = list(csv.DictReader((l for l in open(sys.argv[1]) if not l.startswith("#")), delimiter="\t"))
bf = list(csv.DictReader(open(sys.argv[2]), delimiter="\t"))
I = lambda x: int(x) if x not in (None, "", "-", "NA", "None") else None   # noqa: E731
TR = {k: [trips(k, o) for o in operands(k)] for k in VEC}

print("## Per route (run 1 of each vector; ps unless said)\n")
print("| route | corner | kwin base ns | bench fall out ns | delta ps | calls changed | clear path ps | calls whose request falls inside the window | NEG hold50: sum delta ns (calls lengthened) | slack of the fall, min over lengthened calls ns | req rise -> fall ns (min..max) | ack of the last input ns (which) |")
print("|---|---|---|---|---|---|---|---|---|---|---|---|")
byr = collections.defaultdict(list)
for r in an:
    byr[(r["route"], r["corner"])].append(r)
for b in sorted(bf, key=lambda r: (r["kernel"], int(r["seed"]) if r["seed"].isdigit() else 0, r["corner"] != "smax")):
    rows = byr.get((b["route"], b["corner"]), [])
    dh = [I(r["d_hold"]) for r in rows if I(r.get("d_hold")) is not None]
    sl = [I(r["slack_est"]) for r in rows if I(r.get("slack_est")) is not None and I(r.get("d_hold")) not in (None, 0)]
    sl0 = [I(r["slack_est"]) for r in rows if I(r.get("slack_est")) is not None]
    rf = [I(r["reqf_rel"]) for r in rows if I(r.get("reqf_rel")) is not None]
    la = [r["lastack"] for r in rows if r.get("lastack") not in (None, "-")]
    lan = sorted(set(x.split("@")[0] for x in la))
    lat = [int(x.split("@")[1]) for x in la]
    neg = "%.1f (%d of %d)" % (sum(dh) / 1000, sum(1 for x in dh if x > 0), len(dh)) if dh else "not run"
    ins = [I(r["reqf_rel"]) < I(r["win_base"]) for r in rows if I(r.get("reqf_rel")) is not None]
    insd = "%d of %d" % (sum(ins), len(ins)) if ins else "-"
    slk = ("%.1f" % (min(sl) / 1000)) if sl else (">= %.1f" % (min(sl0) / 1000) if sl0 and dh else "-")
    print("| %s | %s | %.3f | %s | %s | %s | %s | %s | %s | %s | %s | %s |" % (
        b["route"], b["corner"], int(b["kwin_ps"]) / 1000 if b["kwin_ps"] != "NA" else float("nan"),
        "%.3f" % (int(b["kwin_bf_ps"]) / 1000) if b["bf_status"] == "ok" else "refused: " + b["bf_status"],
        b["bf_delta_ps"], b["bf_changed"], b["bf_clrpath_ps"], insd, neg, slk,
        "%.1f..%.1f" % (min(rf) / 1000, max(rf) / 1000) if rf else "-",
        "%.1f..%.1f (%s)" % (min(lat) / 1000, max(lat) / 1000, ",".join(lan)) if lat else "-"))

print("\n## Per kernel, mean [min..max] over the seeds measured\n")
print("| kernel | form | corner | seeds | kwin base ns | bench fall out ns | change % | clear path ps (min..max) | NEG hold50 per lengthened call ns |")
print("|---|---|---|---|---|---|---|---|---|")
byk = collections.defaultdict(list)
for b in bf:
    if b["bf_status"] == "ok":
        byk[(b["kernel"], b["form"], b["corner"])].append(b)
for (k, f, c), bs in sorted(byk.items(), key=lambda x: (x[0][0], x[0][2] != "smax")):
    kb = [int(b["kwin_ps"]) / 1000 for b in bs]
    kc = [int(b["kwin_bf_ps"]) / 1000 for b in bs]
    ch = [100 * (int(b["kwin_bf_ps"]) / int(b["kwin_ps"]) - 1) for b in bs]
    cps = [int(x) for b in bs for x in b["bf_clrpath_ps"].split("..")]
    dh = [I(r["d_hold"]) for b in bs for r in byr.get((b["route"], c), []) if I(r.get("d_hold")) not in (None, 0)]
    print("| %s | %s | %s | %s | %.1f [%.1f..%.1f] | %.1f [%.1f..%.1f] | %+.3f [%+.3f..%+.3f] | %d..%d | %s |" % (
        k, f, c, ",".join(sorted(b["seed"] for b in bs)), st.mean(kb), min(kb), max(kb), st.mean(kc), min(kc), max(kc),
        st.mean(ch), min(ch), max(ch), min(cps), max(cps),
        "%.1f [%.1f..%.1f] (%d calls)" % (st.mean(dh) / 1000, min(dh) / 1000, max(dh) / 1000, len(dh)) if dh else "-"))

print("\n## Per call class (trips from the C; SLOW_MAX; pooled over the seeds measured)\n")
print("| kernel | class (trips in it) | calls x seeds | (a) ideal - base per call ps, mean [min..max] | (b1) clear path ps | (b2) req rise -> fall ns | NEG hold50 delta per call ns | slack of the fall ns (min) |")
print("|---|---|---|---|---|---|---|---|")
cls = collections.defaultdict(list)
for r in an:
    if r["corner"] != "smax":
        continue
    k, s, f = kname(r["route"])
    t = TR[k][int(r["batch"])]
    cls[(k, "trips 0" if t == 0 else "trips 1" if t == 1 else "trips >= 2")].append((r, t))
for (k, c), xs in sorted(cls.items()):
    di = [I(r["d_ideal"]) for r, _ in xs if I(r.get("d_ideal")) is not None]
    cp = [I(r["clr"]) for r, _ in xs if I(r.get("clr")) is not None]
    rf = [I(r["reqf_rel"]) for r, _ in xs if I(r.get("reqf_rel")) is not None]
    dh = [I(r["d_hold"]) for r, _ in xs if I(r.get("d_hold")) is not None]
    sl = [I(r["slack_est"]) for r, _ in xs if I(r.get("slack_est")) is not None and I(r.get("d_hold")) not in (None, 0)]
    ts = sorted(set(t for _, t in xs))
    print("| %s | %s (%s) | %d | %s | %s | %s | %s | %s |" % (
        k, c, ",".join(map(str, ts)), len(xs),
        "%+.0f [%+d..%+d]" % (st.mean(di), min(di), max(di)) if di else "-",
        "%d..%d" % (min(cp), max(cp)) if cp else "-", "%.1f..%.1f" % (min(rf) / 1000, max(rf) / 1000) if rf else "-",
        "%.1f [%.1f..%.1f] (%d runs)" % (st.mean(dh) / 1000, min(dh) / 1000, max(dh) / 1000, len(dh)) if dh else "-",
        "%.1f" % (min(sl) / 1000) if sl else ("none lengthened" if dh else "-")))
