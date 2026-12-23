# kernels/fronts whose on-merges hw.mlir has store ops (handshake.store) -- which should have been RTL-scanned
import os, sys, tarfile, re
root = sys.argv[1]
for kf in sorted(os.listdir(root)):
    p = os.path.join(root, kf, "om.tar.gz")
    if not os.path.exists(p): print(kf, "no-om"); continue
    t = tarfile.open(p)
    s = t.extractfile("om/hw.mlir").read().decode()
    ns = len(re.findall(r'hw\.instance "store\d+"', s)); nl = len(re.findall(r'hw\.instance "load\d+"', s))
    nm = len(re.findall(r'hw\.instance "mem_controller\d+"', s))
    print("%s\tstores=%d\tloads=%d\tmem_controllers=%d" % (kf, ns, nl, nm))
