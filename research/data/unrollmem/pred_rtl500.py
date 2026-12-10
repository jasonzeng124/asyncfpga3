# the RTL-500 predictor: unrolled (flow500; bank500 for the banked six) cycles / rolled500 cycles, per kernel
import re, glob, os
cyc = {}
for f in glob.glob(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'rtl', '*.txt')):
    for l in open(f):
        m = re.match(r'(\S+) (\S+) .*rtl (PASS|FAIL) (\d+)/(\d+) cycles (\d+)', l)
        if m: cyc[(m.group(1), m.group(2))] = (m.group(3), int(m.group(6)))
BANK = {'image_resize', 'mul_example', 'share_test_2', 'test_stdint', 'vector_rescale', 'video_filter'}
KS = "binary_search dot2 fir gather if_loop_1 if_loop_2 iir image_resize memsum mul_example share_test_1 share_test_2 sobel spmv stencil_2d sumi3_mem test_bitint test_flatten_array test_stdint vector_rescale video_filter".split()
import math; lg = []
for k in KS:
    r = cyc.get((k, 'rolled500')); t = cyc.get((k, 'flow500')); b = cyc.get((k, 'bank500'))
    a = b if k in BANK else t
    z = cyc.get((k, 'bank' if k in BANK else 'flow'))   # 0 ps: the host's fills and read-backs (+ a near-zero kernel)
    if r and a and z and r[0] == 'PASS' and a[0] == 'PASS':
        f0 = z[1]; x = a[1] / r[1]; lg.append(math.log(x))
        tr = ''
        if k in BANK and t and cyc.get((k, 'flow')):
            tr = f' (tree alone {t[1] / r[1]:.3f})'
        print(f'{k:20s} {"bank" if k in BANK else "tree"} rolled {r[1]:6d} unrolled {a[1]:6d} ratio {x:.3f}{tr}')
    else:
        print(f'{k:20s} missing rolled={r} arm={a}')
if lg: print(f'geomean {math.exp(sum(lg) / len(lg)):.3f} over {len(lg)}')
