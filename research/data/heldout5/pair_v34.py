#!/usr/bin/env python3
"""pair_v34.py -- read memtree2p_ab (re-cut, research/data/heldout5/t2p_v34.sh) against its control, the v34 refresh's own rows
of the same (kernel, seed, form) at the same rule code (helper memtree2p, 2026-12-23). Decision rule: PREDICTION.md.

  python3 pair_v34.py --arm results/memtree2p_ab [--arm ...] --ctl results/<refresh request> [--ctl ...]
                      --ctl-rule-code CODE [--fig kwin] [--also kwin_smax_ps,kwin_meas_ps] [--rerun DIR ...]

A row = the first line of DIR/<task>/result.txt: the v34 body's "status=... kernel=K seed=S form=F ... || suite: ..." (its
tokens before " || suite: "; suite_one's own tokens, e.g. kwin=, where the body has none), or "<kernel> <seed> key=value ...". Only test_memory_10 / test_memory_18
rows are read (the only circuits the patch changes: census.tsv). The form is the row's form= token, else x2 (both kernels
have only the x2 form; said in the output). Refused, each listed and never paired:
  - a control row whose rule_code= is not CODE (or has none), an arm row whose ctl_rule_code= is not CODE (or arm=t2p is
    missing), any row whose status is FLOW-FAILED;
  - a second row for one (kernel, seed, form) on one side, unless its directory is declared with --rerun (it then replaces
    the other; audit C1-11): otherwise exit 1.
Per pair: status, bits, so_slow / so_fast (CLEAN / NOT-CLEAN, gating count g), collision_files, figure. Decision:
  test 1 holds iff every arm row is status=PASS and bits=EQUIVALENT wherever its control is, CLEAN at a corner wherever the
         control is CLEAN there, with g no larger than the control's where the control is NOT-CLEAN, and collision_files=0
         on every arm row (a count-level check: the gating ROWS of a NOT-CLEAN pair are read by hand);
  test 2 holds iff each kernel has 4 pairs with the figure and its geomean arm / ctl <= 0.97 (PREDICTION.md, as stamped);
         fewer than 4 pairs on a kernel = UNDECIDED. A pair > 1.03 is flagged (heldout5 README's stricter reading).
  The figure is result.txt's kwin= (PREDICTION.md's, as stamped; under the v34 body: the kernel window of the two SLOW
  vertex runs); the v34 body's kwin_smax_ps and kwin_meas_ps are printed beside it.
Exit 0 after printing (the verdict is in the output), 1 on a refused duplicate, 2 on bad arguments."""
import argparse, glob, math, os, re, sys

KERNELS = ("test_memory_10", "test_memory_18")


def rows(dirs, side, code, reruns, refused):
    got = {}
    for d in dirs:
        for f in sorted(glob.glob(os.path.join(d, "*", "result.txt"))):
            line = open(f).readline().strip()
            # the v34 body's line: "status=... kernel=K seed=S form=F ... || suite: <suite_one.sh's line>"; an older body's
            # (heldout5's t2p_ab.sh, suite_one.sh's own): "K S status=..."; refresh tokens are read before " || suite: "
            head, _, suite = line.partition(" || suite: ")
            tok = head.split()
            kv = dict(t.split("=", 1) for t in tok if "=" in t)
            sk = dict(t.split("=", 1) for t in suite.split() if "=" in t)
            for k_, v_ in sk.items():
                kv.setdefault(k_, v_)       # suite_one's kwin= etc., never over a refresh token
            if "kernel" in kv:
                k0, s0 = kv["kernel"], kv.get("seed", "")
            elif len(tok) >= 2:
                k0, s0 = tok[0], tok[1]
            else:
                continue
            if k0 not in KERNELS:
                continue
            key = (k0, s0, kv.get("form", "x2"))
            why = None
            if kv.get("status", "").startswith("FLOW-FAILED") or "status" not in kv:
                why = "status " + kv.get("status", "none")
            elif side == "ctl" and kv.get("rule_code") != code:
                why = f"rule_code={kv.get('rule_code', 'none')} (control code {code})"
            elif side == "arm" and (kv.get("arm") != "t2p" or kv.get("ctl_rule_code") != code):
                why = f"arm={kv.get('arm', 'none')} ctl_rule_code={kv.get('ctl_rule_code', 'none')} (control code {code})"
            if why:
                refused.append(f"{side} {f}: {why}")
                continue
            rd = os.path.dirname(f)
            if key in got:
                if rd in reruns or os.path.dirname(rd) in reruns:
                    refused.append(f"{side} {got[key][0]}: replaced by declared rerun {rd}")
                elif got[key][0] in reruns or os.path.dirname(got[key][0]) in reruns:
                    refused.append(f"{side} {rd}: a row the declared rerun {got[key][0]} replaces")
                    continue
                else:
                    print(f"REFUSED: two {side} rows for {key}: {got[key][0]} and {rd}, no --rerun declared (C1-11)")
                    sys.exit(1)
            got[key] = (rd, kv)
    return got


def corner(v):
    """so_slow / so_fast token -> (CLEAN|NOT-CLEAN|NO-CHECK|NONE, g or None)"""
    if not v:
        return ("NONE", None)
    m = re.match(r"^(CLEAN|NOT-CLEAN|NO-CHECK)", v)
    g = re.search(r"[(,]g(\d+)", v)
    return (m.group(1) if m else "NONE", int(g.group(1)) if g else None)


def num(v):
    try:
        return float(v)
    except (TypeError, ValueError):
        return None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--arm", action="append", required=True)
    ap.add_argument("--ctl", action="append", required=True)
    ap.add_argument("--ctl-rule-code", required=True)
    ap.add_argument("--fig", default="kwin")
    ap.add_argument("--also", default="kwin_smax_ps,kwin_meas_ps")
    ap.add_argument("--rerun", action="append", default=[])
    a = ap.parse_args()
    refused = []
    arm = rows(a.arm, "arm", a.ctl_rule_code, set(a.rerun), refused)
    ctl = rows(a.ctl, "ctl", a.ctl_rule_code, set(a.rerun), refused)
    for r in refused:
        print("refused:", r)
    t1, per = True, {k: [] for k in KERNELS}
    also = [x for x in a.also.split(",") if x]
    print(f"figure {a.fig} (arm / ctl); beside it {', '.join(also)}; control rule code {a.ctl_rule_code}")
    for key in sorted(set(arm) | set(ctl)):
        if key not in arm or key not in ctl:
            print(f"{key[0]} s{key[1]} {key[2]}: {'no arm row' if key not in arm else 'no control row'} (not a pair)")
            continue
        ka, kc = arm[key][1], ctl[key][1]
        bad = []
        if kc.get("status") == "PASS" and ka.get("status") != "PASS":
            bad.append(f"PASS lost ({ka.get('status')})")
        if kc.get("bits") == "EQUIVALENT" and ka.get("bits") != "EQUIVALENT":
            bad.append(f"bits {ka.get('bits')}")
        for c in ("so_slow", "so_fast"):
            (sa, ga), (sc, gc) = corner(ka.get(c)), corner(kc.get(c))
            if sc == "CLEAN" and sa != "CLEAN":
                bad.append(f"{c} {sa} where the control is CLEAN")
            elif sc == "NOT-CLEAN" and (sa not in ("CLEAN", "NOT-CLEAN") or ga is None or gc is None or ga > gc):
                bad.append(f"{c} {sa} g{ga} vs control g{gc} (rows by hand)")
        if ka.get("collision_files") != "0":
            bad.append(f"collision_files={ka.get('collision_files', 'none')}")
        fa, fc = num(ka.get(a.fig)), num(kc.get(a.fig))
        r = fa / fc if fa and fc else None
        if r is not None:
            per[key[0]].append(r)
        side = " ".join(f"{x} {ka.get(x, '-')}/{kc.get(x, '-')}" for x in also)
        print(f"{key[0]} s{key[1]} {key[2]}: status {ka.get('status')}/{kc.get('status')} so_slow {ka.get('so_slow', '-')}"
              f"/{kc.get('so_slow', '-')} so_fast {ka.get('so_fast', '-')}/{kc.get('so_fast', '-')} collision_files "
              f"{ka.get('collision_files', '-')} {a.fig} {ka.get(a.fig, '-')}/{kc.get(a.fig, '-')} ratio "
              f"{'%.3f' % r if r else 'NA'} | {side}{' | TEST1: ' + '; '.join(bad) if bad else ''}")
        if bad:
            t1 = False
    t2 = "HOLDS"
    for k in KERNELS:
        v = per[k]
        if len(v) < 4:
            print(f"{k}: {len(v)} pairs with {a.fig}: UNDECIDED")
            t2 = "UNDECIDED" if t2 == "HOLDS" else t2
            continue
        gm = math.exp(sum(math.log(x) for x in v) / len(v))
        ok = gm <= 0.97
        hi = [x for x in v if x > 1.03]
        print(f"{k}: n={len(v)} geomean {gm:.3f} range {min(v):.3f}-{max(v):.3f}: {'holds' if ok else 'FAILS'}"
              f"{'; FLAG: %d pair(s) > 1.03 (README reading)' % len(hi) if hi else ''}")
        if not ok:
            t2 = "FAILS"
    print(f"test 1 {'HOLDS' if t1 else 'FAILS'}; test 2 {t2}; tests 0 (formal) and 3 (census) are not read here")
    return 0


if __name__ == "__main__":
    sys.exit(main())
