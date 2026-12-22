# dump_pickle_nodes.py PICKLE OUT -- xray_delay.py's cached prjxray node model as drv --dump-nodes prints the C++ one
import pickle, sys
key, nodes, w2n = pickle.load(open(sys.argv[1], "rb"))
with open(sys.argv[2], "w") as o:
    for name, wires in nodes.items():
        o.write(" ".join("%s/%s" % tw for tw in wires) + "\n")
