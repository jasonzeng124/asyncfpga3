#!/usr/bin/env bash
# rprw.sh ID ROUND RD XRAY DIPIN RACEIN -- rw copy of scratch/lfsr/rp.sh: research 203da2033c2 + v34.1c parts (runs/rw/res),
# npnr-rw's tools (runs/rw/npnr/xilinx/rulec), out runs/rw/rp/ID; otherwise unchanged.  rp.sh header:
# rp.sh ID ROUND RD XRAY DIPIN RACEIN -- lfsr helper (2026-12-24): one sizer round of lfsrfind x2 s1 iteration 1 replayed
# offline, three ways, on the same inputs:
#   (a) research's Python at 4d110da4e74 (runs/lfsr/res, rule code 9e84d69e6af3):
#       step/  research/tools/inplace/size_step.sh itself, in a copy of the round dir (ST/rROUND), as the flow runs it
#              (XRAY "-": unchanged, xray_delay.py on RD/nextpnr.sdf; XRAY a file: size_step_x.sh = size_step.sh with only
#              its xray_delay.py line replaced by a copy of that SDF, RD/arcs.tsv kept);
#       ref/   the same commands with signoff_size.py run through scratch/m5c/so_dump.py (every audit run's rows dumped),
#              in scratch/v341b/ref341.sh's layout, plus size_step.sh's race tail (AUTO_RACE_Z set) and chains;
#   (b) npnr-m11's compat tools (runs/m11/npnr/xilinx/rulec): rulec_size --signoff per corner, compat semantics
#       (--py-round --line-order cpython --set-order cpython), on ref's netsplit.json, dumps compared with cmp_runs.py
#       (cx_a_C); rulec_round_compat, the whole round (rnd_c/ST/rROUND);
#   (c) npnr-m11's flow tools: rulec_size --signoff, flow semantics (cx_F_C); rulec_round (rnd_F/ST/rROUND).
# RD holds the round's routed.json and arcs.tsv (and nextpnr.sdf when XRAY is "-").  DIPIN / RACEIN: the round-common
# dip.tsv / race_lines.txt as the round found them ("-": none).  SZ_START = the task's start_1.vh.  The environment is
# the flow's as nextpnr had it (runs/lfsr/keep/env_it1.txt: CA_ BD_ AUTO_ PYTHON.. lines; NEXTPNR_ / TC / XRAY_DB / SZ_
# lines set here).  CPUs 6-7, nice 10.  Out runs/lfsr/rp/ID.
set -u
ID=$1; I=$2; RD=$(readlink -f "$3"); XIN=$4; DIPIN=$5; RACEIN=$6
N=$HOME/dev2/proj/afpga-npnr; R=$N/runs/rw/res; B=$N/runs/rw/npnr/xilinx/rulec; O=$N/runs/rw/rp/$ID
START=$N/runs/lfsr/RUNS/auto/su_lfsrfind_1/start_1.vh; CPUS=${CPUS:-6,7}; T="nice -n 10 taskset -c $CPUS"
. ~/.venvs/afpga/bin/activate
while IFS= read -r kv; do case $kv in NEXTPNR_*|TC=*|XRAY_DB=*|SZ_*|PYTHONPATH=*) ;; *=*) export "$kv";; esac; done < $N/runs/lfsr/keep/env_it1.txt
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$N/tc/m11 PYTHONDONTWRITEBYTECODE=1 SZ_R=$R SZ_START=$START
rm -rf "$O"; mkdir -p "$O/x"
{ echo "$ID round $I rd $RD xray $XIN dip $DIPIN race $RACEIN"; echo "routed.json $(md5sum < $RD/routed.json | cut -c1-32)"
  echo "rd arcs.tsv $(md5sum < $RD/arcs.tsv | cut -c1-32)"; } > $O/source.txt
seed() {  # seed DIR: the round-common state as the round found it
  rm -f $1/dip.tsv $1/race_lines.txt
  [ "$DIPIN" != - ] && cp "$DIPIN" $1/dip.tsv; [ "$RACEIN" != - ] && cp "$RACEIN" $1/race_lines.txt; return 0; }
# the xray SDF and arcs every way reads
if [ "$XIN" = - ]; then
  /usr/bin/time -f "xray %e s" -a -o $O/time.txt env PYTHONPATH=$TC/openxc7-src/prjxray $T python3 $R/cells/gls/fid/xray_delay.py \
    --routed $RD/routed.json --sdf $RD/nextpnr.sdf --out $O/x/xray.sdf --arcs $O/x/arcs.tsv > $O/x/xray.log 2>&1 || { echo "$ID xray FAILED"; exit 1; }
  cmp -s $O/x/arcs.tsv $RD/arcs.tsv && echo "xray_delay.py arcs.tsv = RD's" >> $O/source.txt || echo "xray_delay.py arcs.tsv DIFFERS from RD's" >> $O/source.txt
else
  cp "$XIN" $O/x/xray.sdf; cp $RD/arcs.tsv $O/x/arcs.tsv
fi
echo "xray.sdf $(md5sum < $O/x/xray.sdf | cut -c1-32)" >> $O/source.txt
# (a) step: research's size_step.sh in ST/rI
S=$O/step/ST; mkdir -p $S/r$I; seed $S
ln -s $RD/routed.json $S/r$I/routed.json
if [ "$XIN" = - ]; then ln -s $RD/nextpnr.sdf $S/r$I/nextpnr.sdf; STEP=$R/research/tools/inplace/size_step.sh
else cp $O/x/arcs.tsv $S/r$I/arcs.tsv; STEP=$O/size_step_x.sh
  python3 $N/scratch/lfsr/mk_step_x.py $R/research/tools/inplace/size_step.sh $O/x/xray.sdf $R/research/tools/inplace > $STEP
  diff $R/research/tools/inplace/size_step.sh $STEP > $O/size_step_x.diff
fi
/usr/bin/time -f "step %e s" -a -o $O/time.txt $T bash $STEP $S/r$I $I > $O/step.txt 2>&1; echo "step rc $?" >> $O/time.txt
# (a) ref: the step's commands, signoff_size.py through so_dump.py
d=$O/ref; mkdir -p $d/route/pnr; seed $d
ln -s $RD/routed.json $d/route/pnr/soak_routed.json; cp $O/x/xray.sdf $d/route/pnr/soak_xray.sdf
python3 $R/research/tools/inplace/size_io.py cur $R $RD/routed.json $START $d/route/pnr/sizes.vh || echo "$ID cur FAILED"
PD=""; [ -s $d/dip.tsv ] && PD=$d/dip.tsv
for c in slow fast; do
  ( /usr/bin/time -f "ref $c %e s %M KB" -a -o $O/time.txt env SO_R=$R SO_DUMP=$d/dump_$c \
      BD_SKEW_MUXN=${BD_SKEW_MUXN-1} BD_SKEW_E_JOIN=${BD_SKEW_E_JOIN:-} BD_SKEW_E_JOIN_DEPTH=${BD_SKEW_E_JOIN_DEPTH:-1} \
      PYTHONHASHSEED=${PYTHONHASHSEED:-1} CA_FAST=1 BD_SKEW_STEER_SELF=${BD_SKEW_STEER_SELF:-1} CA_JOINAWARE=${CA_JOINAWARE:-1} \
      BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
      $T python3 $N/scratch/m5c/so_dump.py $d/route --corner $c --prefix bridge_i.udut. --out $d/rule_$c ${PD:+--dip $PD} \
      > $d/ca_rule_$c.txt 2>&1 || echo "ref $c FAILED rc=$?" >> $O/time.txt ) &
done; wait
if [ -s $d/rule_slow/sizes.vh ] && [ -s $d/rule_fast/sizes.vh ]; then
  python3 $R/research/tools/auto/merge_rules.py $d/rule $d/rule_slow $d/rule_fast > $d/merge.txt 2>&1
  cp $d/rule/negative_sized.tsv $d/rule/negative_sized.premerge_dip.tsv
  python3 $R/research/tools/signoff_size.py --dip-gate $d $d/rule/negative_sized.tsv $d/dip.tsv > $d/joindip.txt 2>&1 \
    || printf 'J!\t-1\tJ! the join dip gate did not run (see joindip.txt)\tunfixable\n' >> $d/rule/negative_sized.tsv
  cp $d/rule/negative_sized.tsv $d/rule/negative_sized.pre_race.tsv; cp $d/dip.tsv $d/rule/dip.tsv 2>/dev/null
  neg() { tail -n +2 $d/rule/negative_sized.tsv | grep -c . ; }
  n=$(neg)
  # size_step.sh's tail, verbatim but for the paths (DIR -> d/route/pnr and RD, CA -> d, ST -> d)
  if { [ "$n" = 0 ] || [ "$I" -ge 3 ]; } && [ -z "${AUTO_RACE_Z:-}" ]; then
    echo "R!	-1	R! the race check did not run (AUTO_RACE_Z unset)	unfixable" >> $d/rule/negative_sized.tsv; n=$(neg)
  elif { [ "$n" = 0 ] || [ "$I" -ge 3 ]; } && [ -n "${AUTO_RACE_Z:-}" ]; then
    FL=""
    python3 $R/research/tools/race_find.py $RD/routed.json $O/x/arcs.tsv $d/specs 20000 > $d/race.txt 2>&1 || FL="--failed race_find"
    KP=""
    if [ -n "${AUTO_RACE_KAPPA:-}" ]; then
      if python3 $R/research/tools/race_kappa.py $O/x/arcs.tsv $d/specs "$AUTO_RACE_KAPPA" > $d/racek.txt 2>&1
      then KP="--kappa $d/racek.txt $AUTO_RACE_KAPPA"; else FL="$FL --failed race_kappa"; fi
    fi
    python3 $R/research/tools/auto/race_pad.py $d/race.txt "$AUTO_RACE_Z" $d/route/pnr/sizes.vh $d/rule/sizes.vh $d/rule/negative_sized.tsv \
      $KP $FL > $d/race_pad.txt 2>&1 || echo "R!	-1	R! race_pad.py failed	unfixable" >> $d/rule/negative_sized.tsv
    if [ "${AUTO_RACE_KEEP:-0}" = 1 ]; then
      { cat $d/race_lines.txt 2>/dev/null
        grep -oE ' link [A-Za-z0-9_]+:' $d/race.txt | awk '{sub(":", "", $2); print "BD_SZ_BRIDGE_I_UDUT_" toupper($2)}' || true
      } | sort -u > $d/race_lines.new; mv $d/race_lines.new $d/race_lines.txt
    fi
    n=$(neg)
  fi
  python3 $R/research/tools/inplace/size_io.py chains $R $RD/routed.json $d/rule/sizes.vh $d/route/pnr/sizes.vh $d/race_lines.txt > $d/chains.tsv
  if [ "$n" = 0 ]; then echo "clean 0"; else echo "short $n"; fi > $d/status.txt
fi
# (b) / (c) rulec_size --signoff per corner on ref's netsplit.json: tag a = compat semantics, F = flow semantics
for tag in a F; do
  A=(--py-round --line-order cpython --set-order cpython); [ $tag = F ] && A=()
  for c in slow fast; do
    X=$O/cx_${tag}_$c; mkdir -p $X
    /usr/bin/time -f "cx $tag $c %e s %M KB" -a -o $O/time.txt $T $B/rulec_size --signoff $c --xray $d/route/pnr/soak_xray.sdf \
      --json $d/route/pnr/soak_routed.json --sizes $d/route/pnr/sizes.vh --out $X --netsplit $d/rule_$c/netsplit.json \
      --so-dump $X/dump "${A[@]}" --route $d/route --prefix bridge_i.udut. --pad-stall ${CA_PAD_STALL_PS:-10} ${PD:+--dip $PD} > $X.err 2>&1
    echo "cx $tag $c rc $?" >> $O/time.txt
  done
  mkdir -p $O/cx_${tag}_rule; $B/rulec_size --merge $O/cx_${tag}_rule $O/cx_${tag}_slow $O/cx_${tag}_fast > /dev/null 2>&1
done
# (b) / (c) the whole round: rulec_round_compat (c), rulec_round (F)
for tag in c F; do
  BIN=$B/rulec_round_compat; [ $tag = F ] && BIN=$B/rulec_round
  S=$O/rnd_$tag/ST; mkdir -p $S/r$I; seed $S
  ln -s $RD/routed.json $S/r$I/routed.json; cp $O/x/arcs.tsv $S/r$I/arcs.tsv
  /usr/bin/time -f "rnd $tag %e s %M KB" -a -o $O/time.txt $T $BIN --dir $S/r$I --round $I --json $S/r$I/routed.json \
    --xray $O/x/xray.sdf > $O/rnd_$tag.txt 2>&1; echo "rnd $tag rc $?" >> $O/time.txt
done
echo "$ID done $(date -u +%T): step $(cat $O/step/ST/r$I/status.txt 2>/dev/null) ref $(cat $d/status.txt 2>/dev/null) rnd_c $(cat $O/rnd_c/ST/r$I/status.txt 2>/dev/null) rnd_F $(cat $O/rnd_F/ST/r$I/status.txt 2>/dev/null)"
