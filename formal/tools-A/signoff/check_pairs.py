#!/usr/bin/env python3
"""check_pairs.py RESEARCH_TREE ROUTE_DIR CORNER OUT [--cap PS] -- formal A117 (research Q-SOS1a), a DIAGNOSTIC.

The sign-off's (b) on a tighten.check() row (rule A, rule B) is, as signoff_audit.b_value computes it, POST-HOC:
check() returns the pair (s*, p*) = (start, late pin) with the smallest (a) margin m*, install_twin's check() replays
THAT pair's two walks, and b_value adds that pair's credit: V = m* + bridge(s*, p*) [+ in-net(s*, p*) if past a bridge].
The sound value of the row is the minimum over EVERY pair (s, p) that check() pairs of m(s, p) + credit(s, p)
(Lean formal/lean/Formal/Signoff/Starts.lean: `sound_bound` is a lower bound, `posthoc_overstates` is not). By
`prune_exact` only the pairs with m(s, p) < V can bind, so this replays exactly those (credits are >= 0).

research's check_starts.py takes the minimum over starts only (each start's WORST late pin, tighten.check with one
start) and leaves the in-net credit out of both sides; this one takes every (start, late pin) pair and the in-net
credit as b_value takes it, with the contenders' in-net splits computed by signoff_netsplit.py.
--cap PS: contenders are collected during the run before the in-net credit of the worst pair is known; a pair is
replayed if m < m* + bridge* + PS (default 3000). The report says if any row's in-net credit exceeded the cap.
--neg PS: the NEGATIVE CONTROL: PS is added to the worst pair's credit (an after-the-fact credit overstated by PS, as
a stale or mismatched record would give); every row with a replayed pair whose m + credit < V + PS must then be flagged.

Runs the sign-off sizer's base run (signoff_size.py --no-size, RESEARCH_TREE's code) in this process. Changes nothing
it measures. Untrusted Python. Writes OUT/pairs.tsv and prints a summary."""
import json, os, pathlib, subprocess, sys

tree = pathlib.Path(sys.argv[1]).resolve()
rd, corner, out = pathlib.Path(sys.argv[2]).resolve(), sys.argv[3], pathlib.Path(sys.argv[4])
CAP = int(sys.argv[sys.argv.index("--cap") + 1]) if "--cap" in sys.argv else 3000
NEG = int(sys.argv[sys.argv.index("--neg") + 1]) if "--neg" in sys.argv else 0   # the negative control (below)
sys.path.insert(0, str(tree / "research" / "tools"))
import signoff_size as SS  # noqa: E402
SO = SS.SO
ROWS = []           # per check() call: (early_pin, worst record, n pairs, [contender (m, s, p, record)])
o_inst = SO.install_twin


def inst(T, skew, CA, *a, **k):
    o_inst(T, skew, CA, *a, **k)
    tw = T.check

    def diag(timing, srcs, late_pins, early_pin, guard_of, confine=None):
        n0 = len(SO.CR["check"])
        res = tw(timing, srcs, late_pins, early_pin, guard_of, confine)
        if res is None or len(SO.CR["check"]) == n0:
            return res
        worst = SO.CR["check"][-1]
        keep = list(SO.CR["check"])
        ms = int(res[0])
        thr = ms + int(worst[10]) + CAP + NEG
        pairs, cont = 0, []
        for s in srcs:                              # the pairs tighten.check() ranges over, with its own margin
            e_tab, l_tab = timing.early(s, confine), timing.late(s, confine)
            if early_pin not in e_tab:
                continue
            for p in late_pins:
                if p not in l_tab:
                    continue
                pairs += 1
                m = e_tab[early_pin] - l_tab[p] - guard_of(p, l_tab[p])
                if (s, p) == (worst[0], worst[2]) or m >= thr:
                    continue
                r = tw(timing, [s], [p], early_pin, guard_of, confine)
                if r is not None and len(SO.CR["check"]) > len(keep):
                    cont.append((int(r[0]), s, p, tuple(SO.CR["check"][-1])))
                SO.CR["check"][:] = keep
        ROWS.append((early_pin, tuple(worst), pairs, cont))
        return res
    T.check = diag


SO.install_twin = inst


def main():
    out.mkdir(parents=True, exist_ok=True)
    pre = "bridge_i.udut."
    sys.argv = [SS.__file__, str(rd), "--corner", corner, "--out", str(out / "so"), "--prefix", pre, "--no-size"]
    SS.main()
    ncr = dict(SS.ST["ncr"])
    # the contenders' in-net splits (signoff_netsplit on the triples the base run did not ask for)
    need = set()
    for _, w, _, cont in ROWS:
        for _, _, _, c in cont:
            if c[13] and c[6] and c[7] and c[8] and c[7] != c[8] and "%s|%s|%s" % (c[6], c[7], c[8]) not in ncr:
                need.add((c[6], c[7], c[8]))
    note = "none needed"
    if need:
        pnr = rd / "pnr" if (rd / "pnr").is_dir() else rd
        cp, op = out / "netsplit_extra_cands.json", out / "netsplit_extra.json"
        cp.write_text(json.dumps(sorted(need)))
        r = subprocess.run([sys.executable, str(tree / "research" / "tools" / "signoff_netsplit.py"),
                            str(pnr / "soak_routed.json"), str(cp), str(op)], stdout=subprocess.PIPE,
                           stderr=subprocess.PIPE, text=True,
                           env={**os.environ, "PYTHONPATH": os.path.join(os.environ["TC_RS"], "openxc7-src",
                                                                         "prjxray")})
        if r.returncode == 0:
            for k_, v in json.loads(op.read_text()).items():
                if v.get(corner):
                    ncr.setdefault(k_, v[corner])
            note = "%d extra triple(s) split" % len(need)
        else:
            note = "extra split FAILED (contenders' in-net credit taken as 0: may flag a pair falsely): " + \
                r.stderr.strip()[-200:]

    def cred(c, neg=0):     # b_value's BRIDGE branch: bridge credit + the in-net split only past a bridge (nok)
        return int(c[10]) + (ncr.get("%s|%s|%s" % (c[6], c[7], c[8]), 0) if c[13] else 0) + neg
    nover, ncap, lines = 0, 0, []
    for ep, w, npairs, cont in ROWS:
        V = int(w[3]) + cred(w, NEG)
        if cred(w) - int(w[10]) > CAP:
            ncap += 1
        best = (V, w[0], w[2], int(w[3]), cred(w, NEG))
        nxt = None          # the closest other pair's credited margin (None: no other pair replayed)
        for m, s, p, c in cont:
            v = m + cred(c)
            nxt = v if nxt is None else min(nxt, v)
            if v < best[0]:
                best = (v, s, p, m, cred(c))
        over = V - best[0]
        nover += over > 0
        lines.append((over, ep, V, best, npairs, len(cont), w, nxt))
    lines.sort(key=lambda x: (-x[0], x[1]))
    with open(out / "pairs.tsv", "w") as f:
        f.write("early_pin\tposthoc_b\tsound_b\toverstated_ps\tworst_start\tworst_pin\tworst_a\tworst_credit\t"
                "bind_start\tbind_pin\tbind_a\tbind_credit\tpairs\treplayed\tnext_b\tgap_ps\n")
        for over, ep, V, b, npairs, nc, w, nxt in lines:
            f.write("\t".join(map(str, (ep, V, b[0], over, w[0], w[2], w[3], V - int(w[3]), b[1], b[2], b[3], b[4],
                                        npairs, nc, nxt, "" if nxt is None else nxt - V))) + "\n")
    gaps = [x[7] - x[2] for x in lines if x[7] is not None]
    print("check_pairs %s %s%s: %d check() call(s); %d pair(s) in all, %d replayed (m < m* + bridge* + %d); "
          "%d call(s) where another pair binds below the post-hoc (b); in-net: %s; rows whose worst in-net credit "
          "exceeded the cap: %d; least gap (closest other pair - post-hoc) %s ps" % (rd.parent.name, corner,
                                    " NEG %d" % NEG if NEG else "", len(ROWS), sum(x[4] for x in lines),
                                    sum(x[5] for x in lines), CAP, nover, note, ncap,
                                    min(gaps) if gaps else "n/a"))
    for over, ep, V, b, npairs, nc, w, nxt in lines[:12]:
        if over <= 0:
            break
        print("  OVERSTATED by %4d ps  %-58s post-hoc %+d (start %s pin %s: a %+d credit %d); sound %+d (start %s "
              "pin %s: a %+d credit %d)" % (over, ep.replace(pre, "")[:58], V, w[0].replace(pre, ""),
                                           w[2].replace(pre, ""), int(w[3]), V - int(w[3]), b[0],
                                           b[1].replace(pre, ""), b[2].replace(pre, ""), b[3], b[4]))
    return 0


if __name__ == "__main__":
    sys.exit(main())
