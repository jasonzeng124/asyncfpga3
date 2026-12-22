#!/usr/bin/env python3
"""index.py -- index every Dynamatic edge38.sh source: farm task dirs (any request whose task dirs hold edge.txt /
sweep_sorted.tsv of edge38.sh, plus the NO-RESULT starts of the wrapper requests) and the local run dirs committed in
the research tree.  Output: JSON list (one dict per source) on stdout / to a file.

usage: python3 -I index.py CLUSTER_RESULTS RESEARCH_DATA OUT.json
"""
import json, os, re, sys, glob

CL, RD, OUTF = sys.argv[1], sys.argv[2], sys.argv[3]

EDGE_COLS = ['kernel', 'seed', 'nextpnr_ps', 'sta_nextpnr_sdf_ps', 'sta_slowmax_ps', 'sta_meas_dyncorner_ps',
             'sta_meas_gls_ps', 'edge_ps', 'first_fail_ps', 'ratio', 'calls', 'nonmono', 'negctl', 'flipctl', 'runs',
             'sim_wall_s', 'cycles']


def rd(p):
    try:
        return open(p, errors='replace').read()
    except OSError:
        return None


def parse_edge(txt):
    if not txt:
        return None, None
    lines = [l for l in txt.splitlines() if l.strip()]
    row = None
    for l in reversed(lines):
        f = l.split('\t')
        if len(f) == 17:
            row = dict(zip(EDGE_COLS, f)); break
    lad = None
    for l in lines:
        m = re.search(r'ladder A: edge (\S+), first fail (\S+); final EDGE (\S+) ps, FIRST_FAIL (\S+) ps \(refinement converged: ([^)]*)\)', l)
        if m:
            lad = dict(eA=m.group(1), fA=m.group(2), E=m.group(3), FF=m.group(4), conv=m.group(5))
    return row, lad


def parse_sweep(p):
    rows = []
    t = rd(p)
    if t is None:
        return None
    for l in t.splitlines():
        f = l.split('\t')
        if len(f) < 3 or not f[0].strip():
            continue
        rows.append(f)
    return rows


def parse_log(txt):
    starts, exits, pre = [], [], 0
    if not txt:
        return dict(starts=[], exits=[], preempt=0, cpus=[])
    cpus = []
    for l in txt.splitlines():
        m = re.match(r'== (\S+) job (\S+) on \S+, (\d+) cpus', l)
        if m:
            starts.append(m.group(1)); cpus.append(int(m.group(3)))
        m = re.match(r'== (\S+) exit (\S+)', l)
        if m:
            exits.append((m.group(1), m.group(2)))
        if 'PREEMPTION' in l or 'DUE TO TIME LIMIT' in l:
            pre += 1
    return dict(starts=starts, exits=exits, preempt=pre, cpus=cpus, nlines=len(txt.splitlines()))


def kv(line, key):
    m = re.search(r'(?:^|\s)' + key + r'=(\S+)', line or '')
    return m.group(1) if m else None


srcs = []
# ---------------- farm
for st in sorted(glob.glob(os.path.join(CL, '*', 'status.txt'))):
    req = os.path.basename(os.path.dirname(st))
    stt = rd(st)
    commit = re.search(r'^commit\s+(\w+)', stt, re.M)
    for td in sorted(glob.glob(os.path.join(CL, req, '*'))):
        if not os.path.isdir(td):
            continue
        task = os.path.basename(td)
        has_sw = os.path.exists(os.path.join(td, 'sweep_sorted.tsv'))
        has_edge = os.path.exists(os.path.join(td, 'edge.txt'))
        tasktxt = rd(os.path.join(td, 'task.txt')) or ''
        rl = rd(os.path.join(td, 'result_line.txt')) or ''
        res = rd(os.path.join(td, 'result.txt')) or ''
        # Dynamatic edge38 sources: an edge.txt/sweep, or a Dynamatic wrapper start (dynedge38_/val_dyn_/smax_dyn)
        dyn_req = req.startswith(('dynedge38', 'val_dyn', 'smax_dyn'))
        if not (has_sw or has_edge) and not dyn_req:
            continue
        if not dyn_req:
            # other requests with an edge.txt: keep only edge38.sh's 17-col row
            row, _ = parse_edge(rd(os.path.join(td, 'edge.txt')))
            if row is None:
                continue
        row, lad = parse_edge(rd(os.path.join(td, 'edge.txt')))
        sw = parse_sweep(os.path.join(td, 'sweep_sorted.tsv'))
        lg = parse_log(rd(os.path.join(td, 'log.txt')))
        stline = (res.splitlines() or [''])[0]
        d = dict(src='farm:%s/%s' % (req, task), kind='farm', req=req, task=task,
                 commit=commit.group(1) if commit else None, tasktxt=tasktxt.strip(), result=stline.strip(),
                 result_line=rl.strip(), resume_txt=(rd(os.path.join(td, 'resume.txt')) or '').strip(),
                 status=kv(stline, 'status') or kv(rl, 'status'), edge=row, ladder=lad, sweep=sw, log=lg,
                 patch=('edge38_cache.patch applied' in tasktxt),
                 cache_txt=(rd(os.path.join(td, 'cache.txt')) or '').strip(),
                 cache_use=(rd(os.path.join(td, 'cache_use.txt')) or '').strip(),
                 route=(rd(os.path.join(td, 'route.txt')) or '').strip(),
                 sta_txt=(rd(os.path.join(td, 'sta.txt')) or '').strip()[-400:],
                 files=sorted(os.listdir(td)))
        srcs.append(d)

# ---------------- local (research tree)
for e in sorted(glob.glob(os.path.join(RD, '**', '*edge.txt'), recursive=True)):
    dd = os.path.dirname(e)
    base = os.path.basename(e)
    pre = base[:-len('edge.txt')]          # '' or 'wide_'
    row, lad = parse_edge(rd(e))
    if row is None:
        continue                            # not an edge38.sh row (e.g. dynsil/board's edge.sh)
    swp = os.path.join(dd, pre + 'sweep_sorted.tsv')
    if not os.path.exists(swp):
        swp = os.path.join(dd, pre + 'sweep.tsv')
    sw = parse_sweep(swp) if os.path.exists(swp) else None
    rel = os.path.relpath(dd, RD)
    lr = ''
    for f in ('local_result.txt', 'result_line.txt', pre + 'result.txt', 'result.txt'):
        t = rd(os.path.join(dd, f))
        if t and 'status=' in t:
            lr = t.strip().splitlines()[-1]; break
    d = dict(src='local:%s%s' % (rel, ('[' + pre.rstrip('_') + ']') if pre else ''), kind='local', path=rel, prefix=pre,
             tasktxt=(rd(os.path.join(dd, 'task.txt')) or '').strip(), result_line=lr,
             resume_txt=(rd(os.path.join(dd, 'resume.txt')) or rd(os.path.join(dd, 'local_resume.txt')) or '').strip(),
             status=kv(lr, 'status'), edge=row, ladder=lad, sweep=sw,
             log=parse_log(rd(os.path.join(dd, 'log.txt'))), patch=False,
             local_part=(rd(os.path.join(dd, 'local_part.txt')) or '').strip(),
             route=(rd(os.path.join(dd, 'route.txt')) or '').strip(), files=sorted(os.listdir(dd)),
             sweep_file=os.path.basename(swp))
    srcs.append(d)

json.dump(srcs, open(OUTF, 'w'))
print(len(srcs), 'sources;', sum(1 for s in srcs if s['kind'] == 'farm'), 'farm,', sum(1 for s in srcs if s['kind'] == 'local'), 'local;',
      sum(1 for s in srcs if s['sweep']), 'with sweep rows')
