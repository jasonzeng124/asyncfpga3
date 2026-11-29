#!/usr/bin/env python3
"""dfimport (formal's PP.dfimport, research's bdc) of research's cache file and the fixture, directly; compare the
rule lists with rulesIn / rulesOut of the committed instance; print na, chOut and the names of channels 0..na-1 and
of the output. usage: direct_import.py FIXTURE CACHEFILE COMMITTED.lean WORKDIR"""
import os, sys, re, json
sys.dont_write_bytecode = True; os.environ['PYTHONDONTWRITEBYTECODE'] = '1'
sys.path.insert(0, '/tmp/bot/wt-f190/formal/tools-A/rewrite')
import plain_pass as PP
PP.BDCDIR = '/tmp/bot/wt-r190/bdc'
fix, cache, com, wd = sys.argv[1:5]
os.makedirs(wd, exist_ok=True)
s = open(com).read()
def block(name):
    return s[s.index('def %s : List Rule := ' % name) + len('def %s : List Rule := ' % name):].split('\n]\n')[0] + '\n]'
for tag, path, name in (('fixture', fix, 'rulesIn'), ('cache', cache, 'rulesOut')):
    out = os.path.join(wd, tag + '.lean')
    R, N, o, na = PP.dfimport(path, out, 'T190' + tag)
    nm = json.loads(re.search(r'^def chanNames : List String := (\[.*\])$', open(out).read(), re.M).group(1))
    same = PP.ser_rules(R) == block(name)
    print(f'{tag}: {os.path.basename(path)} rules={len(R)} N={N} na={na} chOut={o} -> {name} identical: {same}')
    print(f'  input channels: ' + ', '.join(f'{c}={nm[c]}' for c in range(na)) + f'; output {o}={nm[o]}')
