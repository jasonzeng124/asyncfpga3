"""immwrap.py LOG SCRIPT ARGS -- forktrace.py, plus (IMM=1) every object the parent holds made immortal before the first
fork of ca_fast.Pool.run (prototype, outside the tree)."""
import os, sys
sys.path.insert(0, "/tmp/bot/tmp/rulepar/imm")
here = os.path.dirname(os.path.abspath(sys.argv[2]))
sys.path.insert(0, here)
import ca_fast, gc, time
if os.environ.get("IMM") == "1":
    import imm
    orig = ca_fast.Pool.run
    done = []
    def run(self, fn, specs, jobs=1):
        if not done:
            t = time.process_time(); n = imm.immortalize(gc.get_objects())
            sys.stderr.write("IMM %d objects %.2f s\n" % (n, time.process_time() - t)); done.append(1)
        return orig(self, fn, specs, jobs)
    ca_fast.Pool.run = run
sys.argv = [sys.argv[0]] + sys.argv[1:]
exec(open("/tmp/bot/tmp/rulepar/tools/forktrace.py").read())
