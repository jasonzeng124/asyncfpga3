#!/usr/bin/env python3
"""mkreq.py WAVE SCOPE PLACEMENTS OUTDIR REQDIR [PICKS] -- the routes file and the farm request files of dynbuf_all.
WAVE om:     on-merges seeds 1-5 of every kernel/front whose on-merges reproduced its staged front (front = that staged
             front, the circuit the static table routes) -> routes_om.tsv, requests dynbuf_om<a..>.
WAVE f20 / f22: seed 1 of every distinct fpga20 / fpl22 placement whose kind_rep is 'rep' (placements.tsv) ->
             routes_f20.tsv / routes_f22.tsv, requests dynbuf_f20<a..> / dynbuf_f22<a..>. GLS sample (fixed here, before
             any route): per kernel, its rep of this algorithm with the most FIFO_BREAK_NONE buffers (then most buffers,
             smallest CP), seed 1: tables column gets ',gls'.
WAVE alt:    seed 1 of every 'alt' placement (an equal-cost MILP optimum: the same algorithm, cycles and buffer census as
             a rep solved at a smaller CP) -> routes_alt.tsv, dynbuf_alt<a..> (optional).
WAVE pick:   seeds 2-5 of each kernel's seed-1 pick (PICKS: "kernel staged [portb]" lines, pick.py pick; on-merges picks
             need nothing; a 'portb' pick is routed with WRAP38_PORTB=1), GLS on seed 2 of every pick -> routes_pick.tsv,
             dynbuf_pick<a..>.
WAVE pb:     the port-B candidates still to route (PICKS = pick.py --portb-next: "kernel col seeds why"; audit T272 A4-3):
             a MILP placement's seed 1, an on-merges front's missing seeds, each with WRAP38_PORTB=1 added to its env
             -> routes_pb.tsv, dynbuf_pb<a..>; collect them apart (collect_cols.py results/dynbuf_pb? results/dynrj341b_4ompb
             --refused refused_pb.tsv > cols_pb.tsv) and give them to pick.py as --portb-cols / --portb-refused.
WAVE new (--wave-name NAME required; helper dynedge 2026-12-24): seed 1 of every MILP placement of PLACEMENTS, rep or alt,
             that no default-wrapper routes file of OUTDIR routes at seed 1 (OUTDIR/routes_*.tsv whose name is not pick*,
             pb* or *pb: pass2.py's p1 stage) -> routes_NAME.tsv, dynbuf_NAME<a..>: the placements a later MILP round
             added (the edge rule's next steps, stage2.py again), whatever label they got (config C: reps and alts are
             candidates alike; a lower CP may move a kind group's rep, so f20+NAME's check that filed rows stay reps can
             fail). Tables tag dynbuf_f20 / dynbuf_f22 (rep) or dynbuf_alt (alt):<algo>:<CP>; no GLS sample (the pick
             wave runs GLS on every pick's seed 2). A kernel with rows in OUTDIR/rtl_scan.tsv has a store memory: each
             of its new placements needs its own scan row (rtl_scan.py) first, else nothing is written.
Rows are ordered x8 (u8) first, then the rest; requests of at most 240 tasks; mem 32G for x8 rows, 16G otherwise.
WRAPPER PORTS (OUTDIR/rtl_scan.tsv, optional; written by rtl_scan.py from build38's zero-delay RTL check of every MILP
front with a store memory, default wrapper against WRAP38_PORTB=1): decision 'portb' (the default single-port wrapper
reports a load / store COLLISION, port B passes) -> the row's env gets WRAP38_PORTB=1 (Dynamatic's own BRAM has a read
and a write port; image_resize's on-merges env is the precedent); 'refuse' (fails under both) -> no row, listed in
the routes file's '# refused:' comment lines and never picked as a GLS sample; 'default' or absent -> env unchanged.
(env VAL + port B -> "VAL,WRAP38_PORTB=1", which dynsta_route.sh reads as both.)
A SECOND SCOPE (audit T272 A4-1b: the rolled-C fronts, research/data/dynbuf/rolled/): --wave-name NAME names the
routes file routes_NAME.tsv and the requests dynbuf_NAME<a..> (default: WAVE, or a supplement's NAME), so they cannot
collide with another scope's; the request reads ITS OUTDIR's routes file and fronts_manifest.sha256 (paths relative to
R); the manifest is the union of the lines already there and this wave's (never shrunk: a wave of one scope cannot drop
another's lines); WAVE om needs no OUTDIR/front_milp_manifest.sha256; header req/header_NAME.txt if it exists.
@DYNSTAMD@ (header_common.txt) = the md5 of the dynsta patch set of the tree mkreq runs in (R): its
research/data/static/patches/dynsta/*.patch concatenated in byte (C-locale) order, as the request body's patches= stamp
reads on the farm, so a request generated at filing time names the set it will apply.
PART TIMES (OUTDIR/part_times.tsv, optional: NAME<TAB>minutes<TAB>why, e.g. from a per-row projection of the same
forms' history): when it names any part of this wave it must name every part (else nothing is written); each part's
#CLUSTER time is its own and @TIME@ reads "<its minutes> (this part; parts: ...)". Absent: REQ_TIME / REQ_TIME_X8.
SUPPLEMENT (WAVE f20+NAME / f22+NAME; helper dynbuf4, 2026-12-23): the rows wave f20 / f22 has NOW (the same rule and
the same GLS sample choice, over every rep of the algorithm) that the FILED OUTDIR/routes_f20.tsv / routes_f22.tsv
lacks, keyed (kernel, front): placements staged after that wave was filed (stage2.py only adds). Every filed row must
still be a row of the wave, column for column (seed, form, manifest, env, tables), else nothing is written. ->
OUTDIR/routes_NAME.tsv and request dynbuf_NAME (dynbuf_NAMEa, b, ... if it needs more than one part); the filed routes
file and requests are never written; the rows keep the wave's tables tag (dynbuf_f22:<algo>:<CP>[,gls]).
fronts_manifest.sha256 is rewritten as for every wave (stage2's lines only gain). Header: req/header_supp.txt +
header_common.txt; OUTDIR/header_vars_NAME.txt is read after header_vars.txt; part_times.tsv names dynbuf_NAME.
WAVE new --wave-name NAME reads OUTDIR/header_vars_NAME.txt after header_vars.txt too (its own start-test, times).
WAVE rows (--wave-name NAME required; helper dynpack 2026-12-24): ROWS (6th argument) is a routes-format file (n kernel
seed form front manifest env ref_sta_ps ref_edge_ps tables, e.g. hold_rows.py's rows_hold3.tsv): its rows are taken
verbatim (seed, form, front, env, tables; renumbered and ordered as every wave's), no rtl_scan.tsv decision applied, no
manifest line added (every row's front must have lines in OUTDIR/fronts_manifest.sha256, as WAVE pick). Header
req/header_NAME.txt, else req/header_rows.txt. SCOPE / PLACEMENTS are read but give no row.
--body NAME (any wave): the body template req/route_body_NAME.sh and its common header req/header_common_NAME.txt in
place of route_body.sh / header_common.txt (e.g. --body hold3: npnr's hold3 nextpnr with NEXTPNR_HOLD_FIX=1).
PACKING (--pack N, 2 <= N <= 16, any wave; helper dynpack 2026-12-24, weekly review 12-24 part 3a: 6,188 one-row tasks,
median 2.2 min of run against 6.5 min of wait, 2-core asks at 50 % CPU; the body is single-threaded: one row alone on
the bot node 1:37.5 at cores=1 (99 % CPU) against 1:35.2 at cores=2 (101 %), a GLS-sample row 1:38.1 / 1:34.5): task T
runs routes rows (T-1)*N+1 .. T*N, one after the other, through req/pack_wrap.sh (the single-row body embedded byte for
byte in a quoted heredoc, run per row with TASK=<row> OUT=$OUT/r<row>; the checkout restored before every row; a per-row
limit; $OUT/pack.txt). #CLUSTER cores=1; mem as the rows' class (a task with an x8 row: 32G, else 16G); time = the
largest task's sum of its rows' budgets + 2 min (<= 720, else nothing is written). A row's budget: OUTDIR/
row_times_NAME.tsv (kernel seed form front minutes why: 3 x its history; every row must have one) if it exists, else
REQ_TIME (REQ_TIME_X8 for x8 rows); part_times.tsv is not read. Parts are consecutive tasks of one class (x8 if any of
the task's rows is x8), at most 240 tasks each. GLS-sample rows stay packed (cores=2 bought them 4 % on fill s2,
0.5 % on dot2 s2: 1:32.3 / 1:31.8; packed rows after the first ran no slower than the same route as a one-row task).
The farm returns at most 4 MB per task: a row publishes what its one-row task did (0.1-0.5 MB in the a21 pick / om
waves), so 8 rows stay under it (hold3: 0.5-1.8 MB estimated) and 16 heavy rows may not -- keep N at 8 for GLS-heavy waves.
The request carries PACK=N, which pass2.py / supersede.py read to map REQDIR/T/r<row>/ to routes row <row>
(test_pack.sh). Without --pack the output is byte-identical to before (dynbuf_pick2a.sh / routes_pick2.tsv regenerated
and cmp'd, helper dynpack 2026-12-24)."""
import collections, glob, os, sys

ARGV = sys.argv[1:]
WNARG = None
if "--wave-name" in ARGV:
    i = ARGV.index("--wave-name")
    WNARG = ARGV[i + 1]
    del ARGV[i:i + 2]
PACK = BODYN = None   # --pack N / --body NAME (docstring: PACKING, WAVE rows); absent: the output is as before, byte for byte
if "--pack" in ARGV:
    i = ARGV.index("--pack")
    PACK = ARGV[i + 1]
    del ARGV[i:i + 2]
    if not PACK.isdigit() or not 2 <= int(PACK) <= 16:
        sys.exit("mkreq: --pack N needs 2 <= N <= 16 rows per task (not %s)" % PACK)
    PACK = int(PACK)
if "--body" in ARGV:
    i = ARGV.index("--body")
    BODYN = ARGV[i + 1]
    del ARGV[i:i + 2]
    if not BODYN.replace("_", "").isalnum():
        sys.exit("mkreq: --body NAME: req/route_body_NAME.sh (NAME alphanumeric / _), not %s" % BODYN)
PASS, SCOPE, PLC, OUTD, REQD = ARGV[0:5]
SUPP = None
if "+" in PASS:   # a supplement of a filed wave (docstring: SUPPLEMENT)
    PASS, SUPP = PASS.split("+", 1)
    if PASS not in ("f20", "f22") or not SUPP.isalnum():
        sys.exit("mkreq: a supplement is f20+NAME or f22+NAME (NAME alphanumeric), not %s+%s" % (PASS, SUPP))
PICKS = ARGV[5] if len(ARGV) > 5 else None
if WNARG and SUPP:
    sys.exit("mkreq: --wave-name and a supplement's NAME both name the wave: give one")
WNAME = WNARG or SUPP or PASS   # the routes file / request name
RREL = os.path.relpath(os.path.abspath(OUTD), os.path.abspath(os.environ.get("R") or os.getcwd()))   # OUTDIR in the repo
TIME = int(os.environ.get("REQ_TIME", "45" if PASS == "om" else "60"))
TIME8 = int(os.environ.get("REQ_TIME_X8", TIME))   # the x8 part(s) of a wave (32G rows) may need a longer limit
scope = [l.rstrip("\n").split("\t") for l in open(SCOPE) if l.strip() and not l.startswith("#")]
plc = [l.rstrip("\n").split("\t") for l in open(PLC) if l.strip() and not l.startswith("#")]
refused = {tuple(l.split("\t")[:2]): l.rstrip("\n").split("\t")[3] for l in open(os.path.join(os.path.dirname(PLC), "refused.tsv"))
           if l.strip() and not l.startswith("#")}
rows = []   # (mclass, kernel, seed, form, front, manifest, env, tables)
SCAN = {}   # (kernel, front_milp/<staged>) -> (decision, reason): OUTDIR/rtl_scan.tsv
# WAVE pick joins scopes (a pick may be a rolled/ or fibu8/ placement): its rows take the port decision of the scan of the
# placement's own scope, so it reads OUTDIR/*/rtl_scan.tsv too (main 2026-12-24: dynbuf_pick2a lost WRAP38_PORTB=1 on 12
# rolled rows, and pick3's video_filter would have too); one key with two decisions is an error
for sf in [os.path.join(OUTD, "rtl_scan.tsv")] + (sorted(glob.glob(os.path.join(OUTD, "*", "rtl_scan.tsv"))) if PASS == "pick" else []):
    if not os.path.exists(sf):
        continue
    for l in open(sf):
        if l.strip() and not l.startswith("#"):
            x = l.rstrip("\n").split("\t")
            if (x[0], x[2]) in SCAN and SCAN[(x[0], x[2])][0] != x[8]:
                sys.exit("mkreq: %s %s: rtl_scan decisions differ between scopes (%s, %s in %s)" % (x[0], x[2], SCAN[(x[0], x[2])][0], x[8], sf))
            SCAN.setdefault((x[0], x[2]), (x[8], x[9]))
REFUSED_ROWS = []   # (kernel, front, reason)


def scan_env(k, fr, env):
    """the row's env after the RTL scan's decision, or None (refused)"""
    d, why = SCAN.get((k, fr), ("default", "-"))
    if d == "refuse":
        REFUSED_ROWS.append((k, fr, why))
        return None
    if d == "portb" and "WRAP38_PORTB=1" not in env:
        if env in ("-", ""):
            return "WRAP38_PORTB=1"
        if env == "VAL":
            return "VAL,WRAP38_PORTB=1"   # dynsta_route.sh: the VAL block runs for "${ENV%%,*}" = VAL
        sys.exit("mkreq: %s %s needs WRAP38_PORTB=1 but its env is %s" % (k, fr, env))
    return env


MILP = lambda staged: ("front_milp/" + staged, "-")


def with_portb(k, fr, env):
    """env + WRAP38_PORTB=1 (a port-B candidate; dynsta_route.sh reads "VAL,WRAP38_PORTB=1" as both)"""
    if "WRAP38_PORTB=1" in env:
        return env
    if env in ("-", ""):
        return "WRAP38_PORTB=1"
    if env == "VAL":
        return "VAL,WRAP38_PORTB=1"
    sys.exit("mkreq: %s %s: cannot add WRAP38_PORTB=1 to env %s" % (k, fr, env))
if PASS == "om":
    for kf, k, form, front, fx, mf, env, st in scope:
        if refused.get((k, front), "").startswith("on-merges"):
            continue   # its on-merges did not reproduce the staged front: no row of this kernel/front
        for s in range(1, 6):
            rows.append((form == "u8", k, s, form, front, mf, env, "dynbuf_om"))
elif PASS in ("f20", "f22"):
    A = {"f20": "fpga20", "f22": "fpl22"}[PASS]
    best = {}
    for p in plc:
        k, front, form, env, mf, staged, name, alg, cp, arms, cyc, nbuf, census, kg, rep, h = p
        if rep != "rep" or alg != A or SCAN.get((k, "front_milp/" + staged), ("",))[0] == "refuse":
            continue
        nfifo = sum(int(x.split(":")[1]) for x in census.split(",") if x.startswith("FIFO_BREAK_NONE:"))
        key = (-nfifo, -int(nbuf), float(cp), front)
        if k not in best or key < best[k][0]:
            best[k] = (key, staged)
    gls = {(k, v[1]) for k, v in best.items()}
    for p in plc:
        k, front, form, env, mf, staged, name, alg, cp, arms, cyc, nbuf, census, kg, rep, h = p
        if rep == "rep" and alg == A:
            env = scan_env(k, "front_milp/" + staged, env)
            if env is None:
                continue
            rows.append((form == "u8", k, 1, form, "front_milp/" + staged, "-", env,
                         "dynbuf_%s:%s:%s" % (PASS, alg, cp) + (",gls" if (k, staged) in gls else "")))
elif PASS == "alt":
    for p in plc:
        k, front, form, env, mf, staged, name, alg, cp, arms, cyc, nbuf, census, kg, rep, h = p
        if rep == "alt":
            env = scan_env(k, "front_milp/" + staged, env)
            if env is None:
                continue
            rows.append((form == "u8", k, 1, form, "front_milp/" + staged, "-", env, "dynbuf_alt:%s:%s" % (alg, cp)))
elif PASS == "pick":
    pk = {tuple(l.split()[:2]): l.split()[2:3] == ["portb"] for l in open(PICKS) if l.strip() and not l.startswith("#")}
    for p in plc:
        k, front, form, env, mf, staged, name, alg, cp, arms, cyc, nbuf, census, kg, rep, h = p
        if (k, staged) in pk and rep != "om":
            env = scan_env(k, "front_milp/" + staged, env)
            if env is None:
                continue
            if pk[(k, staged)]:
                env = with_portb(k, "front_milp/" + staged, env)
            for s in range(2, 6):
                rows.append((form == "u8", k, s, form, "front_milp/" + staged, "-", env,
                             "dynbuf_pick:%s:%s" % (alg, cp) + (",gls" if s == 2 else "")))
elif PASS == "pb":
    want = {}
    for l in open(PICKS):
        if l.strip() and not l.startswith("#"):
            x = l.rstrip("\n").split("\t")
            want[(x[0], x[1])] = [int(v) for v in x[2].split(",")]
    got = set()
    for p in plc:
        k, front, form, env, mf, staged, name, alg, cp, arms, cyc, nbuf, census, kg, rep, h = p
        col = front if rep == "om" else "front_milp/" + staged
        if (k, col) not in want:
            continue
        got.add((k, col))
        if rep != "om":
            env = scan_env(k, col, env)
            if env is None:
                continue
        env = with_portb(k, col, env)
        for s in want[(k, col)]:
            rows.append((form == "u8", k, s, form, col, "-", env,
                         "dynbuf_pb:%s:%s" % ("om" if rep == "om" else alg, cp)))
    if set(want) - got:
        sys.exit("mkreq: --portb-next rows not in PLACEMENTS: %s" % " ".join("%s/%s" % x for x in sorted(set(want) - got)))
elif PASS == "new":
    if not WNARG:
        sys.exit("mkreq: WAVE new needs --wave-name NAME")
    import glob as _g
    routed, seen_rf = set(), []
    for rf_ in sorted(_g.glob(os.path.join(OUTD, "routes_*.tsv"))):
        w_ = os.path.basename(rf_)[len("routes_"):-len(".tsv")]
        if w_ == WNAME or w_.startswith("pick") or w_.startswith("pb") or w_.endswith("pb"):
            continue   # this wave's own file (rewritten here) / held-out seeds / port-B rows: not a default seed 1
        seen_rf.append(w_)
        for l in open(rf_):
            x = l.rstrip("\n").split("\t")
            if not l.startswith("#") and len(x) > 4 and x[0].isdigit() and x[2] == "1":
                routed.add((x[1], x[4]))
    store = {k for k, _ in SCAN}
    noscan = []
    for p in plc:
        k, front, form, env, mf, staged, name, alg, cp, arms, cyc, nbuf, census, kg, rep, h = p
        col = "front_milp/" + staged
        if rep not in ("rep", "alt") or (k, col) in routed:
            continue
        if k in store and (k, col) not in SCAN:
            noscan.append("%s %s" % (k, col))
            continue
        env = scan_env(k, col, env)
        if env is None:
            continue
        tag = "alt" if rep == "alt" else {"fpga20": "f20", "fpl22": "f22"}[alg]
        rows.append((form == "u8", k, 1, form, col, "-", env, "dynbuf_%s:%s:%s" % (tag, alg, cp)))
    if noscan:
        sys.exit("mkreq: WAVE new: %d new placement(s) of store kernels have no rtl_scan.tsv row (rtl_scan.py first): %s" % (
            len(noscan), " ".join(noscan[:8])))
    if not rows:
        sys.exit("mkreq: WAVE new: every placement has a seed-1 row in %s: nothing written" % ", ".join(seen_rf))
    sys.stderr.write("mkreq: WAVE new: placements already routed at seed 1 by routes_{%s}.tsv: %d\n" % (",".join(seen_rf), len(routed)))
elif PASS == "rows":
    if not WNARG or not PICKS:
        sys.exit("mkreq: WAVE rows needs ROWS (a routes-format file: n kernel seed form front manifest env ref ref tables) "
                 "and --wave-name NAME")
    seen = set()
    for l in open(PICKS):
        x = l.rstrip("\n").split("\t")
        if l.startswith("#") or not l.strip():
            continue
        if len(x) != 10 or not x[0].isdigit() or not x[2].isdigit():
            sys.exit("mkreq: WAVE rows: %s: not a routes row: %s" % (PICKS, l.strip()[:80]))
        if (x[1], x[2], x[3], x[4]) in seen:
            sys.exit("mkreq: WAVE rows: %s has (%s) twice" % (PICKS, " ".join(x[1:5])))
        seen.add((x[1], x[2], x[3], x[4]))
        rows.append((x[3] == "u8", x[1], int(x[2]), x[3], x[4], x[5], x[6], x[9]))
    if not rows:
        sys.exit("mkreq: WAVE rows: no row in %s" % PICKS)
else:
    sys.exit("unknown wave " + PASS)
rows.sort(key=lambda r: (not r[0], r[1], r[4] != r[4].split("/")[0], r[4], r[2]))
rows = [r[:5] + ("research/data/dynbuf/m/%s.sha256" % r[4].replace("/", "__"),) + r[6:] for r in rows]
WAVEN = PASS + ("+" + SUPP if SUPP else "")
if SUPP:
    import hashlib
    OF = os.path.join(OUTD, "routes_%s.tsv" % PASS)
    oft = open(OF).read()
    filed = [l.split("\t") for l in oft.splitlines() if l.strip() and not l.startswith("#")]
    fk = {(x[1], x[4]): x for x in filed}
    full = {(r[1], r[4]): r for r in rows}
    col = lambda r: tuple(map(str, (r[2], r[3], r[5], r[6], r[7])))   # seed form manifest env tables
    bad = sorted("%s %s" % k for k, x in fk.items() if k not in full or (x[2], x[3], x[5], x[6], x[9]) != col(full[k]))
    if bad or len(fk) != len(filed):
        sys.exit("mkreq: the filed %s is not a subset of wave %s as it is now (%d rows differ or are gone, e.g. %s; %d "
                 "duplicate keys): nothing written" % (OF, PASS, len(bad), " / ".join(bad[:3]), len(filed) - len(fk)))
    rows = [r for r in rows if (r[1], r[4]) not in fk]
    REFUSED_ROWS[:] = [x for x in REFUSED_ROWS if "# refused: %s %s: " % (x[0], x[1]) not in oft]
    if not rows:
        sys.exit("mkreq: wave %s has no row that %s lacks: nothing written" % (PASS, OF))
    nk = collections.Counter("%s %s" % (r[1], r[4].split("/", 1)[1].split("__")[0]) for r in rows)
    SUPV = dict(SUPP=SUPP, OF="research/data/dynbuf/routes_%s.tsv" % PASS, OFN=str(len(filed)),
                OFMD=hashlib.md5(oft.encode()).hexdigest(), NEWKF=", ".join("%s %d" % kv for kv in sorted(nk.items())))
# ONE manifest for every front a row reads, paths relative to $SHARED/dyn38: the MILP placements' (stage2.py) and the
# on-merges fronts' lines copied from their own committed manifests (as dynsta_a21 checked them), so the request does not
# depend on those campaign folders staying unarchived; the body re-roots a row's lines at its front dir
import subprocess
if PASS == "pick":
    # every held-out row's env must be its placement's seed-1 env in ITS scope's p1 routes files (+ port B for a 'portb'
    # pick), the rule pass2.py applies when it collects: checked here, before anything is written (env_check.py)
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    import env_check
    ec_out, ec_bad, _ = env_check.check(({"n": str(i), "kernel": r[1], "seed": str(r[2]), "front": r[4], "env": r[6]}
                                         for i, r in enumerate(rows, 1)), env_check.p1_envs(OUTD))
    if ec_bad:
        sys.exit("mkreq: WAVE pick: %d row(s) whose env is not their placement's seed-1 env; nothing written:\n%s" % (
            ec_bad, "\n".join(l for l in ec_out if not l.startswith("ok"))))
FM = os.path.join(OUTD, "fronts_manifest.sha256")
if PASS in ("pick", "pb", "rows"):
    # pass 2 (and the port-B wave: no new front, a wrapper choice) reads the committed manifest of pass 1 (the
    # on-merges campaign manifests may be archived by then); every row's front must have lines in it
    have = open(FM).read()
    miss = sorted({r[4] + "/" + r[1] for r in rows if "  ./%s/%s/" % (r[4], r[1]) not in have})
    if miss:
        sys.exit("mkreq: no lines in %s for %s" % (FM, " ".join(miss)))
    man = None
else:
    fmm = os.path.join(OUTD, "front_milp_manifest.sha256")
    man = [l for l in open(fmm)] if PASS != "om" or os.path.exists(fmm) else []
    man += [l for l in open(FM)] if os.path.exists(FM) else []   # the union: lines of earlier waves stay
for kf, k, form, front, fx, mf, env, st in (scope if man is not None else []):
    if refused.get((k, front), "").startswith("on-merges"):
        continue
    src = subprocess.run(["git", "-C", os.environ["R"], "show", "origin/claude/research:" + mf], capture_output=True, text=True, check=True).stdout
    got = [l for l in src.splitlines() if l.split("  ", 1)[-1].startswith("./%s/" % k)]
    if not got:
        sys.exit("mkreq: no lines for %s in %s" % (k, mf))
    man += ["%s  ./%s/%s\n" % (l.split("  ", 1)[0], front, l.split("  ", 1)[1][2:]) for l in got]
if man is not None:
    man = sorted(set(man), key=lambda l: l.split("  ", 1)[1])
    open(FM, "w").writelines(man)
rf = os.path.join(OUTD, "routes_%s.tsv" % WNAME)
with open(rf, "w") as fo:
    fo.write("# n\tkernel\tseed\tform\tfront\tmanifest\tenv\tref_sta_ps\tref_edge_ps\ttables (helper dynbuf2 mkreq.py wave %s; "
             "front_milp/* = a staged MILP placement; manifest = derived by the request body from "
             "%s/fronts_manifest.sha256)\n" % (WAVEN, RREL))
    for r in rows:
        if SCAN.get((r[1], r[4]), ("",))[0] == "portb":
            fo.write("# portb: %s %s: %s\n" % (r[1], r[4], SCAN[(r[1], r[4])][1]))
    for k, fr, why in REFUSED_ROWS:
        fo.write("# refused: %s %s: %s\n" % (k, fr, why))
    for i, r in enumerate(rows, 1):
        fo.write("\t".join(map(str, (i, r[1], r[2], r[3], r[4], r[5], r[6], "-", "-", r[7]))) + "\n")
# requests: x8 rows, then chunks of <= 240
chunks, cur, cls = [], [], None
for i, r in enumerate(rows, 1):
    if cur and (r[0] != cls or len(cur) == 240):
        chunks.append((cls, cur))
        cur = []
    cls = r[0]
    cur.append(i)
if cur:
    chunks.append((cls, cur))
base = "dynbuf_" + WNAME
HD = os.path.dirname(os.path.abspath(__file__))
RQ = os.path.join(HD, "req")   # the request headers and the route body (research/tools/dynbuf/req/)
hf = os.path.join(RQ, "header_%s.txt" % WNAME)   # a named wave's own header, else its WAVE's (a supplement: supp)
hdr = open(hf if os.path.exists(hf) else os.path.join(RQ, "header_%s.txt" % ("supp" if SUPP else {"f20": "milp", "f22": "milp"}.get(PASS, PASS)))).read() \
    + open(os.path.join(RQ, "header_common.txt" if BODYN is None else "header_common_%s.txt" % BODYN)).read()
# placeholders: the wave's own numbers, then OUTDIR/header_vars.txt (KEY<TAB>value: the start-test's result, the date of
# the manifest check); a placeholder left unfilled stops here (no request goes out with one)
import re, time
okf = [x for x in scope if not refused.get((x[1], x[3]), "").startswith("on-merges")]


def portb_summary():
    """per kernel of this wave: rows the RTL scan covered, default PASS / port B (default collided) / refused"""
    import collections
    c = collections.defaultdict(collections.Counter)
    for r in rows:
        if (r[1], r[4]) in SCAN:
            c[r[1]][SCAN[(r[1], r[4])][0]] += 1
    for k, fr, why in REFUSED_ROWS:
        c[k]["refuse"] += 1
    if not c:
        return "no row of this wave has a store memory"
    items = ["%s %d: %d / %d / %d" % (k, sum(v.values()), v["default"], v["portb"], v["refuse"]) for k, v in sorted(c.items())]
    out, line = [], ""
    for it in items:   # comment lines of the header: wrapped, each continuation starts with "# "
        if line and len(line) + len(it) > 105:
            out.append(line + ";")
            line = ""
        line = (line + "; " if line else "") + it
    return "\n# ".join(out + [line])
ptf = os.path.join(OUTD, "part_times.tsv")
# part names: base + a, b, ...; a supplement that fits one part is base itself
PARTS = [base] if SUPP and len(chunks) == 1 else [base + "abcdefghijklmnopqrstuvwxyz"[j] for j in range(len(chunks))]
PT = {l.split("\t")[0]: int(l.split("\t")[1]) for l in open(ptf) if l.strip() and not l.startswith("#")
      and l.startswith(base)} if os.path.exists(ptf) else {}
PT = {k: v for k, v in PT.items() if (k[len(base):].isalpha() and len(k) == len(base) + 1) or (SUPP and k == base)}
if PACK:
    PT = {}   # part_times.tsv times unpacked parts; a packed wave's times are its rows' budgets (docstring: PACKING)
hv = dict(DATE=time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()), NKF=str(len(okf)), NK=str(len({x[1] for x in okf})),
          PORTB=portb_summary(), NROWS=str(len(rows)), NPORTB=str(sum(1 for r in rows if (r[1], r[4]) in SCAN and SCAN[(r[1], r[4])][0] == "portb")), NREFUSED=str(len(REFUSED_ROWS)), NGLS=str(sum(1 for r in rows if r[7].endswith(",gls"))), WAVE=WNARG or PASS, TIME="@PART_TIME@" if PT else str(TIME) if TIME8 == TIME else "%d (x8 parts %d)" % (TIME, TIME8),
          ALG={"f20": "fpga20", "f22": "fpl22"}.get(PASS, "-"), PREDDATE="2026-12-23T07:17:18Z")
if SUPP:
    hv.update(SUPV)
if PACK:
    hv["TIME"] = "@PART_TIME@ per packed task (this part's largest: the sum of its %d rows' budgets + 2)" % PACK
hv["NEWKNOWN"] = "none recorded (WAVE new: key NEWKNOWN of OUTDIR/header_vars_<wave>.txt)"
PSD = os.path.join(os.environ.get("R") or os.getcwd(), "research/data/static/patches/dynsta")
PSF = sorted(f for f in (os.listdir(PSD) if os.path.isdir(PSD) else []) if f.endswith(".patch"))
if not PSF:
    sys.exit("mkreq: no dynsta patch set in %s: the header names its md5" % PSD)
import hashlib as _hl
hv["DYNSTAMD"] = _hl.md5(b"".join(open(os.path.join(PSD, f), "rb").read() for f in PSF)).hexdigest()[:12]
for vf in [os.path.join(OUTD, "header_vars.txt")] + ([os.path.join(OUTD, "header_vars_%s.txt" % (SUPP or WNARG))] if SUPP or WNARG else []):
    if os.path.exists(vf):
        hv.update((a, b.replace("\\n", "\n")) for a, b in (l.rstrip("\n").split("\t", 1) for l in open(vf) if "\t" in l and not l.startswith("#")))
for kk, vv in hv.items():
    hdr = hdr.replace("@%s@" % kk, vv)
left = sorted(set(re.findall(r"@[A-Z]+@", hdr)))
if left:
    sys.exit("mkreq: header placeholders not filled: " + " ".join(left) + " (OUTDIR/header_vars.txt)")
miss = [nm for nm in PARTS if PT and nm not in PT]
if miss:
    sys.exit("mkreq: part_times.tsv names parts of %s but not %s: nothing written" % (base, " ".join(miss)))
BODYF = "route_body.sh" if BODYN is None else "route_body_%s.sh" % BODYN
body = open(os.path.join(RQ, BODYF)).read()
names = []
if PACK:   # docstring: PACKING -- the parts are sets of packed tasks, task T = rows (T-1)*PACK+1 .. T*PACK
    import math
    rtf = os.path.join(OUTD, "row_times_%s.tsv" % WNAME)
    RB = {}
    if os.path.exists(rtf):
        rbk = {tuple(x[:4]): int(x[4]) for x in (l.rstrip("\n").split("\t") for l in open(rtf)) if len(x) >= 5 and not x[0].startswith("#")}
        miss = [i for i, r in enumerate(rows, 1) if (r[1], str(r[2]), r[3], r[4]) not in rbk]
        if miss:
            sys.exit("mkreq: --pack: %s has no minutes for %d row(s), e.g. %s: nothing written" % (rtf, len(miss), " ".join(map(str, rows[miss[0] - 1][1:5]))))
        RB = {i: rbk[(r[1], str(r[2]), r[3], r[4])] for i, r in enumerate(rows, 1)}
    else:
        RB = {i: TIME8 if r[0] else TIME for i, r in enumerate(rows, 1)}
    NT = int(math.ceil(len(rows) / float(PACK)))
    trows = {t: list(range((t - 1) * PACK + 1, min(t * PACK, len(rows)) + 1)) for t in range(1, NT + 1)}
    tx8 = {t: any(rows[i - 1][0] for i in v) for t, v in trows.items()}
    ttime = {t: sum(RB[i] for i in v) + 2 for t, v in trows.items()}   # + 2 min: the per-row restore
    big = [t for t in trows if ttime[t] > 720]
    if big:
        sys.exit("mkreq: --pack %d: task %d needs %d min (> 720: the sum of its rows' budgets): use a smaller --pack" % (
            PACK, big[0], ttime[big[0]]))
    chunks, cur, cls = [], [], None   # parts: consecutive tasks of one class (x8 if any of its rows is), <= 240 tasks
    for t in range(1, NT + 1):
        if cur and (tx8[t] != cls or len(cur) == 240):
            chunks.append((cls, cur))
            cur = []
        cls = tx8[t]
        cur.append(t)
    if cur:
        chunks.append((cls, cur))
    PARTS = [base] if SUPP and len(chunks) == 1 else [base + "abcdefghijklmnopqrstuvwxyz"[j] for j in range(len(chunks))]
    wrap = open(os.path.join(RQ, "pack_wrap.sh")).read()
    rbody = body.replace("@NAME@", "@PNAME@").replace("@ROUTES@", "%s/routes_%s.tsv" % (RREL, WNAME)).replace(
        "@FMS@", "%s/fronts_manifest.sha256" % RREL)
    if "ROUTE_ROW_BODY_EOF" in rbody or not rbody.endswith("\n"):
        sys.exit("mkreq: --pack: the body contains the heredoc end word or does not end in a newline")
    for j, (x8, ts) in enumerate(chunks):
        nm = PARTS[j]
        names.append(nm)
        rws = [i for t in ts for i in trows[t]]
        arr = "%d-%d" % (ts[0], ts[-1])
        tmax = max(ttime[t] for t in ts)
        txt = "#!/bin/bash\n#CLUSTER array=%s cores=1 mem=%s time=%d\n" % (arr, "32G" if x8 else "16G", tmax)
        txt += "# %s: tasks %s = rows %d-%d of %s (%d rows, PACKED %d rows per task, cores 1, %s); the other parts of this wave: @PARTS@\n" % (
            nm, arr, rws[0], rws[-1], "%s/routes_%s.tsv" % (RREL, WNAME), len(rws), PACK,
            "a task with an x8 row: mem 32G" if x8 else "x2 / x4 / p8 forms, mem 16G")
        txt += "# PACKED TIME %d = the largest task's sum of its rows' budgets + 2 min (%s); each row's own limit is its budget\n" % (
            tmax, "row_times_%s.tsv: 3 x each row's history" % WNAME if os.path.exists(rtf) else "%d min a row, x8 rows %d" % (TIME, TIME8))
        rm = " ".join("[%d]=%d" % (i, RB[i]) for i in rws)
        txt += hdr.replace("@PART_TIME@", "%d" % tmax) + wrap.replace("@NAME@", nm).replace("@ROUTES@", "%s/routes_%s.tsv" % (RREL, WNAME)).replace(
            "@PACK@", str(PACK)).replace("@ROWMIN@", rm).replace("@DEFMIN@", str(max(RB[i] for i in rws))).replace(
            "@BODYFILE@", BODYF).replace("@BODY@", rbody.replace("@PNAME@", nm))
        open(os.path.join(REQD, nm + ".sh"), "w").write(txt)
for j, (x8, ids) in enumerate(chunks if not PACK else []):
    nm = PARTS[j]
    names.append(nm)
    arr = "%d-%d" % (ids[0], ids[-1])
    txt = "#!/bin/bash\n#CLUSTER array=%s cores=2 mem=%s time=%d\n" % (arr, "32G" if x8 else "16G", PT[nm] if PT else TIME8 if x8 else TIME)
    txt += "# %s: tasks %s of %s (%d rows, %s); the other parts of this wave: @PARTS@\n" % (
        nm, arr, "%s/routes_%s.tsv" % (RREL, WNAME),
        len(ids), "x8 forms, mem 32G" if x8 else "x2 / x4 / p8 forms, mem 16G")
    txt += hdr + body.replace("@NAME@", nm).replace("@ROUTES@", "%s/routes_%s.tsv" % (RREL, WNAME)).replace(
        "@FMS@", "%s/fronts_manifest.sha256" % RREL)
    open(os.path.join(REQD, nm + ".sh"), "w").write(txt)
for nm in names:
    p = os.path.join(REQD, nm + ".sh")
    s = open(p).read().replace("@PARTS@", " ".join(n for n in names if n != nm) or "none")
    if PT and names == [base]:   # a one-part supplement
        s = s.replace("@PART_TIME@", "%d" % PT[nm])
    elif PT:
        s = s.replace("@PART_TIME@", "%d (this part; parts: %s)" % (PT[nm], ", ".join("%s %d" % (n[len(base):], PT[n]) for n in names)))
    open(p, "w").write(s)
print("wave %s: %d rows (%d x8; %d with WRAP38_PORTB=1 from rtl_scan.tsv, %d refused), requests %s" % (WAVEN, len(rows), sum(1 for r in rows if r[0]),
      sum(1 for r in rows if (r[1], r[4]) in SCAN and SCAN[(r[1], r[4])][0] == "portb"), len(REFUSED_ROWS),
      ", ".join("%s=%d" % (n, len(c[1])) for n, c in zip(names, chunks))) + (" (packed: the counts are tasks of %d rows)" % PACK if PACK else ""))
