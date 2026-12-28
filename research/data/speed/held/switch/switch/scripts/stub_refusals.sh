#!/bin/bash
# stub_refusals.sh -- the refusal handling of the switched scripts, with functions CUT from the scripts themselves (sed
# between their definition and the next blank-free closing), on synthetic inputs; each case also has a control where the
# input is an ordinary PASS / FAIL and must NOT become GENSIM-REFUSED.
WT=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch/wt; T=/tmp/bot/tmp/gen_switch/stub; rm -rf $T; mkdir -p $T
cd $WT
echo "== 1. edge_task.sh res() + refused() (cut from the script)"
F=$T/et.sh; { echo 'K=lfsrfind; S=1; NP=8eb763d9512916cd; log() { :; }'; grep -E '^res\(\) ' research/tools/ouredge/edge_task.sh
  sed -n '/^refused() /,/^  \[ -z "\$f" \]/p' research/tools/ouredge/edge_task.sh; echo 'refused; echo "no refusal: continues"'; } > $F
for c in refused control; do O=$T/et_$c; mkdir -p $O/g/ship_m0 $O/g/ke1_m0 $O/gensim_cache; echo "PASS 3/3 cycles 90 VERDICT: EQUIVALENT" > $O/g/ship_m0/verdict.txt
  [ $c = refused ] && echo "GENSIM-REFUSED run: x in a vector word: not covered" > $O/g/ke1_m0/verdict.txt || echo "FAIL 0/3 cycles 0 VERDICT: EQUIVALENT  | MEMORY wrong" > $O/g/ke1_m0/verdict.txt
  out=$(O=$O bash $F); echo "  $c: stdout=[$out] result=[$(cat $O/result.txt 2>/dev/null)] gensim_cache=$([ -d $O/gensim_cache ] && echo kept || echo removed)"; done
echo "== 2. suite_one.sh draw aggregation (the two lines cut from the script; fin() stubbed)"
F=$T/so.sh; { echo 'fin() { echo "FIN $1"; exit 0; }'; grep -A1 "^gr=\$(grep -h ':: GENSIM-' \"\$O\"/draw_\*.txt" research/tools/suite/suite_one.sh; echo 'echo "no refusal: st=PASS/FAIL as before"'; } > $F
for c in refused control; do O=$T/so_$c; mkdir -p $O; echo "draw 10101 :: PASS 10/10 cycles 1052 VERDICT: EQUIVALENT" > $O/draw_10101.txt
  [ $c = refused ] && echo "draw 10102 :: GENSIM-REFUSED generate: monitors not covered: ['mon_gen.v'] (PS_MON_GEN / PS_BUNDLE)" > $O/draw_10102.txt || echo "draw 10102 :: FAIL 9/10 cycles 1050 VERDICT: EQUIVALENT" > $O/draw_10102.txt
  echo "  $c: $(O=$O bash $F)"; done
echo "== 3. edge38.sh sw() (switched; and the cache_gensim version under DYN38_RESUME=1), with a stub sweep38.sh"
mkdir -p $T/d38; cat > $T/d38/sweep38.sh <<'S'
#!/bin/bash
O=$2; shift 2; for p in "$@"; do if [ "$p" = 6350 ]; then printf '%s\t0\tGENSIM-REFUSED\t\t\t\t\t\t\t\t\t\t1\n' $p >> $O/sweep.tsv; echo "VERDICT GENSIM-REFUSED run: tcall.hex word 3 partly x: not covered" > $O/p${p}_m0.judge
  else printf '%s\t0\tFAIL\t7\t6\t0\t0\t1\t0\t0\t0\t7\t1\n' $p >> $O/sweep.tsv; echo "VERDICT FAIL calls=7 right=6" > $O/p${p}_m0.judge; fi; done
S
chmod +x $T/d38/sweep38.sh
for v in switched cache_gensim; do
  src=research/tools/dyn38/edge38.sh; [ $v = cache_gensim ] && src=/tmp/bot/tmp/gen_switch/ec/bc/research/tools/dyn38/edge38.sh
  F=$T/sw_$v.sh; { echo 'D='$T'/d38; B=/nonexistent; J=1'; sed -n '/^sw() /,/^}/p' $src; echo 'sw 0 "$@"; echo "no refusal: search continues"'; } > $F
  for c in refused control; do O=$T/sw_${v}_$c; mkdir -p $O/sweep; : > $O/sweep/sweep.tsv; C=$O/sweep/cache.tsv; : > $C; p=6400; [ $c = refused ] && p=6350
    out=$(O=$O C=$C DYN38_RESUME=$([ $v = cache_gensim ] && echo 1 || echo 0) bash $F $p); echo "  $v $c: rc=$? [$out]"; done; done
echo "== 4. run38.sh status (the script itself, with stub build38 / gls38 / edge38 beside a copy)"
for c in gls_refused edge_refused gls_control edge_control; do X=$T/r38_$c; mkdir -p $X/d $X/fr/k; cp research/tools/dyn38/run38.sh $X/d/
  printf '#!/bin/bash\nmkdir -p "$2"; echo built\n' > $X/d/build38.sh
  case $c in gls_refused) printf '#!/bin/bash\necho "GENSIM-REFUSED generate: DSP48E1 c_1: operand pin 3 (A) open: not covered"; exit 1\n' > $X/d/gls38.sh;;
             gls_control) printf '#!/bin/bash\necho "ANNOTATE gate: 2 SDF warning/error lines"; exit 1\n' > $X/d/gls38.sh;;
             *) printf '#!/bin/bash\necho built\n' > $X/d/gls38.sh;; esac
  case $c in edge_refused) printf '#!/bin/bash\necho "GENSIM-REFUSED period p6350_m0: GENSIM-REFUSED run: tcall.hex word 3 partly x: not covered"; exit 1\n' > $X/d/edge38.sh;;
             edge_control) printf '#!/bin/bash\necho "edge38: no PASS on the ladder"; exit 1\n' > $X/d/edge38.sh;;
             *) printf '#!/bin/bash\nexit 0\n' > $X/d/edge38.sh;; esac
  chmod +x $X/d/*.sh; bash $X/d/run38.sh k 1 $X/fr $X/rt > /dev/null 2>&1; echo "  $c: $(cat $X/rt/k_s1/result.txt 2>/dev/null)"; done
echo "== 5. sweep38.sh's verdict column (the regex cut from the script)"
rx=$(grep -oP "grep -oP 'VERDICT \\\\K[^']*'" research/tools/dyn38/sweep38.sh | head -1 | sed "s/grep -oP '//; s/'$//")
for h in "VERDICT GENSIM-REFUSED run: x" "VERDICT GENSIM-FAILED rc 139: segfault" "VERDICT PASS calls=7 right=7" "VERDICT FAIL calls=7 right=6"; do echo "  [$h] -> [$(grep -oP "$rx" <<< "$h")]"; done
echo "== 6. edge38_cache_gensim.patch can fail: on the unswitched (base) and the pinned 8acc13adfc edge38.sh"
for c in base p8; do ( cd /tmp/bot/tmp/gen_switch/ec/$c && patch -p1 --dry-run < /tmp/bot/tmp/gen_switch/ec/edge38_cache_gensim.body > /dev/null 2>&1 && echo "  $c: APPLIES (bad)" || echo "  $c: does not apply (good)" ); done
