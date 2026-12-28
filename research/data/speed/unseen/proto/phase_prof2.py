#!/usr/bin/env python3
"""phase_prof2.py ROOT_PID OUT [INTERVAL_S] -- PROTOTYPE (/tmp/bot/speed/unseen/proto; not in the tree): phase_prof.py
plus a 'reaped_s' column: each sampled process's cutime+cstime growth, less what the samples already charged for the
children it reaped, is charged to ITS phase (a corner_audit.py fork-per-run child that lives < 1 interval is then 'rule',
not 'unseen'). The 'unseen_cpu_s' line keeps its old meaning; a second line gives what is left after 'reaped_s'.

phase_prof.py ROOT_PID OUT [INTERVAL_S] -- where a farm task's time goes, by phase.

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
    ('gls-compile',    re.compile(r'(^|/)(iverilog|ivl|ivlpp)\b')),
    ('gls-sim',        re.compile(r'(^|/)vvp\b')),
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
    seen = {}          # (pid, starttime) -> [phase, last cpu ticks, cticks at first sight, last cticks, ppid]
    cpu, wall, peak, who = {}, {}, {}, {}
    reaped, rwho, pending = {}, {}, {}   # phase -> ticks reaped by a sampled parent, unseen by the samples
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
            # FIX (prototype): only processes still alive now. One that ended after the last sample has been reaped,
            # so its CPU is in the root's cutime already; phase_prof.py adds it a second time (the whole CPU of the
            # last long process, e.g. +22 s of 122 s on a corner_audit replay ending just before the profiler stops)
            live = 0
            for (pid_, st_), v in seen.items():
                s_ = stat(pid_)
                if s_ is not None and s_[3] == st_:
                    live += v[1]
            unseen = (rs[2] - root_child0 + live) / CLK - tot_cpu
        el = time.time() - t0
        rows = sorted(set(cpu) | set(wall), key=lambda k: -wall.get(k, 0))
        tmp = outp + '.tmp'
        with open(tmp, 'w') as f:
            f.write(f'# phase_prof: root {root}, interval {iv:g} s, elapsed {el:.0f} s ({el/60:.1f} min), '
                    f'{"final" if final else "partial"}\n')
            f.write('phase          wall_s  wall_%   cpu_s  peak reaped_s\n')
            rows = sorted(set(cpu) | set(wall) | set(reaped), key=lambda k: -wall.get(k, 0))
            for k in rows:
                w = wall.get(k, 0.0)
                f.write(f'{k:<13} {w:7.0f} {100*w/max(el,1e-9):6.1f}% {cpu.get(k,0)/CLK:7.0f} {peak.get(k,0):5d} '
                        f'{reaped.get(k,0)/CLK:8.0f}\n')
            f.write(f'{"total":<13} {el:7.0f} {100.0:6.1f}% {tot_cpu:7.0f}       {sum(reaped.values())/CLK:8.0f}\n')
            top = sorted(((n, c) for ph, d in rwho.items() for n, c in d.items()), key=lambda x: -x[1])[:6]
            if top:
                f.write('# reaped top (parent): ' + ', '.join(f'{n} {c/CLK:.0f}s' for n, c in top) + '\n')
            for k in ('python-other', 'shell-other', 'gls-sim', 'gls-compile'):
                top = sorted(who.get(k, {}).items(), key=lambda x: -x[1])[:6]
                if top:
                    f.write(f'# {k} top: ' + ', '.join(f'{n} {c/CLK:.0f}s' for n, c in top) + '\n')
            if unseen is not None:
                f.write(f'unseen_cpu_s {unseen:.0f} (processes shorter than one interval; reaped-children CPU '
                        f'of the root minus everything sampled)\n')
                f.write(f'unseen_after_reaped_s {unseen - sum(reaped.values())/CLK:.0f} (the part no sampled parent '
                        f'reaped: children of processes that ended between samples)\n')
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
        live_keys = {(p, info[p][3]) for p in pids if p != root and p != me}
        for key in [k for k in seen if k not in live_keys]:     # ended since the last sample: its parent reaped it
            ph_, tk_, ct0_, ct_, pp_ = seen.pop(key)
            if pp_ in info:
                pk = (pp_, info[pp_][3])
                pending[pk] = pending.get(pk, 0) + tk_ + (ct_ - ct0_)
        for p in pids:
            if p == root or p == me:
                continue
            ppid, ticks, cticks, st = info[p]
            key = (p, st)
            alive.add(p)
            if key not in seen:
                ph = classify(cmdline(p))
                seen[key] = [ph, 0, cticks, cticks, ppid]   # CPU before the first sight is charged too
            ph, prev, ct0, ctp, _ = seen[key]
            if ph == 'shell-other':      # a bash that exec'd or a wrapper: re-read, its command may have changed
                ph2 = classify(cmdline(p))
                ph = ph2 if ph2 else ph
            d = ticks - prev
            r = (cticks - ctp) - pending.pop(key, 0)      # reaped children's CPU the samples did not charge
            seen[key] = [ph, ticks, ct0, cticks, ppid]
            if r:
                reaped[ph] = reaped.get(ph, 0) + r
                a = cmdline(p) or ['?']
                n = os.path.basename(a[1]) if len(a) > 1 and not a[1].startswith('-') else os.path.basename(a[0])
                rwho.setdefault(ph, {})[n] = rwho.get(ph, {}).get(n, 0) + r
                if r > 0:
                    used[ph] = used.get(ph, 0) + r
            if d > 0:
                cpu[ph] = cpu.get(ph, 0) + d
                if ph in ('python-other', 'shell-other', 'gls-sim', 'gls-compile'):
                    a = cmdline(p) or ['?']
                    if ph == 'gls-compile' and '-o' in a[:-1]:   # iverilog: name it by its output (run.vvp = the dump, run_baked.vvp = a draw)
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
        for k in [k for k in pending if k not in seen]:          # a parent that ended too: its share stays unseen
            del pending[k]
        if now - last_w > 300:
            write(False)
            last_w = now
        time.sleep(iv)
    write(True)


if __name__ == '__main__':
    main()
