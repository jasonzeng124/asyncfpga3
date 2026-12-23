# lib.sh -- the auditor's NEG harness (audit T272 A3), paths adapted for T273 rr. TREE=new (HEAD 3b2977bb53) | old (26ab27ce75^)
N=/tmp/bot/t273/rr/neg; V=/tmp/bot/t273/rr/vec; RSNEW=/tmp/bot/t273/rr/rs; RSOLD=/tmp/bot/t273/rr/old
# mktree NAME JUDGE_VARIANT [DYN_CTL_FILE]   (uses $TREE)
mktree() { local t=$N/w/t_$1 R; [ "$TREE" = old ] && R=$RSOLD || R=$RSNEW; rm -rf "$t"; mkdir -p "$t/research/tools/ctl" "$t/research/tools/dyn38"
  cp "${3:-$R/research/tools/ctl/dyn_ctl.sh}" "$t/research/tools/ctl/dyn_ctl.sh"
  python3 -I $N/mutate.py "$R/research/tools/dyn38/judge38.py" "$t/research/tools/dyn38/judge38.py" "$2" || return 1
  cp $N/stub_sweep38.sh "$t/research/tools/dyn38/sweep38.sh"; cp $N/dut.py "$t/research/tools/dyn38/"
  chmod +x "$t/research/tools/ctl/dyn_ctl.sh" "$t/research/tools/dyn38/sweep38.sh"; }
# mkbuild NAME VECDIR EST_FILE ['DUT_JSON']
mkbuild() { local b=$N/w/b_$1; rm -rf "$b"; mkdir -p "$b/route" "$b/truth"; cp "$2/vec.exp" "$2/memgeo" "$b/"; cp -r "$2/mem" "$b/"
  cp "$2"/mem/exp_* "$b/truth/" 2>/dev/null; cp "$3" "$b/est.txt"; echo "route $1" > "$b/route/route.txt"; echo "${4:-{\}}" > "$b/dut.json"; }
# run TREE BUILD P -> dyn_ctl.sh's line
run() { rm -rf "$N/w/o_$2"; "$N/w/t_$1/research/tools/ctl/dyn_ctl.sh" "$N/w/b_$2" "$N/w/o_$2" "$3" 2> "$N/w/o_$2.err" | tail -1; }
# one KF NAME JUDGE DUT_JSON [DYN_CTL_FILE] [PRE_EVAL]  (TREE from env)
one() { local kf=$1 n=${TREE}_$2 j=$3 d=$4 ctl=${5:-} pre=${6:-} e k f
  k=${kf#*@}; f=${kf%@*}; [ "$kf" = front_val_u4@matrix ] && { k=matrix; f=front_val_u4; }
  case "$kf" in *@front*) k=${kf%@*}; f=${kf#*@};; esac
  e="$SHARED/dyn38/$f/$k/est.txt"; mktree $n $j $ctl && mkbuild $n $V/$kf "$e" "$d"; [ -n "$pre" ] && eval "$pre"
  printf '%-4s %-26s %-16s %-12s %-70s -> %s | flip: %s | P run %s | P judge: %s\n' "$TREE" "$kf" "$n" "$j" "$d" "$(run $n $n 6580)" \
    "$(head -1 w/o_$n/ctl.txt | grep -oP 'flip: \K.*')" "$(grep '^run P=6580' w/o_$n/ctl.txt | grep -oP 'VERDICT \S+')" \
    "$(grep '^run P=6580' w/o_$n/ctl.txt | grep -oP 'JUDGE \K.*?VERDICT \S+' | grep -oP 'right=\d+|wrong_\w+=[1-9]\d*' | tr '\n' ',')"; }
