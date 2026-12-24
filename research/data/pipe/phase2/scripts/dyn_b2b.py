#!/usr/bin/env python3
"""dyn_b2b.py KERNEL FIXTURE_DIR [VECFILE] -- Dynamatic's side of pipelining across calls (helper pipe, 2026-12-23).

Uses research/tools/suite/dynamatic_est.py unchanged (imported): Dynamatic's own on-merges buffer placement, then its
cycle-level model of Dynamatic's Verilog units.  dynamatic_est.py runs ONE call from reset with the environment always
ready.  Here the same buffered circuit is run three ways over the same call list, every result checked IN ORDER
against the kernel's C (dynamatic_est.Oracle):
  RESET  one call per run from reset (dynamatic_est.py's own figure): sum of cycles per call;
  SEQ    one run, calls back to back WITHOUT the reset: call j+1's arguments and start are offered the cycle after every
         end operand of call j was taken (today's bench order, PROGRAM 4.2 "fed back to back without the reset");
  PIPE   one run, every argument channel offered call j+1 the cycle after it handed call j over (valid / ready), results
         taken at once (ready = 1): the next call enters as soon as its input stage is free.
Prints:  DYNB2B kernel=K n=N reset_cyc=.. seq=<PASS|WRONG..|HANG> seq_cyc=.. pipe=<..> pipe_cyc=.. seq_over_pipe=..
Read-only arrays (no store in the circuit) are the C main()'s, the same every call; a kernel that stores is refused
(each call would see the last one's output; overlapping them is a different program).  Cycles only: Dynamatic's period
does not change with the call order, so the cycle ratio is its throughput ratio at a fixed clock.
"""
import collections, os, sys

REPO = os.environ.get("PIPE_REPO", "/tmp/bot/tmp/wt_pipe")
sys.path.insert(0, os.path.join(REPO, "research/tools/suite"))
import dynamatic_est as de  # noqa: E402


def run_stream(sim, calls, mems, mode, max_cycles):
    """mode 'SEQ' or 'PIPE'.  Returns (status, cycles of the last end, list of out tokens per end channel)."""
    cir = sim.cir
    V, R, D = sim.V, sim.R, sim.D
    for i in range(len(V)):
        V[i] = R[i] = False
        D[i] = 0
    sim.memories = {k: list(v) for k, v in mems.items()}
    sim.stores = 0
    for u in sim.units:
        u.reset()
    chans = []   # per argument channel: [chan, values per call, next index, taken this cycle]
    for name, kind, c, w in cir.args:
        if kind == "memref":
            continue
        vals = [((cl.get(name, 0)) & de.mask(w)) if kind == "scalar" else 0 for cl in calls]
        chans.append([c, vals, 0])
    N = len(calls)
    got = {c: [] for c in cir.end_ins}
    for c in cir.end_ins:
        R[c] = True
    order = sim.order
    seq = [u for u in sim.units if u.seq]
    by_chan = collections.defaultdict(list)
    for u in sim.units:
        for c in u.ins + u.outs:
            by_chan[c].append(u)
    nbr = {id(u): [v for c in u.ins + u.outs for v in by_chan[c] if v is not u] for u in sim.units}
    for cyc in range(max_cycles):
        done_calls = min(len(v) for v in got.values())
        for e in chans:
            c, vals, nx = e
            ok = nx < N and (mode == "PIPE" or nx <= done_calls)
            V[c] = ok
            D[c] = vals[nx] if nx < N else 0
        work = list(order)   # full settle every cycle (slower, no event shortcut: the env changes every cycle here)
        queued = set(map(id, work))
        dq = collections.deque(work)
        evals, limit = 0, 1000 * len(order)
        while dq:
            u = dq.popleft()
            queued.discard(id(u))
            evals += 1
            if u.comb():
                for v in nbr[id(u)]:
                    if id(v) not in queued:
                        queued.add(id(v))
                        dq.append(v)
            if evals > limit:
                return ("COMBLOOP@%d" % cyc, cyc, got)
        for c in got:
            if V[c] and R[c]:
                got[c].append((cyc + 1, D[c]))
        for e in chans:
            if V[e[0]] and R[e[0]]:
                e[2] += 1
        if all(len(v) >= N for v in got.values()):
            return ("DONE", max(v[N - 1][0] for v in got.values()), got)
        for u in seq:
            u.tick()
    return ("HANG", max_cycles, got)


def main():
    k, fxdir = sys.argv[1], sys.argv[2]
    vecfile = sys.argv[3] if len(sys.argv) > 3 else None
    max_cycles = 400000
    fixture = de.find_fixture(k, [fxdir])
    if not fixture:
        print("DYNB2B kernel=%s status=no-fixture" % k); return
    import tempfile
    work = tempfile.mkdtemp(prefix="dynb2b_", dir=os.environ.get("TMPDIR", "/tmp"))
    exp = de.place_buffers(fixture, os.path.join(work, k))
    cir = de.Circuit(exp)
    sim = de.Sim(cir)
    src = de.find_source(k, fixture)
    orc = de.Oracle(src, cir)
    scalars = [(name, w) for name, kind, c, w in cir.args if kind == "scalar"]
    has_mem = any(kind == "memref" for name, kind, c, w in cir.args)
    if any("store" in u.kind or u.kind == "store" for u in sim.units) or any(type(u).__name__ == "Store" for u in sim.units):
        print("DYNB2B kernel=%s status=refused(stores: each call would see the last one's output)" % k); orc.close(); return
    if vecfile and de.is_v2(vecfile):
        print("DYNB2B kernel=%s status=refused(v2 per-call arrays)" % k); orc.close(); return
    if vecfile:
        mems = orc.main_call()[1] if has_mem else {}
        calls = [de.words_to_args(k, scalars, v) for v in de.read_vectors(vecfile)]
    else:
        sc, mems, _, _ = orc.main_call()
        calls = [sc] * 4
    expect = orc.calls(calls, mems)
    orc.close()
    reset_cyc = 0
    for cl in calls:
        r = sim.run(cl, mems, max_cycles)
        reset_cyc += r["cycles"] if r.get("done") else max_cycles
    outc = [c for c in cir.end_ins if cir.width[c] > 0]
    line = ["DYNB2B kernel=%s n=%d reset_cyc=%d" % (k, len(calls), reset_cyc)]
    cyc = {}
    for mode in ("SEQ", "PIPE"):
        st, last, got = run_stream(sim, calls, mems, mode, max_cycles)
        if st != "DONE":
            line.append("%s=%s(%s)" % (mode.lower(), st, ",".join(str(len(v)) for v in got.values())))
            continue
        bad = 0
        for c in outc[:1]:
            for j, (t, val) in enumerate(got[c][:len(calls)]):
                e = expect[j][0]
                if e is not None and val != e:
                    bad += 1
        line.append("%s=%s %s_cyc=%d" % (mode.lower(), "PASS" if not bad else "WRONG%d" % bad, mode.lower(), last))
        cyc[mode] = last
    if "SEQ" in cyc and "PIPE" in cyc:
        line.append("seq_over_pipe=%.3f reset_over_pipe=%.3f" % (cyc["SEQ"] / cyc["PIPE"], reset_cyc / cyc["PIPE"]))
    print(" ".join(line))


if __name__ == "__main__":
    main()
