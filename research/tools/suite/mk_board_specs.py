#!/usr/bin/env python3
"""mk_board_specs.py OUTDIR RESULTS_PART... -- one board_rebuild.sh spec per kernel, from a flow's farm results.

For each kernel with a judged rule-CLEAN route that PASSED (status=PASS, rule=clean, bits=EQUIVALENT, ffmux-clean),
the route of its lowest seed: OUTDIR/K.spec, OUTDIR/K_sizes.vh (the shipped iteration's sizes_I.vh), OUTDIR/K_trims.txt
(its trim_I.txt; TRIMS=- when the route was not trimmed). The route is rebuilt exactly as auto_size.sh's AUTO_TRIM_ONLY
path rebuilds a shipped route from a farm save: the iteration I from "CLEAN it=I", its seed from seed_I.txt, the search
phase's structure from the line's "(last it J; search ENV)" when that phase shipped it, and the proved MLIR from the
result line's rw=PASS(memo@...) through the memo table (--cache, default research/data/autorw/cache.tsv: the kernel's
row's output file; rw=none: no override), and BD_DEFINES=-DBD_SYMTRIM for a route of flow v11's late finish phase
(symtrim_from.txt <= I <= overbuild_to.txt, as auto_size.sh's build()). SDF = the result line's sdf; FASM = 00000000, a placeholder that
board_rebuild.sh refuses (it prints the trimmed fasm's md5: --fill writes it in after a rebuild).
    --fill OUTDIR/K.spec MD5   writes the trimmed fasm md5 into one spec (after a rebuild that matched its SDF)
    --stagefix                 routes of a flow that trimmed with TRIM_STAGEFIX=1 / AUTO_OVERBUILD (v11 on): ENV gets
                               TRIM_STAGEFIX=1 for board_rebuild.sh's trim step
    --part-env REQUEST.sh      (2026-11-29) the part's own BDC_* exports (its request file's `export` lines) go into
                               every spec's ENV: a v13 / v14 route does not rebuild without them (formal A68)
    --all                      (2026-11-29) every judged route, not only the lowest seed: one spec per (kernel, seed),
                               OUTDIR/K_sS.spec (+ _sizes.vh, _trims.txt), with suite_table.py's rule for a seed that
                               several parts ran: a later RESULTS_PART argument supersedes an earlier one
    --inplace                  (2026-12-05) routes of flow v17t8 on, sized INSIDE nextpnr (auto_size.sh's in-place build):
                               the spec's sizes are the iteration's start_I.vh (what the route was synthesised from), it
                               says INPLACE=1 (board_rebuild.sh runs nextpnr's sizer, research/tools/inplace/size_step.sh,
                               as auto_size.sh's build() does), and --part-env takes EVERY knob of the part's export lines
                               (the sizer runs the flow's rule inside the build, so its CA_* / AUTO_* knobs size the route)
Prints one line per kernel (spec written, or why not)."""
import glob
import os
import re
import shutil
import sys

R = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../.."))


def fill(spec, md5):
    s = open(spec).read()
    s2 = re.sub(r"^FASM=.*$", "FASM=%s" % md5[:8], s, flags=re.M)
    open(spec, "w").write(s2)
    print("%s: FASM=%s" % (spec, md5[:8]))


def main():
    if sys.argv[1] == "--fill":
        return fill(sys.argv[2], sys.argv[3])
    args = sys.argv[1:]
    cache = os.path.join(R, "research/data/autorw/cache.tsv")
    if "--cache" in args:
        i = args.index("--cache"); cache = args[i + 1]; del args[i:i + 2]
    # --stagefix (2026-11-22): the routes come from a flow that trimmed with trim_lines.py's stage-aware _SDELAY naming
    # (TRIM_STAGEFIX=1 or AUTO_OVERBUILD in its environment: flows v11 on); ENV gets TRIM_STAGEFIX=1 so that
    # board_rebuild.sh's trim step names those lines the same way (without it they are refused)
    stagefix = "--stagefix" in args
    allr = "--all" in args
    inplace = "--inplace" in args
    args = [a for a in args if a not in ("--stagefix", "--all", "--inplace")]
    # --part-env REQUEST.sh (2026-11-29, opt-in): the farm part's own BDC_* exports go into every spec's ENV. The flow's
    # 2026-12-02: and NEXTPNR_* (flow v16 on: the adopted nextpnr patch's knobs place and route the netlist; a v14 part has none).
    # netlist depends on them (formal A68: v13 / v14 memory routes need BDC_MEM_FASTFALL=2, varshift BDC_SHIFT_MASK=1;
    # without them 16 of 37 routes rebuilt DIFFERENT), and the result lines do not carry them. Only BDC_* (bdc's knobs):
    # the rule's CA_* / AUTO_* knobs size the route, and its sizes are already in the spec's sizes file.
    part_env = ""
    if "--part-env" in args:
        i = args.index("--part-env")
        req = open(args[i + 1]).read()
        del args[i:i + 2]
        kv = []
        for line in req.splitlines():
            if line.startswith("export "):
                if inplace:   # every literal knob (not TC=$NT, a value naming a shell variable, or a quoted one: those
                    # are SUITE_CORNERS="slowmax meas", read only by suite_one.sh, which a rebuild does not run)
                    kv += [w for w in line.split()[1:] if re.match(r"[A-Z][A-Z0-9_]*=[^$\"']*$", w) and not w.startswith("TC=")]
                else:
                    kv += [w for w in line.split()[1:] if re.match(r"(BDC|NEXTPNR)_\w+=", w)]
        part_env = " ".join(kv)
    out, parts = args[0], args[1:]
    memo = {}
    for l in open(cache):
        if l.startswith("#") or not l.strip():
            continue
        f = l.rstrip("\n").split("\t")
        if len(f) >= 4 and f[2] != "none":
            memo[(f[1], f[2])] = f[3]
    best = {}
    last = {}
    for p in parts:
        for rf in sorted(glob.glob(os.path.join(p, "*", "result.txt"))):
            line = open(rf).read().strip().splitlines()[-1] if open(rf).read().strip() else ""
            m = re.match(r"(\S+) (\d+) status=(\S+)", line)
            if not m:
                continue
            k, s, st = m.group(1), int(m.group(2)), m.group(3)
            kv = dict(re.findall(r"(\w+)=(\S+)", line))
            ok = not (st != "PASS" or kv.get("rule") != "clean" or kv.get("bits") != "EQUIVALENT" or "ffmux-clean" not in line)
            if allr:
                last[(k, s)] = (ok, s, os.path.dirname(rf), kv)
                continue
            if not ok:
                continue
            if k not in best or s < best[k][0]:
                best[k] = (s, os.path.dirname(rf), kv)
    if allr:
        best = {"%s_s%d" % ks: v[1:] for ks, v in last.items() if v[0]}
    os.makedirs(out, exist_ok=True)
    for k in sorted(best):
        s, d, kv = best[k]
        kern = re.sub(r"_s\d+$", "", k) if allr else k
        a = os.path.join(d, "auto")
        try:
            lastl = [l for l in open(os.path.join(a, "result.txt")).read().splitlines() if l.startswith("CLEAN it=")][-1]
        except (OSError, IndexError):
            print("%s s%d: no CLEAN line in auto/result.txt: no spec" % (k, s)); continue
        it = re.match(r"CLEAN it=(\d+)", lastl).group(1)
        try:
            seed = open(os.path.join(a, "seed_%s.txt" % it)).read().split()[0]
        except (OSError, IndexError):
            print("%s s%d: no seed_%s.txt: no spec" % (k, s, it)); continue
        sz = os.path.join(a, ("start_%s.vh" if inplace else "sizes_%s.vh") % it)
        if not os.path.exists(sz):
            print("%s s%d: no %s: no spec" % (k, s, os.path.basename(sz))); continue
        env = ""
        m = re.search(r"; search ([^)]*)\)", lastl)
        if m:
            env = m.group(1).strip()
        # flow v11's late finish phase (AUTO_OVERBUILD_LATE): routes symtrim_from <= I <= overbuild_to were built with
        # BD_DEFINES=-DBD_SYMTRIM (auto_size.sh build()); the spec must build them the same way
        try:
            sf = int(open(os.path.join(a, "symtrim_from.txt")).read().split()[0])
            ot = int(open(os.path.join(a, "overbuild_to.txt")).read().split()[0]) if os.path.exists(
                os.path.join(a, "overbuild_to.txt")) else 10 ** 6
            if sf <= int(it) <= ot:
                env = (env + " BD_DEFINES=-DBD_SYMTRIM").strip()
        except (OSError, IndexError, ValueError):
            pass
        if stagefix:
            env = (env + " TRIM_STAGEFIX=1").strip()
        if part_env:
            env = (part_env + " " + env).strip()
        rw = kv.get("rw", "none")
        mlir = "-"
        pm = re.match(r"([a-z0-9_]+)\(memo@", rw)
        if pm and pm.group(1) != "none":
            mlir = memo.get((kern, pm.group(1)))
            if not mlir:
                print("%s s%d: rw=%s has no row in %s: no spec" % (k, s, rw, cache)); continue
        elif rw != "none" and not rw.startswith("none"):
            print("%s s%d: rw=%s not understood: no spec" % (k, s, rw)); continue
        tr = os.path.join(a, "trim_%s.txt" % it)
        has_tr = os.path.exists(tr) and open(tr).read().strip()
        rel = os.path.relpath(out, R)
        szn = "%s_start.vh" % k if inplace else "%s_sizes.vh" % k
        shutil.copy(sz, os.path.join(out, szn))
        if has_tr:
            shutil.copy(tr, os.path.join(out, "%s_trims.txt" % k))
        sdf = kv.get("sdf", "")
        task = os.path.relpath(d, os.path.dirname(os.path.dirname(d)))
        open(os.path.join(out, "%s.spec" % k), "w").write(
            "# %s seed %d, shipped route %s (farm results %s): rule CLEAN, PASS %s draws, bits EQUIVALENT, ffmux-clean;"
            " P=%s; rw=%s\nK=%s\nSEED=%s\nSIZES=%s/%s\nTRIMS=%s\nMLIR=%s\nENV=%s\n%sSDF=%s\nFASM=00000000\n"
            % (kern, s, re.search(r"route=(\S+)", lastl).group(1), task, kv.get("draws", "?"), kv.get("P", "NA"), rw, kern, seed,
               rel, szn, ("%s/%s_trims.txt" % (rel, k)) if has_tr else "-", mlir, env, "INPLACE=1\n" if inplace else "", sdf))
        print("%s s%d it %s seed %s%s%s -> %s.spec" % (k, s, it, seed, " ENV " + env if env else "",
                                                       " MLIR " + mlir if mlir != "-" else "", k))


if __name__ == "__main__":
    main()
