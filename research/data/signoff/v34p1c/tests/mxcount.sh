#!/bin/bash
key=$1; d=/tmp/bot/tmp/c/mx/$key; mkdir -p $d; cd $d
zstd -dc $SHARED/rcache/$key.rc | tar -xf - --wildcards 'hw/*_routed.json' 2>/dev/null
j=$(ls hw/*_routed.json 2>/dev/null | head -1)
python3 - "$j" "$key" <<'PY'
import json,re,sys
top=list(json.load(open(sys.argv[1]))['modules'].values())[0]
c=top['cells']
bm={n[:-4] for n in c if n.endswith('.uj0')}
mn={re.sub(r'\.uj0\.u$','',n) for n in c if n.endswith('.uj0.u') and re.sub(r'\.uj0\.u$','',n)+'.uor' in c and re.sub(r'\.uj0\.u$','',n)+'.ua0.u' in c}
print(sys.argv[2], len(bm), len(mn))
PY
rm -rf $d
