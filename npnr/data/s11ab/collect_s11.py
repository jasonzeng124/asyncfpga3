#!/usr/bin/env python3
"""collect_s11.py [--rows OUT.tsv] [--nextpnr SHA16] RESULTS_DIR [RESUME_DIR ...] -- np_s11a's judge: the kernel-only static table per arm
(base / abc9 / depth), every gate re-derived fail-closed from the row's ONE result line (as research/data/v34/collect_v34.py
re-derives CLEAN), then research's decision rule (research/data/synth11/PREDICTION.md) for each arm against base.

RESULTS_DIR: results/np_np_s11a as claude/cluster has it (TASK/<arm>_r<row>/result.txt), or a desktop OUT dir
(<arm>_r<row>/result.txt).  A later dir (a resume part) may give a row only where the earlier ones left it without a
verdict (TIMEOUT / NOT-STARTED / no result.txt); any other duplicate is refused (exit 1, nothing judged).
--fixes A,B,C (np_s11b: dsp_noload_arc,rmon_noesc; np_s11c: + annot_noload_arc): a row's fix level is how many of the
named judge-fix patches it carries.  A later part's row with a higher level may also replace an earlier
NOT-A-BOARD-ROUTE / FLOW-FAILED row, or one whose SDF annotation gate warned (annot_smax / annot_meas not DONE/0: the
failure annot_noload_arc addresses); each replacement is listed.  s11_head / flow_code may differ between fix levels
(one value per level), and s11_patches are compared without the fixes.

--extend-s11c RESULTS_DIR [RESUME_DIR ...]: only np_s11d's 88 new rows as input. Require the exact seed pairs in
pack_s11d.tsv, then combine them with the frozen CLEAN base/abc9 rows in rows_s11c.tsv. Depth is final at four seeds.

A row is CLEAN iff: status PASS, clean=CLEAN, so_slow and so_fast CLEAN(...), rj CLEAN with rj_code = rule_code,
verdict_smax / verdict_meas PASS with kwin_smax_status / kwin_meas_status ok, nextpnr = --nextpnr (else one value on
every row), code_dirty=0, flow_dirty=0
(collect_v34.py's checks), AND the s11 gates: s11_arm = the row's arm, s11t=applied (the judge fixes in), lane2_synth_json and runt_busy_flop in s11_patches (the abc9 monitor fixes), the arm's text
in yosys (s11_synth = arm) and in every build's log (s11_armlog n/n, base 0/n), annot_smax and annot_meas DONE/0 (SDF
annotation, 0 warning lines), bits=EQUIVALENT, ctl_fail=ok and ctl_flip=ok.  Every row must carry the same s11_head,
s11_patches, rule_code and flow_code.  Reported, not gated: sizer=rulec:N/M (N < M: the in-process round fell back to
research's Python step), s11_rev34, s11_rss_mb, s11_threads, wall_s.
"""
import sys, os, re, glob, math, collections, csv, statistics as st
from pathlib import Path

NPNR = set()   # --nextpnr SHA16 (m14's, given at filing), else the one value every row carries
ARMS = ("base", "abc9", "depth")
KIND = {"varshift": "bit-manipulation", "xorshift": "bit-manipulation", "crcu8": "bit-manipulation", "bit_count": "bit-manipulation",
        "fold64": "wide arithmetic", "collatz64": "wide arithmetic",
        "branchloop": "control-heavy", "lfsrfind": "control-heavy", "xbingcd": "control-heavy", "binary_search": "control-heavy",
        "memsum": "memory", "gather": "memory", "if_loop_1": "memory",
        "horner": "DSP / divider", "digitdiv": "DSP / divider", "countloop": "counted loop"}
NOVERDICT = ("TIMEOUT", "NOT-STARTED")

args = sys.argv[1:]
extend = "--extend-s11c" in args
if extend:
    args.remove("--extend-s11c")
    ARMS = ("base", "abc9")
    NPNR.add("aea5366f9f929858")
rows_out = None
FIXES = []   # --fixes A,B: judge-fix patches a later part carries (np_s11b: dsp_noload_arc,rmon_noesc)
while args[:1] in (["--rows"], ["--nextpnr"], ["--fixes"]):
    if args[0] == "--rows":
        rows_out = args[1]
    elif args[0] == "--fixes":
        FIXES = [x for x in args[1].split(",") if x]
    else:
        NPNR.add(args[1])
    args = args[2:]
# --fixes: a row's fix level is how many named fixes its s11_patches carry; a row with all of them is FIXED.  Its tree
# differs from the earlier parts' only by those patches (judge files: cells/gls, the annotation gate), so s11_head and
# flow_code may take one value per level, and s11_patches are compared without the fixes.  A row in a later dir with a
# higher level may replace an earlier row that failed one of the ways those fixes address (superseded()), besides a row
# without a verdict; every replacement is listed.  Without --fixes nothing changes.
SUPERSEDABLE = ("NOT-A-BOARD-ROUTE", "FLOW-FAILED")


def level(line):
    pt = (re.search(r"\bs11_patches=(\S+)", line) or [None, ""])[1]
    return sum((x + ":") in pt for x in FIXES)


def fixed(line):
    return bool(FIXES) and level(line) == len(FIXES)


def superseded(prev):
    """an earlier row's failure that a judge fix addresses: SUPERSEDABLE status, or the annotation gate warned"""
    if any(prev.startswith("status=" + s) for s in SUPERSEDABLE):
        return True
    k = dict(re.findall(r"(\w+)=(\S+)", prev.split(" || ", 1)[0]))
    return any(k.get(c, "DONE/0") != "DONE/0" for c in ("annot_smax", "annot_meas"))


def strip_fixes(pt):
    return ",".join(x for x in pt.split(",") if x.split(":")[0] not in FIXES)


if extend and (FIXES or NPNR != {"aea5366f9f929858"}):
    sys.exit("the extension uses the np_s11c toolchain and no judge replacements")
replaced = []
if not args:
    sys.exit(__doc__)


def kv(line):
    head = line.split(" || ", 1)[0]
    return dict(re.findall(r"(\w+)=(\S+)", head)), (line.split(" || suite: ", 1) + [""])[1]


got = {}
for d in args:
    fs = glob.glob(os.path.join(d, "*", "*", "result.txt")) + glob.glob(os.path.join(d, "*", "result.txt"))
    for f in sorted(fs):
        m = re.match(r"(base|abc9|depth)_r(\d+)$", os.path.basename(os.path.dirname(f)))
        if not m:
            continue
        key = (m.group(1), int(m.group(2)))
        if key[0] not in ARMS:
            sys.exit("unexpected arm in extension: " + f)
        line = open(f).readline().strip()
        if key in got:
            prev = got[key]["line"]
            if any(prev.startswith("status=" + s) for s in NOVERDICT):
                pass
            elif level(line) > level(prev) and superseded(prev):
                replaced.append("%s_r%d: %s -> %s" % (key + (prev.split()[0], line.split()[0])))
            elif FIXES and any(line.startswith("status=" + s) for s in NOVERDICT) and superseded(prev):
                # a later part filed to re-run this row left it without a verdict (TIMEOUT / NOT-STARTED): the row is
                # pending (WAITING) until a part gives it a verdict; the earlier failure no longer stands
                replaced.append("%s_r%d: %s -> %s (pending)" % (key + (prev.split()[0], line.split()[0])))
            else:
                sys.exit("duplicate row %s_r%d: %s and %s (only a row left without a verdict%s may be given again)" % (
                    key + (got[key]["src"], f, ", or a %s / annotate-warned row by a row with more of --fixes %s" % ("/".join(SUPERSEDABLE), ",".join(FIXES)) if FIXES else "")))
        got[key] = dict(line=line, src=f)
if not got:
    sys.exit("no rows under " + " ".join(args))

ident = collections.defaultdict(collections.Counter)
for (a, n), g in got.items():
    k, _ = kv(g["line"])
    if any(g["line"].startswith("status=" + s) for s in NOVERDICT):
        continue   # a row without a verdict has nothing to compare (a NOT-STARTED row never built a tree)
    grp = "+fixes%d" % level(g["line"]) if level(g["line"]) else ""
    for c in ("s11_head", "s11_patches", "rule_code", "flow_code", "nextpnr"):
        if c in k:
            v = strip_fixes(k[c]) if c == "s11_patches" else k[c]
            ident[c + grp if c in ("s11_head", "flow_code") and FIXES else c][v] += 1
mixed = {c: dict(v) for c, v in ident.items() if len(v) > 1}
if not NPNR:
    NPNR.update(v for v in ident["nextpnr"] if v != "NA")


def verdict(arm, line):
    k, suite = kv(line)
    st_ = k.get("status", "NONE")
    if any(st_.startswith(s) for s in NOVERDICT) or st_ == "NONE":
        return "WAITING", st_, k
    if st_ == "FLOW-FAILED":
        return "FLOW-FAILED", "flow-failed:" + line.split("status=FLOW-FAILED", 1)[-1].strip()[:120], k
    sk = dict(re.findall(r"(\w+)=(\S+)", suite))
    al = k.get("s11_armlog", "0/0").split("/")
    chk = [("status", st_ == "PASS"), ("clean", k.get("clean") == "CLEAN"),
           ("so_slow", k.get("so_slow", "").startswith("CLEAN(")), ("so_fast", k.get("so_fast", "").startswith("CLEAN(")),
           ("rj", k.get("rj") == "CLEAN"), ("rj_code", k.get("rj_code") == k.get("rule_code") and k.get("rule_code") not in (None, "NA")),
           ("verdict_smax", k.get("verdict_smax", "").startswith("PASS")), ("kwin_smax", k.get("kwin_smax_status") == "ok"),
           ("verdict_meas", k.get("verdict_meas", "").startswith("PASS")), ("kwin_meas", k.get("kwin_meas_status") == "ok"),
           ("nextpnr", k.get("nextpnr") in NPNR), ("code_dirty", k.get("code_dirty") == "0"), ("flow_dirty", k.get("flow_dirty") == "0"),
           ("s11_arm", k.get("s11_arm") == arm), ("s11t", k.get("s11t") == "applied"),
           ("s11_npa", "lane2_synth_json:" in k.get("s11_patches", "") and "runt_busy_flop:" in k.get("s11_patches", "")),
           ("s11_synth", k.get("s11_synth") == arm),
           ("s11_armlog", len(al) == 2 and al[1].isdigit() and int(al[1]) > 0 and al[0] == (al[1] if arm != "base" else "0")),
           ("annot_smax", k.get("annot_smax") == "DONE/0"), ("annot_meas", k.get("annot_meas") == "DONE/0"),
           ("bits", sk.get("bits") == "EQUIVALENT"), ("ctl", sk.get("ctl_fail") == "ok" and sk.get("ctl_flip") == "ok")]
    bad = [c for c, ok in chk if not ok]
    if not bad:
        return "CLEAN", "-", k
    why = k.get("why", "-")
    return "NOT-CLEAN", (why + ";" if why not in ("-", None) else "") + "collect:" + ",".join(bad), k


def num(x):
    try:
        return float(x)
    except (TypeError, ValueError):
        return None


def area(k, f):
    m = re.search(r"(?:^|,)%s:(\d+)" % f, k.get("area", ""))
    return int(m.group(1)) if m else None


R = []
for (a, n), g in sorted(got.items(), key=lambda x: (x[0][1], ARMS.index(x[0][0]))):
    c, w, k = verdict(a, g["line"])
    sz = re.match(r"rulec:(\d+)/(\d+)", k.get("sizer", ""))
    R.append(dict(arm=a, row=n, kernel=k.get("kernel", "?"), form=k.get("form", "?"), seed=k.get("seed", "?"), clean=c, why=w,
                  kwin=num(k.get("kwin_smax_ps")), kwin_meas=num(k.get("kwin_meas_ps")), k_lut=area(k, "k_lut"),
                  k_dline=area(k, "k_dline_lut"), classes=k.get("classes", "NA"), sizer=k.get("sizer", "NA"),
                  inproc="ok" if sz and sz.group(1) == sz.group(2) and int(sz.group(2)) > 0 else "FELL-BACK" if sz else "NA",
                  annot="%s,%s" % (k.get("annot_smax", "NA"), k.get("annot_meas", "NA")), synth=k.get("s11_synth", "NA"),
                  luts=k.get("s11_luts", "NA"), rss=k.get("s11_rss_mb", "NA"), wall=k.get("wall_s", "NA"),
                  bits=kv(g["line"])[1].split("bits=")[-1].split()[0] if "bits=" in g["line"] else "NA"))
if extend:
    # A changed task file changes the flow hash. Check the extension as one tree before merging its scores,
    # never as replacement rows for the four-seed experiment.
    data = Path(__file__).resolve().parent
    expected = {}
    for entry in (data / "pack_s11d.tsv").read_text().splitlines():
        if not entry or entry.startswith("#"):
            continue
        _, arm, row, kernel, form, seed, _ = entry.split()
        expected[arm, int(row)] = (kernel, form, seed)
    if got.keys() != expected.keys():
        sys.exit("extension row mismatch: missing %s, extra %s" % (sorted(expected.keys() - got.keys()), sorted(got.keys() - expected.keys())))
    patches = ("synth_arm:217d839b149f,sdf_unescape_all:b97ee4f4bf19,kwin_start:6d94778d5c93,"
               "lane2_synth_json:34b7d378027a,runt_busy_flop:6710c9af7e3b,dsp_noload_arc:8c5c89da8753,"
               "rmon_noesc:8e67e7d7d8d8,annot_noload_arc:7f18fa3f401e,seed58:a81ef7bc7323,v34_tc:m14")
    for r in R:
        key = r["arm"], r["row"]
        if r["clean"] == "WAITING":
            sys.exit("extension pending: %s_r%d" % key)
        if (r["kernel"], r["form"], r["seed"]) != expected[key]:
            sys.exit("wrong kernel/form/seed for %s_r%d" % key)
        k, _ = kv(got[key]["line"])
        if (k.get("row") != str(r["row"]) or k.get("rule_code") != "a95eb1adeb50" or
                k.get("nextpnr") not in NPNR or k.get("s11_head") != "e317579cdcbf" or k.get("flow_code") != "fd1dc5bbbb94" or
                k.get("s11_patches") != patches):
            sys.exit("wrong extension provenance for %s_r%d" % key)
        if r["clean"] == "CLEAN" and (not r["kwin"] or not r["k_lut"]):
            sys.exit("missing extension timing or area for %s_r%d" % key)
    with (data / "rows_s11c.tsv").open() as frozen:
        for r in csv.DictReader(frozen, dialect="excel-tab"):
            if r["arm"] not in ARMS:
                continue
            if r["clean"] != "CLEAN":
                sys.exit("expected the frozen all-CLEAN four-seed comparison")
            for col in ("row", "kwin", "kwin_meas", "k_lut", "k_dline"):
                r[col] = int(r[col])
            R.append(r)
    print("np_s11d: 88 paired-arm rows plus 128 frozen np_s11c rows; tree below describes the extension only")
cols = ["arm", "kernel", "form", "seed", "row", "clean", "why", "kwin", "kwin_meas", "k_lut", "k_dline", "classes", "bits",
        "annot", "synth", "luts", "sizer", "inproc", "rss", "wall"]
if rows_out:
    with open(rows_out, "w") as fo:
        fo.write("\t".join(cols) + "\n")
        for r in R:
            fo.write("\t".join("NA" if r[c] is None else str(int(r[c])) if isinstance(r[c], float) else str(r[c]) for c in cols) + "\n")

print("%s judge: %d rows (%s)" % ("np_s11d" if extend else "np_s11a", len(R), ", ".join("%s %d" % (a, sum(r["arm"] == a for r in R)) for a in ARMS)))
if mixed:
    print("REFUSED: rows of different trees / codes: %s" % mixed)
    sys.exit(1)
print("tree: " + " ".join("%s=%s" % (c, next(iter(v))) for c, v in sorted(ident.items())))
if FIXES:
    print("fixes %s: %d fixed rows (%s); %d earlier rows replaced: %s" % (
        ",".join(FIXES), sum(fixed(g["line"]) for g in got.values()),
        ", ".join("%s %d" % (a, sum(fixed(g["line"]) for (aa, _), g in got.items() if aa == a)) for a in ARMS),
        len(replaced), "; ".join(sorted(replaced)) or "-"))
for a in ARMS:
    rs = [r for r in R if r["arm"] == a]
    if rs:
        cc = collections.Counter(r["clean"] for r in rs)
        fb = sum(r["inproc"] == "FELL-BACK" for r in rs)
        print("%-5s %s; sizer fell back on %d rows" % (a, ", ".join("%s %d" % kv_ for kv_ in sorted(cc.items())), fb))

by = collections.defaultdict(lambda: collections.defaultdict(list))
for r in R:
    by[(r["kernel"], r["form"])][r["arm"]].append(r)


def stats(rs):
    c = [r for r in rs if r["clean"] == "CLEAN" and r["kwin"] is not None]
    if not c:
        return None
    v = [r["kwin"] for r in c]
    lut = [r["k_lut"] for r in c if r["k_lut"] is not None]
    return dict(n=len(c), mean=st.mean(v), lo=min(v), hi=max(v), lut=st.mean(lut) if lut else None)


def gm(x):
    return math.exp(sum(math.log(v) for v in x) / len(x)) if x else None


base_classes = set()
for r in R:
    if r["arm"] == "base" and r["clean"] != "CLEAN":
        base_classes.update(cl.split(":")[0] for cl in r["classes"].split(",") if ":" in cl and cl.split(":")[1] not in ("0", "NA"))

print("\nkernel-only static time at the sign-off (kwin_smax_ps), mean of CLEAN seeds; r = arm / base; judged = >= 3 CLEAN seeds in both")
print("%-14s %-4s %-26s" % ("kernel", "form", "base n mean [lo-hi] k_lut") +
      "".join(" %-34s" % (a + " n mean r k_lut-ratio") for a in ARMS[1:]))
J = {a: [] for a in ARMS[1:]}
for (kn, f), d in sorted(by.items(), key=lambda x: (KIND.get(x[0][0], "z"), x[0][0])):
    b = stats(d.get("base", []))
    line = "%-14s %-4s " % (kn, f)
    line += ("%d %8.0f [%.0f-%.0f] %s" % (b["n"], b["mean"], b["lo"], b["hi"], "%.0f" % b["lut"] if b["lut"] else "NA")) if b else "no CLEAN base"
    for a in ARMS[1:]:
        s = stats(d.get(a, []))
        if s and b:
            r_ = s["mean"] / b["mean"]; lr = (s["lut"] / b["lut"]) if s["lut"] and b["lut"] else None
            ok = s["n"] >= 3 and b["n"] >= 3
            if ok:
                J[a].append(dict(kernel=kn, form=f, r=r_, lr=lr, arm=s, base=b))
            line += " | %d %8.0f %.3f %s%s" % (s["n"], s["mean"], r_, "%.3f" % lr if lr else "NA", "" if ok else " (not judged)")
        else:
            line += " | %s" % ("%d CLEAN" % s["n"] if s else "no CLEAN") + " (not judged)"
    print(line)

print("\ndecision (research/data/synth11/PREDICTION.md):")
for a in ARMS[1:]:
    j = J[a]
    rs = [r for r in R if r["arm"] == a]
    if not j:
        print("%s: nothing judged" % a)
        continue
    g = gm([x["r"] for x in j])
    kinds = collections.defaultdict(list)
    for x in j:
        kinds[KIND.get(x["kernel"], "?")].append(x["r"])
    kg = {k: gm(v) for k, v in kinds.items()}
    r3 = [x for x in j if x["arm"]["mean"] > 1.03 * x["base"]["hi"]]
    nb = sum(r["clean"] == "CLEAN" for r in R if r["arm"] == "base"); na = sum(r["clean"] == "CLEAN" for r in rs)
    newcl = set()
    for r in rs:
        if r["clean"] != "CLEAN":
            newcl.update(cl.split(":")[0] for cl in r["classes"].split(",") if ":" in cl and cl.split(":")[1] not in ("0", "NA"))
            if r["clean"] == "FLOW-FAILED":
                newcl.add("c")
    newcl -= base_classes
    g5 = [r for r in rs if r["clean"] != "WAITING" and not (r["bits"] == "EQUIVALENT" and r["annot"] == "DONE/0,DONE/0" and "kwin" not in r["why"] and "ctl" not in r["why"])]
    lr = gm([x["lr"] for x in j if x["lr"]])
    c1, c2, c3, c4, c5 = g <= 0.97, all(v <= 1.02 for v in kg.values()), not r3, na >= nb - 2 and not newcl, not g5
    c6 = (lr is None) or lr <= 1.15 or g <= 0.95
    if all((c1, c2, c3, c4, c5, c6)):
        v = "ADOPT"
    elif g >= 1.00 or (not c2 and g > 0.97):
        v = "REJECT"
    elif 0.97 < g < 1.00:
        v = "INCONCLUSIVE"
    else:
        v = "NOT ADOPTED (a gate failed: see below)"
    print("%s: %s -- geomean r %.4f over %d judged (kernel, form); kinds: %s" % (a, v, g, len(j), ", ".join("%s %.3f" % kv_ for kv_ in sorted(kg.items()))))
    print("  1 geomean <= 0.97: %s | 2 no kind > 1.02: %s | 3 no mean > base slowest seed +3%%: %s%s" % (c1, c2, c3, "" if c3 else " (%s)" % ",".join(x["kernel"] for x in r3)))
    print("  4 CLEAN %d vs base %d (>= base-2) and no new NOT-CLEAN class: %s%s" % (na, nb, c4, " (new: %s = FINDING)" % ",".join(sorted(newcl)) if newcl else ""))
    print("  5 every route EQUIVALENT, ANNOTATE DONE/0, kwin ok, controls ok: %s%s" % (c5, "" if c5 else " (%d rows: %s)" % (len(g5), ",".join("%s_s%s" % (r["kernel"], r["seed"]) for r in g5[:12]))))
    print("  6 kernel LUTs %s <= 1.15 unless r <= 0.95: %s" % ("%.3f" % lr if lr else "NA", c6))
    if v == "INCONCLUSIVE" and not extend:
        more = [x for x in j if abs(x["arm"]["mean"] - x["base"]["mean"]) < 0.5 * max(x["arm"]["hi"] - x["arm"]["lo"], x["base"]["hi"] - x["base"]["lo"])]
        print("  4 more seeds on: %s" % (", ".join("%s %s" % (x["kernel"], x["form"]) for x in more) or "none"))
nw = [r for r in R if r["clean"] == "WAITING"]
if nw:
    print("\nWAITING (no verdict yet: resume part): %s" % ", ".join("%s_r%d" % (r["arm"], r["row"]) for r in nw))
