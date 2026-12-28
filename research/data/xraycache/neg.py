import sys, os, shutil
sys.path.insert(0, '/tmp/bot/repo/cells/gls/fid')
import xray_delay as X
from prjxray.db import Database
db = Database(X.DB_ROOT, X.PART); key = X.node_cache_key(db)
d = '/tmp/bot/scratch/nmc/negc'; shutil.rmtree(d, ignore_errors=True); os.makedirs(d, mode=0o700); os.environ['XRAY_NODE_CACHE'] = d
open(os.path.join(d, 'nodes_%s.pickle' % key), 'wb').write(b'garbage, not a pickle')
print('corrupt file ->', X.node_cache_load(Database(X.DB_ROOT, X.PART), sys.stdout))
os.chmod(d, 0o775); print('group-writable dir ->', X.node_cache_dir())
os.chmod(d, 0o700); print('private dir ->', X.node_cache_dir())
os.environ['XRAY_NODE_CACHE'] = '/proc/nonexistent/x'; print('unwritable ->', X.node_cache_dir())
del os.environ['XRAY_NODE_CACHE']; print('default ->', X.node_cache_dir())
