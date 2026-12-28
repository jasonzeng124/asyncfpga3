# lib.sh -- ctlfix's NEG harness for dyn_ctl.sh (adapted from audit T272 A3's evidence/lib.sh + run_negs.sh)
# ARM=head: dyn_ctl.sh + judge38.py at c29edb7bd8, vector dirs from HEAD's exp38.py (vec_head)
# ARM=new:  the patched files (src_new = copies of the worktree's), vector dirs from the patched exp38.py (vec_new)
N=/tmp/bot/tmp/ctlfix/neg; W=$N/w_$ARM; S=$N/src_$ARM; V=/tmp/bot/tmp/ctlfix/vec_$ARM
mkdir -p "$W"
# mktree NAME JUDGE_VARIANT
mktree() { local t=$W/t_$1; rm -rf "$t"; mkdir -p "$t/research/tools/ctl" "$t/research/tools/dyn38"
  cp "$S/dyn_ctl.sh" "$t/research/tools/ctl/dyn_ctl.sh"
  python3 -I $N/mutate.py "$S/judge38.py" "$t/research/tools/dyn38/judge38.py" "$2" || return 1
  cp $N/stub_sweep38.sh "$t/research/tools/dyn38/sweep38.sh"; cp $N/dut_fill.py "$t/research/tools/dyn38/dut.py"
  chmod +x "$t/research/tools/ctl/dyn_ctl.sh" "$t/research/tools/dyn38/sweep38.sh"; }
# mkbuild NAME VECDIR EST_FILE ['DUT_JSON']
mkbuild() { local b=$W/b_$1; rm -rf "$b"; mkdir -p "$b/route" "$b/truth"; cp "$2/vec.exp" "$2/memgeo" "$b/"; cp -r "$2/mem" "$b/"
  cp "$2"/mem/exp_* "$b/truth/" 2>/dev/null; cp "$3" "$b/est.txt"; echo "route $1" > "$b/route/route.txt"; echo "${4:-{\}}" > "$b/dut.json"; }
run() { rm -rf "$W/o_$2"; "$W/t_$1/research/tools/ctl/dyn_ctl.sh" "$W/b_$2" "$W/o_$2" "$3" 2> "$W/o_$2.err" | tail -1; }
# one KF NAME JUDGE DUT_JSON [PRE] -- one case: prints the dyn_ctl line, the flip choice, the P verdict
one() { local kf=$1 n=$2 j=$3 d=$4 pre=${5:-} e
  e="$SHARED/dyn38/${kf%@*}/${kf#*@}/est.txt"; mktree $n $j && mkbuild $n $V/$kf "$e" "$d"; [ -n "$pre" ] && eval "$pre"
  printf '%-4s %-26s %-16s %-12s %-62s -> %s | flip: %s | P run %s\n' "$ARM" "$kf" "$n" "$j" "$d" "$(run $n $n 6580)" \
    "$(head -1 $W/o_$n/ctl.txt | grep -oP 'flip: \K.*')" "$(grep '^run P=6580' $W/o_$n/ctl.txt | grep -oP 'VERDICT \S+')"; }
