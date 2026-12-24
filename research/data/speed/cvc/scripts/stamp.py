import sys, time
t0 = time.time()
for l in sys.stdin:
    sys.stdout.write("%.2f %s" % (time.time() - t0, l)); sys.stdout.flush()
