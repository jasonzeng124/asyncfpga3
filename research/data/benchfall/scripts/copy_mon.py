#!/usr/bin/env python3
"""copy_mon.py ROUTED_JSON NETS_MAP OUT.v -- PS_MON_GEN shim: copies $BF_MONFILE (a hand-written monitor) to OUT.v"""
import os, shutil, sys
shutil.copy(os.environ["BF_MONFILE"], sys.argv[3])
print("copy_mon: %s -> %s" % (os.environ["BF_MONFILE"], sys.argv[3]))
