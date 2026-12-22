# xray_delay_raw.py XRAY_DELAY.py ARGS... -- xray_delay.py unchanged, except its ps() returns the unrounded value in ps
# (a float), so --arcs carries the corner delays before rounding (repr: the double exactly).  Test tool of M1 only:
# its SDF is not valid (%d of floats) and is thrown away.
import importlib.util, sys
path = sys.argv[1]
spec = importlib.util.spec_from_file_location("xray_delay", path)
m = importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)
m.ps = lambda x: x * 1000.0
sys.argv = [path] + sys.argv[2:]
m.main()
