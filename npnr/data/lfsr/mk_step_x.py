#!/usr/bin/env python3
"""mk_step_x.py SIZE_STEP XRAY_SDF H -- lfsr helper: research's size_step.sh with exactly two changes, printed: its
xray_delay.py command replaced by a copy of XRAY_SDF (the round's in-process xray SDF; arcs.tsv is already in DIR), and H
(the script's own dir, for size_io.py) set to research's research/tools/inplace, since the copy lives elsewhere."""
import sys
s = open(sys.argv[1]).read()
old = ('PYTHONPATH=$tc/openxc7-src/prjxray python3 "$R/cells/gls/fid/xray_delay.py" --routed "$DIR/routed.json" \\\n'
       '  --sdf "$DIR/nextpnr.sdf" --out "$DIR/xray.sdf" --arcs "$DIR/arcs.tsv" > "$DIR/xray.log" 2>&1 \\\n')
new = ('cp "%s" "$DIR/xray.sdf" \\\n'
       '  && echo "lfsr helper: the in-process xray SDF copied in place of xray_delay.py" > "$DIR/xray.log" \\\n') % sys.argv[2]
assert s.count(old) == 1, "xray line not found"
s = s.replace(old, new)
oh = 'H=$(cd "$(dirname "$0")" && pwd)'
assert s.count(oh) == 1, "H not found"
s = s.replace(oh, 'H=%s' % sys.argv[3])
sys.stdout.write(s)
