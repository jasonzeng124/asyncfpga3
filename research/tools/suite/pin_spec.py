#!/usr/bin/env python3
"""pin_spec.py [--build SHA] [--npnr SHA16] [--write] SPEC... -- the BUILD / PIN lines of a board spec
(research/tools/suite/board_rebuild.sh's header: BUILD = the commit whose code built the route; PIN = the md5 of every
other input: the handshake MLIR the build read, SIZES, TRIMS, and the nextpnr's sha256).

Why (helper repro, 2026-12-23): 61 shipped routes stopped rebuilding to their sdf ("NOT the route judged") because the
rebuild ran the head's code: the rule's line scale (078d2d23c0) inside nextpnr's sizer, and three emission changes
(storeonly de379f3545, ifconv 72f125bf83, tree-port latch fcb428e871).  A spec that names its BUILD is rebuilt with that
commit's code; a spec whose input md5 is not its PIN is refused before anything is built.

BUILD, without --build: from the spec's first line, "(farm results NAME/TASK" or "(farm results PART/NAME_TASK", as the
commit line of results/NAME/status.txt on origin/claude/cluster (the farm task's checkout); anything else (a local part)
needs --build.  The MLIR md5 is the input board_rebuild.sh resolves at BUILD (MLIR=path: that path at BUILD, else this
checkout's; MLIR=-: BUILD's cloud/fixtures/frontend/K, else this checkout's build/frontend/K).  When the farm task's
log names the fixture md5 it read ("fixture md5 XXXXXXXX", flow v30 on), it must equal that, or nothing is written.
A part dir with its own copy of the task's output (unroll8: "(farm results local/u8b_t7)" or "farm/t7" ->
<spec dir>/../local/u8b_t7/task.txt, "flow v30 at SHA; fixture md5 M; nextpnr N") gives all three.
A part whose task placed its OWN fixture in build/frontend (MLIR=-; research/data/validation/vbuild.sh): for a spec
under research/data/PART/specs[/F]/, research/data/PART/fixtures/frontend[_F]/K/comp/handshake_transformed.mlir at BUILD
is tried last; when it is the input, --write sets MLIR to it.  --mlir PATH sets MLIR to PATH (read at BUILD).
--npnr: the route's nextpnr (sha256 first 16); default: the one the farm task's toolchain.txt / log names, else none
(no npnr pin).  Prints one line per spec; --write appends BUILD= / PIN= (replacing old ones) to the spec.
Exit 1 if any spec could not be pinned.
"""
import argparse, hashlib, os, re, subprocess, sys

R = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..'))
CL = 'origin/claude/cluster'


def git(*a, check=True):
    p = subprocess.run(['git', '-C', R] + list(a), stdout=subprocess.PIPE, stderr=subprocess.DEVNULL)
    if check and p.returncode:
        return None
    return p.stdout


def md8(b):
    return hashlib.md5(b).hexdigest()[:8]


def keys(path):
    d = {}
    lines = open(path).read().splitlines()
    for ln in lines:
        m = re.match(r'^([A-Z_]+)=(.*)$', ln)
        if m and m.group(1) not in d:
            d[m.group(1)] = m.group(2)
    return lines, d


def farm_source(first):
    """(NAME, TASK) of the farm task a spec's first line names, or None.  "(local rerun of NAME/TASK" counts as that
    task (its request's checkout: the rerun's own commit is not recorded -- a rebuild must confirm it)."""
    m = re.search(r'\((?:farm results|local rerun of) ([A-Za-z0-9_.-]+)/([A-Za-z0-9_.-]+?)[),: ]', first + ' ')
    if not m:
        return None
    a, b = m.group(1), m.group(2)
    if b.isdigit():
        return a, b
    m2 = re.match(r'^(.*)_(\d+)$', b)          # part_x2/val_build_s1_12 -> val_build_s1 task 12
    return (m2.group(1), m2.group(2)) if m2 else None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--build')
    ap.add_argument('--npnr')
    ap.add_argument('--mlir', help="set the spec's MLIR to this repo path (read at BUILD), e.g. a part's own fixture")
    ap.add_argument('--write', action='store_true')
    ap.add_argument('specs', nargs='+')
    a = ap.parse_args()
    bad = 0
    for sp in a.specs:
        lines, k = keys(sp)
        first = lines[0] if lines else ''
        why = []
        build, npnr, logmd5, src = a.build, a.npnr, None, 'given'
        fs = farm_source(first)
        lt = None   # a part dir's own copy of the task's output: <spec dir>/../{local,farm}/TASK/task.txt (unroll8's layout)
        m = re.search(r'\(farm results (local|farm)/([A-Za-z0-9_.-]+)\)', first)
        if m:
            fs = None
            p = os.path.join(os.path.dirname(os.path.abspath(sp)), '..', m.group(1), m.group(2), 'task.txt')
            lt = open(p, 'rb').read() if os.path.isfile(p) else None
            if lt is None:
                why.append('no %s' % os.path.relpath(p, R))
        if lt is not None:
            c = re.search(rb' at ([0-9a-f]{7,40})[;) ]', lt)
            if c and not build:
                build, src = c.group(1).decode(), 'task.txt of %s/%s' % (m.group(1), m.group(2))
            mm_ = re.search(rb'fixture md5 ([0-9a-f]{8})', lt)
            logmd5 = mm_.group(1).decode() if mm_ else None
            mm_ = re.search(rb'nextpnr ([0-9a-f]{16})\b', lt)
            npnr = npnr or (mm_.group(1).decode() if mm_ else None)
        if fs:
            st = git('show', '%s:results/%s/status.txt' % (CL, fs[0]))
            c = re.search(rb'^commit\s+([0-9a-f]{40})', st or b'', re.M)
            if c and not build:
                build, src = c.group(1).decode(), ('farm %s/%s' if 'farm results' in first else
                                                   'local rerun of %s/%s: its request\'s commit, CONFIRM BY A REBUILD') % fs
            elif not c and not build:
                why.append('no results/%s/status.txt on %s' % (fs[0], CL))
            for f in ('log.txt', 'task.txt', 'toolchain.txt', 'summary.txt'):
                t = git('show', '%s:results/%s/%s/%s' % (CL, fs[0], fs[1], f)) or b''
                m = re.search(rb'fixture md5 ([0-9a-f]{8})', t)
                if m and not logmd5:
                    logmd5 = m.group(1).decode()
                m = re.search(rb'(?:nextpnr |sha256 +)([0-9a-f]{16})\b', t)
                if m and not npnr:
                    npnr = m.group(1).decode()
        if not build:
            why.append('no BUILD (a local part: give --build)')
            print('%s: NOT PINNED (%s)' % (sp, '; '.join(why)))
            bad += 1
            continue
        full = git('rev-parse', '-q', '--verify', build + '^{commit}')
        if not full:
            print('%s: NOT PINNED (BUILD %s is not a commit here)' % (sp, build))
            bad += 1
            continue
        full = full.decode().strip()
        K, M = k.get('K', ''), (a.mlir or k.get('MLIR', '-'))
        if M and M != '-':
            cand = [('git', M), ('file', M)]
        else:
            cand = [('git', 'cloud/fixtures/frontend/%s/comp/handshake_transformed.mlir' % K),
                    ('file', 'build/frontend/%s/comp/handshake_transformed.mlir' % K)]
        # a part's own fixture (a part whose task placed it in build/frontend, e.g. research/data/validation/vbuild.sh):
        # research/data/PART/fixtures/frontend[_F]/K/comp/handshake_transformed.mlir for a spec under
        # research/data/PART/specs[/F]/ -- tried after the above, at BUILD; when it is the one, MLIR names it
        rel = os.path.relpath(os.path.abspath(sp), R).split(os.sep)
        if not a.mlir and (not M or M == '-') and len(rel) > 4 and rel[:2] == ['research', 'data'] and rel[3] == 'specs':
            sub = rel[4] if len(rel) > 5 else ''
            for fd in (['frontend_' + sub] if sub else []) + ['frontend']:
                cand.append(('git', '/'.join(['research', 'data', rel[2], 'fixtures', fd, K, 'comp',
                                              'handshake_transformed.mlir'])))
        mm, msrc = None, None
        for kind, p in cand:
            b = git('show', '%s:%s' % (full, p)) if kind == 'git' else (
                open(os.path.join(R, p), 'rb').read() if os.path.isfile(os.path.join(R, p)) else None)
            if b is None:
                continue
            if logmd5 and md8(b) != logmd5:
                continue
            mm, msrc = md8(b), '%s:%s' % (kind, p)
            break
        if not mm:
            print('%s: NOT PINNED (no input%s among %s)' % (sp, ' with the logged fixture md5 ' + logmd5 if logmd5 else '',
                                                           ' '.join('%s:%s' % c for c in cand)))
            bad += 1
            continue
        zs = md8(open(os.path.join(R, k['SIZES']), 'rb').read())
        tr = k.get('TRIMS', '-')
        ts = md8(open(os.path.join(R, tr), 'rb').read()) if tr and tr != '-' else '-'
        pin = 'mlir:%s sizes:%s trims:%s' % (mm, zs, ts) + (' npnr:%s' % npnr if npnr else '')
        print('%s: BUILD=%s (%s) PIN=%s (mlir from %s%s)' % (sp, full[:12], src, pin, msrc,
                                                            ', = the task log' if logmd5 else ''))
        if a.write:
            out = [ln for ln in lines if not re.match(r'^(BUILD|PIN)=', ln)]
            nm = a.mlir or (msrc[4:] if msrc.startswith('git:research/data/') and (not M or M == '-') else None)
            if nm:
                out = [('MLIR=' + nm) if ln.startswith('MLIR=') else ln for ln in out]
            out += ['BUILD=' + full, 'PIN=' + pin]
            open(sp + '.tmp', 'w').write('\n'.join(out) + '\n')
            os.replace(sp + '.tmp', sp)
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
