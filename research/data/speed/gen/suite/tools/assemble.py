import os, sys, json
W = os.environ['SHARED'] + '/helpers/gen_suite'
d = open(W + '/work/report_draft.md').read()
st = open(W + '/work/state.md').read().strip()
rows = open(W + '/work/stage4rows.md').read().rstrip('\n') if os.path.exists(W + '/work/stage4rows.md') else ''
f9 = open(W + '/work/final9.md').read().rstrip('\n') if os.path.exists(W + '/work/final9.md') else ''
d = d.replace('@@FINAL9@@', f9).replace('@@STATE@@', st).replace('@@STAGE4ROWS@@', rows).replace('@@COST@@', open(W + '/work/report_cost.md').read().rstrip('\n'))
# fill.json: placeholder -> text (results that arrive late: BRL*, TM12F*)
fj = W + '/work/fill.json'
if os.path.exists(fj):
    for k, v in sorted(json.load(open(fj)).items(), key=lambda kv: -len(kv[0])):
        d = d.replace(k, v)
open(W + '/REPORT.md.new', 'w').write(d)
os.replace(W + '/REPORT.md.new', W + '/REPORT.md')
print('REPORT.md', len(d))
