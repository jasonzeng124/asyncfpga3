# fe_ifconv.py's regression test (formal A106: formal/tools-A/ifconv at origin/claude/formal 200f9d9463, copied verbatim)

Run from the repo root (needs Dynamatic's build, DYN, default /home/afpga/dynamatic; WORK, default /tmp/ic/w):
`IFCONV=$PWD/bdc/fe_ifconv.py WORK=$TMPDIR/ic research/data/ifconv/regress/run.sh 1 4000 1000 OUT 3` -- PASS iff OUT's last
line reads `MISMATCH 0 ERR 0` (4000 random kernels through step 4 and step 4f, five native builds each agreeing on 1000
inputs). It can fail: `research/data/ifconv/regress/mutants.sh bdc/fe_ifconv.py M` makes 5 defective copies; each, as
IFCONV on seeds 1-1000 x 300 inputs, must give MISMATCH > 0 (formal's counts: swap 720, swapshj 571, tripol 158, ldstore
20, negstore 457). gen.py / one.sh / harness.c: formal's README (origin/claude/formal formal/tools-A/ifconv/README.md).
