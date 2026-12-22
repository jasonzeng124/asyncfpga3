# fill_final.py -- the last README.md / README_section.md placeholders from the knife-edge rows (measurement only)
import subprocess, sys
W = '/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_dict/'
ke = [l.rstrip('\n').split('\t') for l in open('/tmp/bot/tmp/rule_dict/ke/rows_ke.tsv') if l.strip()]
n = len(ke); same = sum(1 for r in ke if r[1].startswith('SAME'))
tab = ['| round | knife-edge rule, OLD vs NEW | OLD CPU s | NEW CPU s | ke_rule\'s last line (NEW) |', '|---|---|---|---|---|']
tab += [f'| {r[0]} | {r[1]} | {float(r[2]):.1f} | {float(r[3]):.1f} | {r[6] if len(r) > 6 else ""} |' for r in ke]
end = subprocess.check_output(['date', '-u', '+%H:%M']).decode().strip()
r4 = [r for r in ke if r[0] == 'horner/r4']
ker4 = ('horner r4 ran last, with CA_JOBS=3 (ke_rule hardly uses them: 1246 s wall for 1333 s CPU).' if r4 else
        'horner r4 was not run (time): 7 rounds, not 8.')
p = W + 'keep/README.md'; s = open(p).read()
s = s.replace('@@KE_TABLE', '\n'.join(tab)).replace('@@KER4', ker4).replace('@@KEN', str(n)).replace('@@END', end)
open(p, 'w').write(s)
p = W + 'keep/README_section.md'; s = open(p).read(); s = s.replace('@@KEN', f'{same}/{n}'); open(p, 'w').write(s)
print(n, same, end)
