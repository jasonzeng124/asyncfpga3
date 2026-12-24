#!/usr/bin/env python3
"""rcache.py -- the routed-file cache (owner 2026-12-22 22:05 UTC: "cache the routed files -- stop re-routing every
route in every farm task").  One packed file per route (scratch has a 1.0M file limit), named by the route's identity,
written by temp-file-and-rename (concurrent tasks are safe: the last complete file wins, a reader never sees a part).

An entry is a zstd-compressed tar whose FIRST member is MANIFEST.json (name, kind, the key's parts, who filled it, and
every other member's size and md5).  A reader checks the name it asked for against the manifest's, the member set
against the manifest's list, and every member's md5, before it writes a single file into place; any difference
refuses the WHOLE entry (exit 2, one line "rcache: REFUSED ...") and the caller rebuilds.  The caller then checks the
route itself exactly as a rebuild is checked (board_rebuild.sh: the spec's SDF and trimmed-fasm md5; dg_task.sh: the
reference's route.txt / sta.txt / gls provenance): an entry that passes this file's checks but not the route's is
refused there (`refuse`), rebuilt, and replaced.

Names (the key):
  ours  o_<K>_s<SEED>_<SDF>_<FASM>_<nextpnr 8>_<inputs 8>.rc   (key-ours SPEC)
        SDF / FASM: the md5s the spec names (FASM may be the placeholder 00000000: then the inputs digest -- md5 of the
        spec's SIZES / TRIMS / MLIR file contents, ENV and INPLACE -- is what tells two such routes apart);
        nextpnr: sha256 (16) of $TC's nextpnr-xilinx (the fingerprint every result line quotes).
  dyn   d_<K>_s<SEED>_<FORM>_<nextpnr 8>_<id 8>.rc          (key-dyn PART N)
        id: md5 of the staged export's manifest lines for K, the row's front / env, the reference's route identity
        (route.txt without its bit field, sta.txt, the gls provenance lines dg_task.sh compares) and the contents of
        the code that makes the build dir (research/tools/dyn38, research/tools/dynsil, cells/gls, gen/annot_gate.py).
The cache directory: $RCACHE_DIR, else $SHARED/rcache (one flat directory).  No other setting exists.

Commands (exit 0 ok; 2 refused / missing; 3 no key; 1 usage or I/O error):
  key-ours SPEC                      print the entry name for a board spec
  key-dyn PART N                     print the entry name for row N of research/data/speed/gen/suite/dyn/routes_dyn.tsv
  put NAME [--kind K] [--root DIR] [--meta k=v]... ARC=PATH...
                                     pack PATH (a file, or a directory when ARC ends in /) as ARC; replaces NAME
  get NAME [--relocate DIR] PREFIX=DEST...
                                     check NAME, then extract the members under PREFIX into DEST (PREFIX ending in / maps
                                     a tree; else one member to the file DEST); --relocate: replace the filler's --root
                                     string by DIR in the extracted text files (after the md5 check)
  addbin NAME BINDIR                 add the compiled simulators of a gensim.sh cache dir (BINDIR/<hash16>_<key12>/gensim)
                                     to NAME as gensim/<dir>/gensim (at most MAXBIN, newest kept); NAME must exist
  getbin NAME BINDIR                 extract NAME's gensim/ members into BINDIR (gensim.sh's layout)
  addfile NAME ARC=PATH...           add / replace single members (Dynamatic's binary)
  check NAME|FILE                    verify every member; print the manifest summary
  refuse NAME WHY                    move a refused entry aside (NAME.rc.refused.<epoch>, kept 2 days for the record)
  ls                                 one line per entry: name, MB, members, binaries, filled
  current LIST                       the entry names LIST names (research/data/rcache/current.txt's format)
  prune LIST [--apply]               delete every entry LIST does not name (dry run without --apply), stale temp files
                                     (> 6 h) and refused entries (> 2 days)
"""
import fnmatch, glob, hashlib, io, json, os, re, socket, subprocess, sys, tarfile, time

FORMAT = 1
MAXBIN = 24
ZSTD = ['zstd', '-q', '-T1', '-6']
R = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..'))


def die(msg, rc=1):
    print('rcache: ' + msg)
    sys.exit(rc)


def cdir():
    d = os.environ.get('RCACHE_DIR') or (os.path.join(os.environ['SHARED'], 'rcache') if os.environ.get('SHARED') else '')
    if not d:
        die('no cache directory (neither RCACHE_DIR nor SHARED is set)', 2)
    os.makedirs(d, exist_ok=True)
    return d


def epath(name):
    if '/' in name:
        return name
    return os.path.join(cdir(), name if name.endswith('.rc') else name + '.rc')


def md5b(b):
    return hashlib.md5(b).hexdigest()


def md5f(p):
    h = hashlib.md5()
    with open(p, 'rb') as f:
        for c in iter(lambda: f.read(1 << 20), b''):
            h.update(c)
    return h.hexdigest()


def npfp(tc=None):
    tc = tc or os.environ.get('TC') or os.path.expanduser('~/dev2/lib/fpgatoolchain')
    p = os.path.join(tc, 'openxc7', 'bin', 'nextpnr-xilinx')
    h = hashlib.sha256()
    with open(p, 'rb') as f:
        for c in iter(lambda: f.read(1 << 20), b''):
            h.update(c)
    return h.hexdigest()[:16]


def git(*a):
    try:
        return subprocess.run(['git', '-C', R] + list(a), capture_output=True, text=True, timeout=60).stdout.strip()
    except Exception:
        return ''


# ---------------------------------------------------------------- keys
def spec_kv(spec):
    kv = {}
    for l in open(spec):
        m = re.match(r'^([A-Z_]+)=(.*)$', l.rstrip('\n'))
        if m and m.group(1) not in kv:
            kv[m.group(1)] = m.group(2)
    return kv


def key_ours(spec, np_=None):
    kv = spec_kv(spec)
    for k in ('K', 'SEED', 'SIZES', 'SDF', 'FASM'):
        if not kv.get(k):
            die('no key: %s lacks %s' % (spec, k), 3)
    if not re.fullmatch(r'[0-9a-f]{8}', kv['SDF']) or not re.fullmatch(r'[0-9a-f]{8}', kv['FASM']):
        die('no key: %s names SDF %s FASM %s' % (spec, kv['SDF'], kv['FASM']), 3)
    parts = []
    for k in ('SIZES', 'TRIMS', 'MLIR'):
        v = kv.get(k, '-') or '-'
        if v == '-':
            parts.append('%s -' % k)
        else:
            p = v if os.path.isabs(v) else os.path.join(R, v)
            if not os.path.isfile(p):
                die('no key: %s names %s=%s, not a file here' % (spec, k, v), 3)
            parts.append('%s %s' % (k, md5f(p)))
    parts.append('ENV ' + kv.get('ENV', ''))
    parts.append('INPLACE ' + kv.get('INPLACE', ''))
    inp = md5b('\n'.join(parts).encode())
    n = np_ or npfp()
    name = 'o_%s_s%s_%s_%s_%s_%s' % (kv['K'], kv['SEED'], kv['SDF'], kv['FASM'], n[:8], inp[:8])
    return name, {'kind': 'ours', 'K': kv['K'], 'SEED': kv['SEED'], 'SDF': kv['SDF'], 'FASM': kv['FASM'],
                  'nextpnr': n, 'inputs': inp, 'input_parts': parts}


def ref_sections(ref):
    sec, cur = {}, None
    for l in open(ref, errors='replace'):
        l = l.rstrip('\n')
        if l.startswith('=== '):
            cur = l[4:]
            sec[cur] = []
        elif cur is not None:
            sec[cur].append(l)
    return sec


DYN_TOOLS = ('research/tools/dyn38', 'research/tools/dynsil', 'cells/gls', 'research/data/speed/gen/annot_gate.py')


def dyn_tools():
    """md5 of the contents of the code that makes a Dynamatic build dir besides yosys / nextpnr (build38.sh, gls38.sh and
    what they call): unlike our entries, the dir holds that code's products (the netlist decoded from the bits, the
    baked delays, the annotation gate), so a change there is a different entry"""
    h = hashlib.md5()
    for t in DYN_TOOLS:
        p = os.path.join(R, t)
        fs = [p] if os.path.isfile(p) else sorted(os.path.join(d, f) for d, ds, fl in os.walk(p) for f in fl
                                                   if '__pycache__' not in d and not f.endswith('.pyc'))
        for f in fs:
            h.update(os.path.relpath(f, R).encode() + b'\0')
            with open(f, 'rb') as fh:
                h.update(hashlib.md5(fh.read()).digest())
    return h.hexdigest()


def key_dyn(part, n, np_=None):
    DY = os.path.join(R, 'research/data/speed/gen/suite/dyn')
    row = None
    for l in open(os.path.join(DY, 'routes_dyn.tsv')):
        if l.startswith('#'):
            continue
        f = l.rstrip('\n').split('\t')
        if len(f) >= 8 and f[0] == str(n) and f[1] == part:
            row = f
            break
    if row is None:
        die('no key: no row %s of part %s in routes_dyn.tsv' % (n, part), 3)
    _, _, K, S, F, FR, MF, ENV = row[:8]
    ref = os.path.join(DY, 'ref', '%s_s%s_%s.ref' % (K, S, F))
    if not os.path.isfile(ref):
        die('no key: no reference %s' % ref, 3)
    sec = ref_sections(ref)
    mfp = MF if os.path.isabs(MF) else os.path.join(R, MF)
    if not os.path.isfile(mfp):
        die('no key: no manifest %s' % MF, 3)
    ml = [l.rstrip('\n') for l in open(mfp) if (' ./%s/' % K) in l]
    if not ml:
        die('no key: %s has no lines for %s' % (MF, K), 3)
    route = [re.sub(r'; bit [0-9a-f]{8}$', '', l) for l in sec.get('route.txt', [])]
    prov = [l for l in sec.get('gls_provenance.txt', []) if re.match(r'^(names|netlist|delays|memories|annotate): ', l)]
    res = sec.get('result.txt', [''])
    stav = ' '.join(re.findall(r'\b(?:nextpnr_ps|sta_meas_ps|sta_gls_ps)=\S+', ' '.join(res)))
    if not route and not sec.get('sta.txt') and not stav:
        die('no key: the reference %s names no route (no route.txt, sta.txt or STA values)' % ref, 3)
    blob = '\n'.join(['FRONT ' + FR, 'ENV ' + ENV, 'MANIFEST'] + sorted(ml) + ['ROUTE'] + route + ['STA'] +
                     sec.get('sta.txt', []) + ['PROV'] + prov + ['STAV ' + stav, 'TOOLS ' + dyn_tools()])
    rid = md5b(blob.encode())
    n_ = np_ or npfp()
    name = 'd_%s_s%s_%s_%s_%s' % (K, S, F, n_[:8], rid[:8])
    return name, {'kind': 'dyn', 'K': K, 'SEED': S, 'FORM': F, 'front': FR, 'env': ENV, 'nextpnr': n_, 'route_id': rid,
                  'tools': dyn_tools()}


# ---------------------------------------------------------------- pack / unpack
def walk(arc, path):
    """(arcname, filesystem path) pairs for ARC=PATH"""
    if arc.endswith('/'):
        if not os.path.isdir(path):
            die('put: %s is not a directory' % path)
        out = []
        for d, ds, fs in os.walk(path):
            ds.sort()
            for f in sorted(fs):
                p = os.path.join(d, f)
                if os.path.isfile(p) and not os.path.islink(p):
                    out.append((arc + os.path.relpath(p, path), p))
        return out
    if not os.path.isfile(path):
        die('put: %s is not a file' % path)
    return [(arc, path)]


def write_entry(name, man, members):
    """members: list of (arcname, bytes or filesystem path, mode, mtime).  Writes NAME by temp file + rename."""
    dst = epath(name)
    tmp = '%s.tmp.%s.%d' % (dst, socket.gethostname(), os.getpid())
    ml = []
    for arc, src, mode, mt in members:
        if isinstance(src, bytes):
            ml.append({'path': arc, 'size': len(src), 'md5': md5b(src), 'mode': mode, 'mtime': mt})
        else:
            ml.append({'path': arc, 'size': os.path.getsize(src), 'md5': md5f(src), 'mode': mode, 'mtime': mt})
    man = dict(man)
    man['format'] = FORMAT
    man['name'] = os.path.basename(dst)[:-3]
    man['members'] = ml
    mb = json.dumps(man, indent=1, sort_keys=True).encode()
    try:
        with open(tmp, 'wb') as out:
            z = subprocess.Popen(ZSTD + ['-c'], stdin=subprocess.PIPE, stdout=out)
            with tarfile.open(fileobj=z.stdin, mode='w|', format=tarfile.PAX_FORMAT) as t:
                ti = tarfile.TarInfo('MANIFEST.json')
                ti.size = len(mb)
                ti.mtime = int(time.time())
                t.addfile(ti, io.BytesIO(mb))
                for (arc, src, mode, mt), m in zip(members, ml):
                    ti = tarfile.TarInfo(arc)
                    ti.size = m['size']
                    ti.mode = mode
                    ti.mtime = int(mt)
                    if isinstance(src, bytes):
                        t.addfile(ti, io.BytesIO(src))
                    else:
                        with open(src, 'rb') as f:
                            t.addfile(ti, f)
            z.stdin.close()
            if z.wait() != 0:
                raise IOError('zstd exit %d' % z.returncode)
            out.flush()
            os.fsync(out.fileno())
        # the members must still be what the manifest says (a file changed while it was packed: refuse to publish)
        chk = read_entry(tmp, want=man['name'], extract=None)
        if chk is not True:
            raise IOError('the packed file does not check: %s' % chk)
        os.replace(tmp, dst)
    except BaseException:
        try:
            os.unlink(tmp)
        except OSError:
            pass
        raise
    return dst, sum(m['size'] for m in ml), os.path.getsize(dst)


def read_entry(path, want=None, extract=None, keep=None):
    """Check every member of the entry at PATH.  extract(arc, data, ti) is called for each member after its md5 is
    checked; keep(arc) -> True to also return the data (dict).  Returns True (or the dict) when the whole entry checks,
    else a string saying why not."""
    try:
        f = open(path, 'rb')
    except OSError as e:
        return 'missing (%s)' % e.strerror
    kept = {}
    with f:
        z = subprocess.Popen(['zstd', '-q', '-d', '-c'], stdin=f, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL)
        try:
            with tarfile.open(fileobj=z.stdout, mode='r|') as t:
                man, seen, idx = None, [], {}
                for ti in t:
                    if not ti.isfile():
                        return 'member %s is not a regular file' % ti.name
                    data = t.extractfile(ti).read()
                    if man is None:
                        if ti.name != 'MANIFEST.json':
                            return 'first member is %s, not MANIFEST.json' % ti.name
                        man = json.loads(data)
                        if man.get('format') != FORMAT:
                            return 'format %s, not %s' % (man.get('format'), FORMAT)
                        if want and man.get('name') != want:
                            return 'manifest names %s, not %s' % (man.get('name'), want)
                        idx = {m['path']: m for m in man['members']}
                        kept['MANIFEST.json'] = man
                        continue
                    m = idx.get(ti.name)
                    if m is None:
                        return 'member %s is not in the manifest' % ti.name
                    if ti.name in seen:
                        return 'member %s twice' % ti.name
                    seen.append(ti.name)
                    if len(data) != m['size'] or md5b(data) != m['md5']:
                        return 'member %s md5 %s (%d bytes), the manifest says %s (%d bytes)' % (
                            ti.name, md5b(data), len(data), m['md5'], m['size'])
                    if extract:
                        extract(ti.name, data, m)
                    if keep and keep(ti.name):
                        kept[ti.name] = data
                if man is None:
                    return 'empty or not an entry'
                miss = sorted(set(idx) - set(seen))
                if miss:
                    return '%d member(s) missing, e.g. %s' % (len(miss), miss[0])
            while z.stdout.read(1 << 20):   # the rest of the stream (tar's end blocks): zstd must end by itself
                pass
        except (tarfile.TarError, ValueError, json.JSONDecodeError, EOFError, OSError, KeyError) as e:
            return 'unreadable (%s: %s)' % (type(e).__name__, e)
        finally:
            z.stdout.close()
            z.wait()
        if z.returncode != 0:
            return 'zstd exit %d (truncated or corrupt)' % z.returncode
    return kept if keep else True


def filler():
    return {'host': socket.gethostname(), 'time': time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime()),
            'commit': git('rev-parse', '--short=10', 'HEAD'),
            'build_inputs': {p: git('rev-parse', 'HEAD:' + p) for p in
                             ('bdc', 'cells/rtl', 'cells/hw', 'research/tools/fifteen', 'research/tools/dyn38',
                              'research/tools/suite/board_rebuild.sh', 'research/tools/auto/trim_lines.py',
                              'research/tools/inplace')},
            'task': os.environ.get('RQ', '') + ' ' + os.environ.get('TASK', '')}


# ---------------------------------------------------------------- commands
def cmd_put(a):
    name, kind, root, meta, maps = a[0], '', '', {}, []
    i = 1
    while i < len(a):
        if a[i] == '--kind':
            kind = a[i + 1]; i += 2
        elif a[i] == '--root':
            root = a[i + 1]; i += 2
        elif a[i] == '--meta':
            k, _, v = a[i + 1].partition('='); meta[k] = v; i += 2
        else:
            maps.append(a[i]); i += 1
    members = []
    for m in maps:
        arc, _, p = m.partition('=')
        for ar, fp in walk(arc, p):
            st = os.stat(fp)
            members.append((ar, fp, st.st_mode & 0o777, st.st_mtime))
    if not members:
        die('put: nothing to pack')
    man = {'kind': kind, 'meta': meta, 'filler': filler(), 'root': root}
    t0 = time.time()
    dst, raw, packed = write_entry(name, man, members)
    print('rcache: filled %s (%d members, %.1f MB -> %.1f MB, %.1f s)' % (
        os.path.basename(dst), len(members), raw / 1e6, packed / 1e6, time.time() - t0))


def safe_dest(dest, rel):
    p = os.path.normpath(os.path.join(dest, rel))
    if not (p == os.path.normpath(dest) or p.startswith(os.path.normpath(dest) + os.sep)):
        raise ValueError('member path %s leaves %s' % (rel, dest))
    return p


def cmd_get(a):
    name, reloc, maps = a[0], None, []
    i = 1
    while i < len(a):
        if a[i] == '--relocate':
            reloc = a[i + 1]; i += 2
        else:
            maps.append(a[i].partition('=')[::2]); i += 1
    path = epath(name)
    if not os.path.exists(path):
        die('miss %s' % os.path.basename(path), 2)
    st0 = os.stat(path)
    staged = []   # (tmp, final, data-mode)

    def target(arc):
        for pre, dest in maps:
            if pre.endswith('/') and arc.startswith(pre):
                return safe_dest(dest, arc[len(pre):])
            if arc == pre:
                return dest
        return None

    def ex(arc, data, m):
        d = target(arc)
        if d is None:
            return
        os.makedirs(os.path.dirname(d) or '.', exist_ok=True)
        tmp = d + '.rctmp%d' % os.getpid()
        with open(tmp, 'wb') as f:
            f.write(data)
        os.chmod(tmp, m.get('mode', 0o644) or 0o644)
        staged.append((tmp, d))

    t0 = time.time()
    r = read_entry(path, want=os.path.basename(path)[:-3], extract=ex, keep=lambda n: False)
    if r is not True and not isinstance(r, dict):
        for tmp, _ in staged:
            try:
                os.unlink(tmp)
            except OSError:
                pass
        die('REFUSED %s: %s' % (os.path.basename(path), r), 2)
    man = r['MANIFEST.json'] if isinstance(r, dict) else {}
    nrel = 0
    root = man.get('root') or ''
    for tmp, d in staged:
        if reloc and root and reloc != root:
            b = open(tmp, 'rb').read()
            if root.encode() in b and b'\0' not in b[:65536]:
                open(tmp, 'wb').write(b.replace(root.encode(), reloc.encode()))
                nrel += 1
        os.replace(tmp, d)
    fl = man.get('filler', {})
    print('rcache: hit %s (%d file(s) placed%s; filled %s at %s by %s; %.1f s)' % (
        os.path.basename(path), len(staged), (', %d relocated %s -> %s' % (nrel, root, reloc)) if nrel else '',
        fl.get('time', '?'), fl.get('commit', '?'), fl.get('host', '?'), time.time() - t0))
    bi = fl.get('build_inputs') or {}
    if bi:
        here = {p: git('rev-parse', 'HEAD:' + p) for p in bi}
        diff = [p for p in bi if bi[p] != here.get(p)]
        print('rcache: build inputs %s' % ('same as the filler\'s' if not diff else
                                           'DIFFER from the filler\'s in ' + ' '.join(diff) +
                                           ' (the route is the spec\'s by its md5 checks, not by this checkout)'))
    if os.stat(path).st_ino != st0.st_ino:
        print('rcache: note: the entry was replaced while it was read (a concurrent fill); the copy read checked')


def load_all(path, want):
    data = {}
    r = read_entry(path, want=want, keep=lambda n: True)
    if not isinstance(r, dict):
        return None, r
    return r, None


def rewrite(name, add, drop=lambda arc: False, note=''):
    """NAME's members (checked) minus drop(), plus add [(arc, bytes, mode, mtime)], written back by temp + rename."""
    path = epath(name)
    r, why = load_all(path, os.path.basename(path)[:-3])
    if r is None:
        die('REFUSED %s: %s (nothing added)' % (os.path.basename(path), why), 2)
    man = r.pop('MANIFEST.json')
    meta = {m['path']: m for m in man['members']}
    names = {a for a, _, _, _ in add}
    members = [(arc, data, meta[arc].get('mode', 0o644), meta[arc].get('mtime', 0)) for arc, data in r.items()
               if arc not in names and not drop(arc)]
    members += add
    man = {k: v for k, v in man.items() if k not in ('members', 'name', 'format')}
    man.setdefault('history', []).append('%s %s' % (time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime()), note))
    return write_entry(name, man, members)


def cmd_addbin(a):
    name, bd = a[0], a[1]
    path = epath(name)
    if not os.path.exists(path):
        die('addbin: no entry %s (the route was not filled: nothing added)' % os.path.basename(path), 2)
    cur = read_names(path)
    new = []
    for d in sorted(glob.glob(os.path.join(bd, '*', 'gensim'))):
        k = os.path.basename(os.path.dirname(d))
        if not re.fullmatch(r'[0-9a-f]{16}_[0-9a-f]{12}', k):
            continue
        arc = 'gensim/%s/gensim' % k
        if arc in cur:
            continue
        new.append((arc, open(d, 'rb').read(), 0o755, time.time()))
    if not new:
        print('rcache: addbin %s: nothing new (%d binaries in the entry)' % (os.path.basename(path), len(
            [c for c in cur if c.startswith('gensim/')])))
        return
    old = sorted([(cur[c].get('mtime', 0), c) for c in cur if c.startswith('gensim/')])
    over = len(old) + len(new) - MAXBIN
    drop = set(c for _, c in old[:max(0, over)])
    dst, raw, packed = rewrite(name, new, drop=lambda arc: arc in drop,
                               note='addbin %s' % ' '.join(x[0].split('/')[1] for x in new))
    print('rcache: addbin %s: +%d binar%s, -%d (%.1f MB packed)' % (os.path.basename(dst), len(new),
                                                                   'y' if len(new) == 1 else 'ies', len(drop),
                                                                   packed / 1e6))


def read_names(path):
    """the manifest's members (from the first member only: cheap)"""
    with open(path, 'rb') as f:
        z = subprocess.Popen(['zstd', '-q', '-d', '-c'], stdin=f, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL)
        try:
            with tarfile.open(fileobj=z.stdout, mode='r|') as t:
                for ti in t:
                    man = json.loads(t.extractfile(ti).read())
                    return {m['path']: m for m in man['members']}
        finally:
            z.stdout.close()
            z.kill()
            z.wait()
    return {}


def cmd_getbin(a):
    name, bd = a[0], a[1]
    path = epath(name)
    if not os.path.exists(path):
        die('miss %s' % os.path.basename(path), 2)
    cmd_get([name, 'gensim/=' + bd])


def cmd_addfile(a):
    name = a[0]
    add = []
    for m in a[1:]:
        arc, _, p = m.partition('=')
        add.append((arc, open(p, 'rb').read(), os.stat(p).st_mode & 0o777, time.time()))
    dst, raw, packed = rewrite(name, add, note='addfile ' + ' '.join(x[0] for x in add))
    print('rcache: addfile %s: %s (%.1f MB packed)' % (os.path.basename(dst), ' '.join(x[0] for x in add), packed / 1e6))


def cmd_check(a):
    path = epath(a[0])
    r = read_entry(path, keep=lambda n: False)
    if r is True or isinstance(r, dict):
        man = r['MANIFEST.json'] if isinstance(r, dict) else {}
        ms = man.get('members', [])
        print('rcache: OK %s kind=%s members=%d raw=%.1fMB packed=%.1fMB binaries=%d filled=%s' % (
            os.path.basename(path), man.get('kind'), len(ms), sum(m['size'] for m in ms) / 1e6,
            os.path.getsize(path) / 1e6, len([m for m in ms if m['path'].startswith('gensim/')]),
            man.get('filler', {}).get('time')))
        return
    die('REFUSED %s: %s' % (os.path.basename(path), r), 2)


def cmd_refuse(a):
    path = epath(a[0])
    why = ' '.join(a[1:])
    if os.path.exists(path):
        dst = '%s.refused.%d' % (path, int(time.time()))
        try:
            os.replace(path, dst)
            with open(dst + '.why', 'w') as f:
                f.write(why + '\n')
        except OSError:
            pass
    print('rcache: refused %s: %s' % (os.path.basename(path), why))


def cmd_ls(a):
    d = cdir()
    tot = 0
    for p in sorted(glob.glob(os.path.join(d, '*.rc'))):
        sz = os.path.getsize(p)
        tot += sz
        try:
            ms = read_names(p)
        except Exception:
            ms = {}
        print('%s\t%.2f\t%d\t%d\t%s' % (os.path.basename(p)[:-3], sz / 1e6, len(ms),
                                        len([m for m in ms if m.startswith('gensim/')]),
                                        time.strftime('%Y-%m-%dT%H:%MZ', time.gmtime(os.path.getmtime(p)))))
    print('# total %.1f MB in %d entries (%s)' % (tot / 1e6, len(glob.glob(os.path.join(d, '*.rc'))), d))


def current(lst):
    """LIST lines: 'ours NEXTPNR16 GLOB...' (board spec files, repo paths), 'ours-tsv NEXTPNR16 FILE COLUMN' (the spec
    paths in a column of a tab-separated list), 'dyn NEXTPNR16 PART N,N...|all' (rows of routes_dyn.tsv), '#' comments"""
    names = []
    for l in open(lst):
        f = l.split('#')[0].split()
        if not f:
            continue
        if f[0] == 'ours':
            for g in f[2:]:
                for s in sorted(glob.glob(os.path.join(R, g))):
                    try:
                        names.append(key_ours(s, f[1])[0])
                    except SystemExit:
                        print('# no key: %s' % s, file=sys.stderr)
        elif f[0] == 'ours-tsv':   # ours-tsv NEXTPNR16 FILE COLUMN: the spec paths in COLUMN (1-based) of a tab-separated list
            col = int(f[3]) - 1
            for x in open(os.path.join(R, f[2])):
                if x.startswith('#'):
                    continue
                c = x.rstrip('\n').split('\t')
                if len(c) > col and c[col].endswith('.spec'):
                    s = os.path.join(R, c[col])
                    try:
                        names.append(key_ours(s, f[1])[0])
                    except SystemExit:
                        print('# no key: %s' % c[col], file=sys.stderr)
        elif f[0] == 'dyn':
            DY = os.path.join(R, 'research/data/speed/gen/suite/dyn/routes_dyn.tsv')
            rows = [x.split('\t')[:2] for x in open(DY) if not x.startswith('#')]
            for n, p in rows:
                if p == f[2] and (f[3] == 'all' or n in f[3].split(',')):
                    try:
                        names.append(key_dyn(p, n, f[1])[0])
                    except SystemExit:
                        print('# no key: dyn %s %s' % (p, n), file=sys.stderr)
        else:
            die('current: line %r' % l.strip())
    return sorted(set(names))


def cmd_prune(a):
    keep = set(current(a[0]))
    apply_ = '--apply' in a
    d = cdir()
    now = time.time()
    gone = kept = 0
    freed = 0
    for p in sorted(os.listdir(d)):
        fp = os.path.join(d, p)
        age = now - os.path.getmtime(fp)
        why = None
        if p.endswith('.rc'):
            if p[:-3] in keep:
                kept += 1
                continue
            why = 'not named by %s' % a[0]
        elif '.rc.tmp.' in p:
            if age > 6 * 3600:
                why = 'stale temp file (%.1f h)' % (age / 3600)
        elif '.rc.refused.' in p:
            if age > 2 * 86400:
                why = 'refused %.1f days ago' % (age / 86400)
        if why:
            gone += 1
            freed += os.path.getsize(fp)
            print('%s %s: %s' % ('DELETE' if apply_ else 'would delete', p, why))
            if apply_:
                os.unlink(fp)
    print('# prune: %d entr%s named and kept, %d file(s) %s (%.1f MB)%s' % (
        kept, 'y' if kept == 1 else 'ies', gone, 'deleted' if apply_ else 'to delete', freed / 1e6,
        '' if apply_ else ' -- dry run, --apply deletes'))


def main():
    if len(sys.argv) < 2:
        print(__doc__); sys.exit(1)
    c, a = sys.argv[1], sys.argv[2:]
    if c == 'key-ours':
        print(key_ours(a[0])[0])
    elif c == 'key-dyn':
        print(key_dyn(a[0], a[1])[0])
    elif c == 'key-json':
        print(json.dumps((key_ours(a[0]) if len(a) == 1 else key_dyn(a[0], a[1]))[1], indent=1))
    elif c == 'put':
        cmd_put(a)
    elif c == 'get':
        cmd_get(a)
    elif c == 'addbin':
        cmd_addbin(a)
    elif c == 'getbin':
        cmd_getbin(a)
    elif c == 'addfile':
        cmd_addfile(a)
    elif c == 'check':
        cmd_check(a)
    elif c == 'refuse':
        cmd_refuse(a)
    elif c == 'ls':
        cmd_ls(a)
    elif c == 'current':
        print('\n'.join(current(a[0])))
    elif c == 'prune':
        cmd_prune(a)
    else:
        print(__doc__); sys.exit(1)


if __name__ == '__main__':
    main()
