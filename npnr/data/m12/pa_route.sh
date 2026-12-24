#!/usr/bin/env bash
# pa_route.sh -- the parallel-arc negative control on a real route, standalone: divmodu s1 round 2 (runs/dack/du_py, KEEP;
# ack_cut CUTs there at ulink_n4.many.stage[0]'s C node, J ok at the joined pin bridge_i.udut.udivui0.uhold$LUT5/A4).
#   dup:   the xray SDF (xray12.sh's, research's xray_delay.py) with the INTERCONNECT line into the joined pin written
#          twice (one more parallel arc, no hook): npnr-m12's rulec_size --signoff slow, compat, must stop with the m12
#          refusal (rc != 0) where the unedited SDF gives the step's rows (cmpdack12.sh du_r2, check 2)
#   hookP: the unedited SDF with RULEC_NEG_ACKCUT=P (the drivers have the test hooks): the same refusal
# Out: runs/m12/pa/.  CPUs 4-5, nice 10.
set -u
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m12/pa; mkdir -p $O; rd=$D/runs/dack/du_py/lane/sizer/bq_divmodu_1/r2
X=$D/runs/m12/xray/du_r2.sdf; B=$D/runs/m12/npnr/xilinx/rulec/rulec_size; JP='bridge_i.udut.udivui0.uhold$LUT5/A4'
PD=""; [ -s $D/runs/dack/ref/du_r1/rule/dip.tsv ] && PD=$D/runs/dack/ref/du_r1/rule/dip.tsv   # as cmpdack12.sh
[ -s $X ] || bash $D/scratch/m12/xray12.sh du_r2
python3 - "$X" "$O/du_r2_dup.sdf" "$JP" <<'PY'
import re, sys
src, dst, jp = sys.argv[1:4]
un = lambda s: re.sub(r"\\(.)", r"\1", s)
n = 0
with open(src) as f, open(dst, "w") as g:
    for ln in f:
        g.write(ln)
        m = re.match(r"\s*\(INTERCONNECT (\S+) (\S+) ", ln)
        if m and un(m.group(2)) == jp:
            g.write(ln); n += 1
            print("duplicated: " + ln.strip())
print("INTERCONNECT lines into %s duplicated: %d" % (jp, n))
PY
run() { # TAG SDF [VAR=VAL]
  local t=$1 x=$2; shift 2; rm -rf $O/$t; mkdir -p $O/$t
  env "$@" nice -n 10 taskset -c ${CPUS:-4,5} $B --signoff slow --xray $x --json $rd/routed.json --sizes $rd/ca/seed1/pnr/sizes.vh \
    --out $O/$t --netsplit $rd/ca/rule_slow/netsplit.json --py-round --line-order cpython --set-order cpython --route $rd/ca/seed1 \
    --prefix bridge_i.udut. --pad-stall 10 ${PD:+--dip $PD} > $O/$t.err 2>&1; local rc=$?
  echo "$t: rc=$rc; $(grep -m1 -E 'parallel arc|rulec_size:' $O/$t.err | cut -c1-500); verdict.tsv $( [ -s $O/$t/verdict.tsv ] && echo written || echo 'not written')"
}
run dup $O/du_r2_dup.sdf
run hookP $X RULEC_NEG_ACKCUT=P
run plain $X
cmp -s $rd/ca/rule_slow/verdict.tsv $O/plain/verdict.tsv && echo "plain: verdict.tsv SAME as the step's" || echo "plain: verdict.tsv DIFFER from the step's"
rm -f $O/du_r2_dup.sdf
