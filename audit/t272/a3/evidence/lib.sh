# lib.sh -- the auditor's NEG harness for research/tools/ctl/dyn_ctl.sh (audit T272 A3)
N=/tmp/bot/t272/a3/neg; RS=/tmp/bot/t272/a3/rs; V=/tmp/bot/t272/a3/vec
# mktree NAME JUDGE_VARIANT [DYN_CTL_FILE]
mktree() { local t=$N/w/t_$1; rm -rf "$t"; mkdir -p "$t/research/tools/ctl" "$t/research/tools/dyn38"
  cp "${3:-$RS/research/tools/ctl/dyn_ctl.sh}" "$t/research/tools/ctl/dyn_ctl.sh"
  python3 -I $N/mutate.py "$RS/research/tools/dyn38/judge38.py" "$t/research/tools/dyn38/judge38.py" "$2" || return 1
  cp $N/stub_sweep38.sh "$t/research/tools/dyn38/sweep38.sh"; cp $N/dut.py "$t/research/tools/dyn38/"
  chmod +x "$t/research/tools/ctl/dyn_ctl.sh" "$t/research/tools/dyn38/sweep38.sh"; }
# mkbuild NAME VECDIR EST_FILE ['DUT_JSON']
mkbuild() { local b=$N/w/b_$1; rm -rf "$b"; mkdir -p "$b/route" "$b/truth"; cp "$2/vec.exp" "$2/memgeo" "$b/"; cp -r "$2/mem" "$b/"
  cp "$2"/mem/exp_* "$b/truth/" 2>/dev/null; cp "$3" "$b/est.txt"; echo "route $1" > "$b/route/route.txt"; echo "${4:-{\}}" > "$b/dut.json"; }
# run TREE BUILD P -> dyn_ctl.sh's line
run() { rm -rf "$N/w/o_$2"; "$N/w/t_$1/research/tools/ctl/dyn_ctl.sh" "$N/w/b_$2" "$N/w/o_$2" "$3" 2> "$N/w/o_$2.err" | tail -1; }
