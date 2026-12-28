#!/usr/bin/env python3
"""phase_prof.py ROOT_PID OUT [INTERVAL_S] -- where a farm task's time goes, by phase.

Samples the process tree under ROOT_PID every INTERVAL_S seconds (default 2) from /proc, classifies each process by
its command line into a phase (yosys, nextpnr, rule, gls-sdf, gls-compile, gls-sim, ...), and charges each phase:
  cpu_s   the CPU seconds its processes used (utime + stime deltas between samples; exact for processes that live
          across a sample, so a process shorter than one interval is missed -- see 'unseen' below);
  wall_s  each sample interval split among the phases that used CPU in it, in proportion to their CPU (so the wall
          column sums to the task's wall time; 'idle' gets an interval nobody used CPU in);
  peak    the most processes of that phase seen at once (parallelism).
'unseen' = the CPU the root's reaped children account for (cutime + cstime) minus everything sampled: short processes.
Writes OUT (one table) when ROOT_PID exits or on SIGTERM / SIGINT, and every 5 minutes meanwhile (so a task killed at the
time limit still leaves a table). No flow file is read or changed: the profile cannot change a result.
"""
import os, sys, time, signal, re

CLK = os.sysconf('SC_CLK_TCK')
# first match wins; tested against "exe argv1 argv2 ..." (exe and script basenames)
RULES = [
    ('nextpnr',        re.compile(r'(^|/)nextpnr-xilinx\b')),
    ('yosys',          re.compile(r'(^|/)(yosys|yosys-abc)\b')),
    # the compiled simulator (research/tools/eventgraph/gensim.sh) in the same two phases as iverilog / vvp: gen_sim.py's
    # code generation and gcc's cc1 compile it, the binary GENSIM_CACHE/<hash>_<key>/gensim runs it
    ('gls-compile',    re.compile(r'(^|/)(iverilog|ivl|ivlpp)\b|(^|/)cc1(\s|$)|gen_sim\.py')),
    ('gls-sim',        re.compile(r'(^|/)vvp\b|(^|/)gensim(\s|$)')),
    ('gls-delaycalc',  re.compile(r'xray_delay\.py')),
    ('gls-decode',     re.compile(r'fasm2net\.py')),
    ('gls-equiv',      re.compile(r'fasm_equiv\.py')),
    ('gls-gen',        re.compile(r'cells/gls/|band_inst_list\.py')),
    ('rule',           re.compile(r'(corner_audit|ca_fast|merge_rules|size_step|skew|tighten|race_pad|caphold)\w*\.(py|sh)')),
    ('eventgraph',     re.compile(r'research/tools/eventgraph/')),
    ('bitstream',      re.compile(r'fasm2frames|xc7frames2bit|bitread|segprint')),
    ('checks',         re.compile(r'ffmux_scan|fasm_audit|toolchain\.sh')),
    ('bdc',            re.compile(r'(^|/)bdc/|dynamatic-opt|mlir')),
    ('python-other',   re.compile(r'^(\S*/)?python3?(\.\d+)?(\s|$)')),
]


def cmdline(pid):
    try:
        with open(f'/proc/{pid}/cmdline', 'rb') as f:
            a = f.read().split(b'\0')
        return [x.decode('utf-8', 'replace') for x in a if x]
    except OSError:
        return None


def classify(argv):
    if not argv:
        return 'other'
    s = ' '.join(argv[:3])
    for name, rx in RULES:
        if rx.search(s):
            return name
    return 'shell-other'


def stat(pid):
    try:
        with open(f'/proc/{pid}/stat') as f:
            t = f.read()
    except OSError:
        return None
    r = t.rfind(')')
    f = t[r + 2:].split()
    # fields after ')': state(0) ppid(1) ... utime(11) stime(12) cutime(13) cstime(14) ... starttime(19)
    return int(f[1]), int(f[11]) + int(f[12]), int(f[13]) + int(f[14]), int(f[19])


def tree(root):
    kids, info = {}, {}
    for d in os.listdir('/proc'):
        if not d.isdigit():
            continue
        s = stat(int(d))
        if s is None:
            continue
        info[int(d)] = s
        kids.setdefault(s[0], []).append(int(d))
    out, todo = [], [root]
    while todo:
        p = todo.pop()
        if p in info:
            out.append(p)
            todo.extend(kids.get(p, []))
    return out, info


def main():
    root, outp = int(sys.argv[1]), sys.argv[2]
    iv = float(sys.argv[3]) if len(sys.argv) > 3 else 2.0
    t0 = time.time()
    seen = {}          # (pid, starttime) -> (phase, last cpu ticks)
    cpu, wall, peak, who = {}, {}, {}, {}
    me = os.getpid()
    root_child0 = None
    state = {'stop': False}

    def stop(*_):
        state['stop'] = True
    signal.signal(signal.SIGTERM, stop)
    signal.signal(signal.SIGINT, stop)

    def write(final):
        tot_cpu = sum(cpu.values()) / CLK
        rs = stat(root)
        unseen = None
        if rs is not None and root_child0 is not None:
            live = sum(v for _, v in seen.values())
            unseen = (rs[2] - root_child0 + live) / CLK - tot_cpu
        el = time.time() - t0
        rows = sorted(set(cpu) | set(wall), key=lambda k: -wall.get(k, 0))
        tmp = outp + '.tmp'
        with open(tmp, 'w') as f:
            f.write(f'# phase_prof: root {root}, interval {iv:g} s, elapsed {el:.0f} s ({el/60:.1f} min), '
                    f'{"final" if final else "partial"}\n')
            f.write('phase          wall_s  wall_%   cpu_s  peak\n')
            for k in rows:
                w = wall.get(k, 0.0)
                f.write(f'{k:<13} {w:7.0f} {100*w/max(el,1e-9):6.1f}% {cpu.get(k,0)/CLK:7.0f} {peak.get(k,0):5d}\n')
            f.write(f'{"total":<13} {el:7.0f} {100.0:6.1f}% {tot_cpu:7.0f}\n')
            for k in ('python-other', 'shell-other', 'gls-sim', 'gls-compile'):
                top = sorted(who.get(k, {}).items(), key=lambda x: -x[1])[:6]
                if top:
                    f.write(f'# {k} top: ' + ', '.join(f'{n} {c/CLK:.0f}s' for n, c in top) + '\n')
            if unseen is not None:
                f.write(f'unseen_cpu_s {unseen:.0f} (processes shorter than one interval; reaped-children CPU '
                        f'of the root minus everything sampled)\n')
        os.replace(tmp, outp)

    last_t, last_w = time.time(), time.time()
    while not state['stop']:
        pids, info = tree(root)
        if root not in info:
            break
        if root_child0 is None:
            root_child0 = info[root][2]
        now = time.time()
        dt = now - last_t
        last_t = now
        used, count = {}, {}
        alive = set()
        for p in pids:
            if p == root or p == me:
                continue
            _, ticks, _, st = info[p]
            key = (p, st)
            alive.add(p)
            if key not in seen:
                ph = classify(cmdline(p))
                seen[key] = (ph, 0)      # CPU before the first sight is charged too: it started after the last sample
            ph, prev = seen[key]
            if ph == 'shell-other':      # a bash that exec'd or a wrapper: re-read, its command may have changed
                ph2 = classify(cmdline(p))
                ph = ph2 if ph2 else ph
            d = ticks - prev
            seen[key] = (ph, ticks)
            if d > 0:
                cpu[ph] = cpu.get(ph, 0) + d
                if ph in ('python-other', 'shell-other', 'gls-sim', 'gls-compile'):
                    a = cmdline(p) or ['?']
                    py = [os.path.basename(x) for x in a[1:3] if x.endswith('.py')]
                    if ph == 'gls-compile' and os.path.basename(a[0]) == 'cc1':   # the compiled simulator's gcc (gensim.sh build)
                        n = 'cc1'
                    elif ph == 'gls-compile' and py:             # gen_sim.py code (python3 -I .../gen_sim.py)
                        n = py[0]
                    elif ph == 'gls-compile' and '-o' in a[:-1]:   # iverilog: name it by its output (run.vvp = the dump, run_baked.vvp = a draw)
                        n = os.path.basename(a[a.index('-o') + 1])
                    else:
                        n = os.path.basename(a[1]) if len(a) > 1 and not a[1].startswith('-') else os.path.basename(a[0])
                    who.setdefault(ph, {})[n] = who.get(ph, {}).get(n, 0) + d
                used[ph] = used.get(ph, 0) + d
            count[ph] = count.get(ph, 0) + 1
        for ph, n in count.items():
            if ph not in ('shell-other',):
                peak[ph] = max(peak.get(ph, 0), n)
        tot = sum(used.values())
        if tot > 0:
            for ph, d in used.items():
                wall[ph] = wall.get(ph, 0.0) + dt * d / tot
        else:
            wall['idle'] = wall.get('idle', 0.0) + dt
        # forget dead processes
        for key in [k for k in seen if k[0] not in alive]:
            del seen[key]
        if now - last_w > 300:
            write(False)
            last_w = now
        time.sleep(iv)
    write(True)


if __name__ == '__main__':
    main()
