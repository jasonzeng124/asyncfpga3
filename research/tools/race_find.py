#!/usr/bin/env python3
"""race_find.py ROUTED_JSON ARCS_TSV OUTDIR [N] -- every latch-fed steer race of a route (formal B21's kind), each
written as a research/tools/race_mc.py spec and run through it.

The race: a steer LUT (`*.u$LUT6` / `*.u$LUT5` of a bd_steer) reads its condition from a link's data latch (`L.lat.odd.u`,
transparent while L's controller is high) and its request from its join, one of whose inputs is the same link's request
line (`L.rdly.chain.g[last].u`). Both start at the rise of L's controller (`L.ctl.u.u/O6`):
  condition S: ctl -> lat.odd (enable pin) -> lat.odd -> the steer's condition pin -> the steer's output
  request   F: ctl -> rdly g[0] -> ... -> g[last] -> the join's pin -> the join -> the steer's request pin -> the output
The condition must arrive first. Everything is read from xray_delay.py's --arcs table (the IC arcs are the route's
nets, src pin -> dst pin; the IO arcs a cell's pin -> output). Prints one line per race: the steer half, the link, the
corner margins with no scatter and race_mc's distribution over N model points (default 100000).
race_mc runs in this process (race_mc.load / race_mc.run): the route's arc table and routed JSON are read once, not once
per race, and the races run CA_JOBS at a time (default 1) in forked workers. The lines come in the order the races were
found, after the last race (on an error, after the last race found before it); they are those of one race_mc.py process
per race (research/data/speed/unseen/racefind/)."""
import contextlib
import io
import os
import re
import sys
import traceback

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))   # race_mc.py beside it, under python3 -I too
import race_mc  # noqa: E402


def main():
    rj, tsv, out = sys.argv[1:4]
    n = sys.argv[4] if len(sys.argv) > 4 else "100000"
    os.makedirs(out, exist_ok=True)
    ic, io = {}, {}
    hdr = None
    for ln in open(tsv):
        f = ln.rstrip("\n").split("\t")
        if hdr is None:
            hdr = f
            continue
        d = dict(zip(hdr, f))
        if d["kind"] == "IC":
            ic.setdefault(d["dst"], []).append(d["src"])
        elif d["kind"] == "IO":
            io.setdefault(d["src"].rpartition("/")[0], set()).add((d["src"].rpartition("/")[2], d["dst"].rpartition("/")[2]))
    re_steer = re.compile(r"^(?P<p>.*\.)(?P<st>ucond_br\d+)\.u\$LUT(?P<h>[56])/(?P<pin>A\d)$")
    races = []
    # a latch-fed steer whose request pin the patterns below do not find is a line of its own ("skipped"), which
    # race_pad.py makes a gating row R! (PROGRAM 2026-12-22 23:16 item 4; npnr review 12-23 finding 7): never no row
    nofind = {}
    for dst, srcs in ic.items():
        m = re_steer.match(dst)
        if not m:
            continue
        for src in srcs:
            ml = re.match(r"^(?P<L>.+)\.lat\.odd\.u/O6$", src)
            if not ml:
                continue
            L = ml.group("L")
            steer = dst.rpartition("/")[0]
            out_pin = "O6" if m.group("h") == "6" else "O5"
            # the request pin: from a join that reads L's request line (each prefix and pattern made once, not per pin)
            sp, rl = steer + "/", re.compile(re.escape(L) + r"\.rdly\.chain\.g\[\d+\]\.u/O6$")
            for dst2, srcs2 in ic.items():
                if not dst2.startswith(sp) or dst2 == dst:
                    continue
                for s2 in srcs2:
                    j = s2.rpartition("/")[0]
                    if "_j." not in j:
                        continue
                    jp = j + "/"
                    gl = [s3 for d3, ss in ic.items() if d3.startswith(jp) for s3 in ss if rl.match(s3)]
                    if not gl:
                        continue
                    races.append((steer, m.group("pin"), dst2.rpartition("/")[2], out_pin, L, j, gl[0]))
            if not any(r[0] == steer and r[1] == m.group("pin") and r[4] == L for r in races):
                nofind.setdefault((steer, m.group("pin"), L), "%s %s: skipped (condition %s: request pin not found, no "
                                  "join of the steer reads %s's request line)" % (steer, L, m.group("pin"), L))
    esc = lambda s: re.escape(s)
    seen = set()
    # in the order found: a skipped race's line (str), or a race's (spec lines, N, line fields); the steers whose
    # request pin was not found first
    todo = list(nofind.values())
    try:
        trace(races, ic, esc, seen, todo, n, out)
    except Exception:  # the races found before the error print, as their race_mc.py runs did before it
        report(rj, tsv, todo)
        raise
    report(rj, tsv, todo)


def trace(races, ic, esc, seen, todo, n, out):
    """each race of RACES (once per steer half and pins) traced to its spec file in OUT, appended to TODO"""
    for steer, cpin, rpin, opin, L, j, glast in races:
        key = (steer, cpin, rpin)
        if key in seen:
            continue
        seen.add(key)
        ctl = L + ".ctl.u.u/O6"
        if not any(ctl in ss for ss in ic.values()):      # bd_c2n_split (cells/rtl/bd_ce.v): q is the O6 half's
            ctl = L + ".ctl.u.u$LUT6/O6"
        lat = L + ".lat.odd.u"
        lp, r0 = lat + "/", re.compile(re.escape(L) + r"\.rdly\.chain\.g\[0\]\.u/A\d$")
        en = [d for d, ss in ic.items() if d.startswith(lp) and ctl in ss]
        g0 = [d for d, ss in ic.items() if r0.match(d) and ctl in ss]
        if len(en) != 1 or len(g0) != 1:
            todo.append("%s %s: skipped (enable pins %d, request-line entries %d)" % (steer, L, len(en), len(g0)))
            continue
        lines = ["# %s condition %s (latch %s) vs request %s (join %s); generated by race_find.py" % (steer, cpin, lat, rpin, j),
                 "S IC %s %s" % (esc(ctl), esc(en[0])),
                 "S IO %s %s" % (esc(en[0]), esc(lat + "/O6")),
                 "S IC %s %s" % (esc(lat + "/O6"), esc(steer + "/" + cpin)),
                 "S IO %s %s" % (esc(steer + "/" + cpin), esc(steer + "/" + opin)),
                 "F IC %s %s" % (esc(ctl), esc(g0[0]))]
        # the request line, element by element, to g[last]
        k, cur = 0, g0[0]
        while True:
            gk = "%s.rdly.chain.g[%d].u" % (L, k)
            lines.append("F IO %s %s" % (esc(cur), esc(gk + "/O6")))
            if gk + "/O6" == glast:
                break
            np_, go = "%s.rdly.chain.g[%d].u/" % (L, k + 1), gk + "/O6"
            nxt = [d for d, ss in ic.items() if d.startswith(np_) and go in ss]
            if len(nxt) != 1:
                lines = None
                break
            lines.append("F IC %s %s" % (esc(gk + "/O6"), esc(nxt[0])))
            cur, k = nxt[0], k + 1
        if lines is None:
            todo.append("%s %s: skipped (request line not traced)" % (steer, L))
            continue
        jp = j + "/"
        jin = [d for d, ss in ic.items() if d.startswith(jp) and glast in ss]
        if len(jin) != 1:
            todo.append("%s %s: skipped (join pin not found)" % (steer, L))
            continue
        jo = j + "/O6"
        lines += ["F IC %s %s" % (esc(glast), esc(jin[0])),
                  "F IO %s %s" % (esc(jin[0]), esc(jo)),
                  "F IC %s %s" % (esc(jo), esc(steer + "/" + rpin)),
                  "F IO %s %s" % (esc(steer + "/" + rpin), esc(steer + "/" + opin))]
        name = re.sub(r"[^\w]+", "_", "%s_%s" % (steer.split(".")[-2] + steer[-1], cpin))
        spec = os.path.join(out, name + ".txt")
        open(spec, "w").write("\n".join(lines) + "\n")
        # race_mc reads the spec as written now (two races can share a spec name; the later one's file stays)
        todo.append((open(spec).readlines(), n, (steer, opin, cpin, rpin, L)))


def report(rj, tsv, todo):
    """race_mc on TODO's races (run_races), then one line per entry of TODO, in its order"""
    outs = iter(run_races(rj, tsv, [t[:2] for t in todo if not isinstance(t, str)]))
    for t in todo:
        if isinstance(t, str):
            print(t)
            continue
        (steer, opin, cpin, rpin, L), (out, err) = t[2], next(outs)
        o = out.splitlines()
        corners = [l.split("= ")[-1] for l in o if l.startswith("corner")]
        dist = [l for l in o if l.startswith("model points")]
        below = [l.strip() for l in o if l.strip().startswith("below")]
        print("%s (%s cond %s, req %s) link %s: corners %s | %s | %s" % (
            steer.replace("bridge_i.udut.", ""), opin, cpin, rpin, L.replace("bridge_i.udut.", ""), " / ".join(corners),
            dist[0].split(": ", 1)[1] if dist else err.strip()[-200:], below[0] if below else ""))


ROUTE = []   # race_mc.load()'s inputs of the route, or (the exception it raised, its traceback); read before any fork


def race_one(job):
    """race_mc on one spec, as race_mc.py SPEC N would run it: (its stdout, its stderr) -- the stderr is sys.exit's
    message, or a traceback (formatted here: its frames are not the script's)"""
    lines, n = job
    buf, err = io.StringIO(), ""
    try:
        with contextlib.redirect_stdout(buf):
            n = int(n)
            rules, chain = race_mc.spec_rules(lines)
            if len(ROUTE) == 2:
                raise ROUTE[0].with_traceback(ROUTE[1])
            race_mc.run(rules, chain, n, ROUTE[0])
    except SystemExit as e:
        err = "" if e.code is None or isinstance(e.code, int) else str(e.code)
    except Exception:
        err = traceback.format_exc()
    return buf.getvalue(), err


def run_races(rj, tsv, jobs):
    """race_one for each (spec lines, N) of jobs, results in jobs' order; CA_JOBS (the task's cores, as corner_audit.py
    uses them) at a time in forked workers.  A worker that dies (a kill) breaks the pool: then every race again here."""
    if not jobs:
        return []
    try:
        ROUTE[:] = [race_mc.load(rj, tsv)]
    except Exception as e:
        ROUTE[:] = [e, e.__traceback__]
    try:
        k = max(1, int(os.environ.get("CA_JOBS", "1") or 1))
    except ValueError:
        k = 1
    if k > 1 and len(jobs) > 1:
        import multiprocessing
        from concurrent.futures import ProcessPoolExecutor
        from concurrent.futures.process import BrokenProcessPool
        sys.stdout.flush()
        sys.stderr.flush()
        try:
            with ProcessPoolExecutor(min(k, len(jobs)), mp_context=multiprocessing.get_context("fork")) as ex:
                return list(ex.map(race_one, jobs))
        except BrokenProcessPool:
            pass
    return [race_one(j) for j in jobs]


if __name__ == "__main__":
    main()
