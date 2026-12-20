#!/usr/bin/env bash
# T266: bdc/test_base_fusion_pin.py (research's, unmodified) at ca6b90703a and under mutants of _base_fusion / of the cap
# read: each in its own worktree copy; prints NAME PASS|FAIL (pytest's last line).  usage: pin_mut.sh -> stdout
W=/tmp/bot/wpin; rm -rf $W; git -C /tmp/bot/repo worktree add -f --detach $W ca6b90703a -q
run() { (cd $W/bdc && env -i PATH=$PATH HOME=$HOME python3 -m pytest -q -p no:cacheprovider test_base_fusion_pin.py 2>&1 | tail -1); }
echo "unmutated: $(run)"
E=$W/bdc/emit.py
mut() { name=$1; python3 - "$E" "$2" "$3" <<'PY'
import sys; p, a, b = sys.argv[1:4]; s = open(p).read(); assert s.count(a) == 1, (a, s.count(a)); open(p, "w").write(s.replace(a, b))
PY
  echo "$name: $(run)"; git -C $W checkout -q -- bdc/emit.py; }
mut m9_base_max64  'MAX_FUSE_NODES=int(os.environ.get("BDC_MAX_FUSE_NODES", "4")),' 'MAX_FUSE_NODES=int(os.environ.get("BDC_MAX_FUSE_NODES", "64")),'
mut m10_base_trip  'g.update(TRIP_FUSE=False, CAST_FUSE=cast,' 'g.update(TRIP_FUSE=True, CAST_FUSE=cast,'
mut m11_base_sib   'SIBLING_FUSE=os.environ.get("BDC_SIBLING_FUSE", "0") == "1")' 'SIBLING_FUSE=os.environ.get("BDC_SIBLING_FUSE", "1") == "1")'
mut m12_base_cast  'cast = os.environ.get("BDC_CAST_FUSE", "0") == "1"' 'cast = os.environ.get("BDC_CAST_FUSE", "1") == "1"'
mut m14_base_ring  'RING_FUSE_MAX=int(os.environ.get("BDC_RING_FUSE_MAX", "8")),' 'RING_FUSE_MAX=int(os.environ.get("BDC_RING_FUSE_MAX", "64")),'
mut mA_base_inherits 'MAX_FUSE_NODES=int(os.environ.get("BDC_MAX_FUSE_NODES", "4")),' 'MAX_FUSE_NODES=keep["MAX_FUSE_NODES"],'
mut mB_cap_at_import '    max_nodes = MAX_FUSE_NODES if max_nodes is None else max_nodes' '    max_nodes = _CAP0 if max_nodes is None else max_nodes'
# mB needs _CAP0 defined at import (the cap frozen at 128 before the test's assignment)
python3 - "$E" <<'PY'
import sys; p = sys.argv[1]; s = open(p).read()
a = '    max_nodes = MAX_FUSE_NODES if max_nodes is None else max_nodes'; s = s.replace(a, '    max_nodes = _CAP0 if max_nodes is None else max_nodes')
s = s.replace('_BASE_KNOBS = (', '_CAP0 = MAX_FUSE_NODES\n_BASE_KNOBS = (', 1); open(p, "w").write(s)
PY
echo "mB_cap_at_import (defined): $(run)"; git -C $W checkout -q -- bdc/emit.py
mut mC_no_fallback '            return _base_fusion(func, forks, mem_chain)' '            pass'
