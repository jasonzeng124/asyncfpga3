import sys, io, time
sys.path.insert(0, '/tmp/bot/repo/cells/gls/fid')
import xray_delay as X
from prjxray.db import Database
db = Database(X.DB_ROOT, X.PART)
t = time.time(); nm = db.node_model(); nm._build_wire_to_node_map(); tb = time.time() - t
t = time.time(); got = X.node_cache_load(Database(X.DB_ROOT, X.PART), sys.stderr); tl = time.time() - t
nodes, w2n = got
ok_nodes = list(nm.nodes.items()) == list(nodes.items())      # keys, wire lists and both orders
ok_w2n = list(nm.wire_to_node_map.items()) == list(w2n.items())
print("built %.1f s, loaded %.1f s; nodes %d equal-in-order %s; wire->node %d equal-in-order %s" % (tb, tl, len(nodes), ok_nodes, len(w2n), ok_w2n))
