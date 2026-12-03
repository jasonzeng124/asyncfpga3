#!/usr/bin/env python3
# mk_v18.py SHA16 HEADERFILE: research/cluster/requests/suite13t_s5a_v18_{1a..4b}.sh from the v17ip parts
import sys, re
sha, hdrf = sys.argv[1], sys.argv[2]
hdr = open(hdrf).read().rstrip('\n').split('\n')
R = '/tmp/bot/repo/research/cluster/requests/'
for p in ['1a', '1b', '2a', '2b', '3a', '3b', '4a', '4b']:
    src = open(R + f'suite13t_s5a_v17ip_{p}.sh').read().split('\n')
    out = src[:2] + [f'# suite13t_s5a_v18_{p} ' + hdr[0]] + ['# ' + h if h else '#' for h in hdr[1:]]
    out += ['# (the v17ip part\'s header follows; flow v17t8 = its arm without AUTO_INPLACE, on a15 with AUTO_SEED_TRIES=8)']
    out += [l for l in src[2:] if l.startswith('#')]
    body = [l for l in src[2:] if not l.startswith('#')]
    for l in body:
        if l.startswith('NT=$SHARED/research_tc/npnr_a16'): l = 'NT=$SHARED/research_tc/npnr_a18'
        l = l.replace('npnr_a16', 'npnr_a18')
        if l.startswith('[ -x "$NT/openxc7/bin/nextpnr-xilinx" ]'):
            out.append(l)
            l = ('[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "%s" ] || { echo "status=FLOW-FAILED '
                 '(npnr_a18 is not the binary v18 was filed for, %s)" > "$OUT/result.txt"; exit 0; }' % (sha, sha))
        if 'grep -aq NEXTPNR_ASYNC_DPATH' in l:
            l = l.replace('grep -aq NEXTPNR_ASYNC_DPATH', 'grep -aq "re-place: attempt"').replace('lacks NEXTPNR_ASYNC_DPATH', 'lacks the in-process re-place')
        if 'grep -aq NEXTPNR_SIZER_FMIN' in l:
            l = l.replace('grep -aq NEXTPNR_SIZER_FMIN', 'grep -aq NEXTPNR_SIZER_DIR').replace('lacks NEXTPNR_SIZER_FMIN', 'lacks the sizer')
        if l.startswith('export NEXTPNR_LUT_PIN_DELAY'): continue   # a18: the five flow knobs are constants
        if l.startswith('export CA_JOBS=2'):
            assert ' AUTO_SEED_TRIES=8 AUTO_INPLACE=1' in l
            l = l.replace(' AUTO_SEED_TRIES=8 AUTO_INPLACE=1', ' AUTO_SEED_TRIES=1')
        if 'suite13t_s5a_v17ip kernel' in l:
            l = l.replace('suite13t_s5a_v17ip kernel', 'suite13t_s5a_v18 kernel').replace('(flow v17t8 + AUTO_INPLACE=1;', '(flow v18;')
        l = l.replace('state_v17ip', 'state_v18')
        if l.startswith('research/tools/suite/suite_one.sh '):
            out.append('python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!   # flow v18: the task\'s time by phase (header)')
            out.append(l)
            out.append('kill $PP 2>/dev/null; wait $PP 2>/dev/null')
            continue
        out.append(l)
    t = '\n'.join(out)
    assert 'v17ip' not in '\n'.join(x for x in out if not x.startswith('#')) and 'AUTO_INPLACE' not in t.split('set -uo')[1]
    open(R + f'suite13t_s5a_v18_{p}.sh', 'w').write(t)
print('ok')
