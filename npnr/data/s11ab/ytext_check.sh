#!/usr/bin/env bash
# ytext_check.sh -- s11ab: the yosys -p text cells/hw/build_bench.sh hands yosys, rendered (bash, dummy paths) from the
# file at research's pins 7c175acc381 and from the same file + research/data/synth11/synth_arm.patch, per BD_SYNTH_ARM
# (unset / abc9 / depth / bogus).  HANDOFF.md's check "unset gives the same yosys text", done on the text itself.
set -u
T=$(mktemp -d); R=$HOME/dev2/proj/afpga-npnr/repo
git -C "$R" show 7c175acc381:cells/hw/build_bench.sh > "$T/bb0.sh"; cp "$T/bb0.sh" "$T/bb1.sh"
git -C "$R" show 7c175acc381:research/data/synth11/synth_arm.patch | sed 's#cells/hw/build_bench.sh#bb1.sh#g' > "$T/p"
(cd "$T" && git apply p 2>/dev/null) || { echo "patch does not apply"; exit 1; }
python3 - "$T" <<'PY'
import sys, subprocess, difflib
T = sys.argv[1]
def render(f, arm):
    s = open(f).read(); a = s.index('DSPOPT="-nodsp"'); b = s.index('" > "$OUT/synth.log" 2>&1', a)
    env = 'set -u; YOSYS=yosys; CELLS_SIM=CS; CELLS_XTRA=CX; SRCS=SRC; TOP=TOP; OUT=O; AUTONAME=""; BD_DSP=1; BD_DEFINES=""\n'
    env += ('export BD_SYNTH_ARM=%s\n' % arm) if arm else 'unset BD_SYNTH_ARM\n'
    r = subprocess.run(['bash', '-c', env + s[a:b + 1].replace('"$YOSYS" -p "', 'printf "%s" "', 1)], capture_output=True, text=True)
    return r.stdout, r.returncode, r.stderr.strip()
u0 = render(T + '/bb0.sh', None); u1 = render(T + '/bb1.sh', None)
print("pins vs pins + synth_arm.patch, BD_SYNTH_ARM unset: %s (rc %d / %d, %d bytes)" % ("IDENTICAL" if u0[0] == u1[0] else "DIFFER", u0[1], u1[1], len(u0[0])))
for arm in ('abc9', 'depth', 'bogus'):
    o = render(T + '/bb1.sh', arm)
    if o[1]: print("%s: rc %d, stderr: %s" % (arm, o[1], o[2])); continue
    d = [l for l in difflib.unified_diff(u0[0].splitlines(), o[0].splitlines(), lineterm='', n=0) if not l.startswith(('---', '+++', '@@'))]
    print("%s (stderr: %s):\n  %s" % (arm, o[2], "\n  ".join(d)))
PY
rm -rf "$T"
