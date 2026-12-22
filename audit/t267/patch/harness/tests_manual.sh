#!/bin/bash
# tests_manual.sh -- targeted cases (flip control, seeding, rebuilt route, cache anomalies, a simulator killed alone).
# One line per case -> results/manual.tsv: id, expectation, compare.py line (or rc / log check).
set -uo pipefail
H=$(cd "$(dirname "$0")" && pwd); T=$H/../tables; RUN=/tmp/bot/t267/patch/runs/manual; OUTF=$H/../results/manual.tsv
mkdir -p $RUN; : > $OUTF
STA0="7000.0 6990.0 9000.0 5500.1 5517.3"; STAB="7000.0 6990.0 9000.0 5500.1 5517.4"; STAC="7600.0 7590.0 9800.0 5990.2 6012.9"
rc() { cat "$1/hk$(cat "$1/last")/rc"; }
ref() { rm -rf "$RUN/$1"; shift; env "$@" VAR=patched RESUME1=0 KILLS= "$H/run_case.sh" "$RUN/$1" > /dev/null 2>&1; }
case_() {  # id expect ref -- env...
  local id=$1 ex=$2 rf=$3; shift 3; rm -rf "$RUN/$id"; env "$@" "$H/run_case.sh" "$RUN/$id" > /dev/null 2>&1
  echo -e "$id\t$ex\t$("$H/compare.py" "$RUN/$id" "$RUN/$rf" | cut -f2-)\tkilled=$(cat "$RUN/$id"/hk*/killed 2>/dev/null | sed 's/KILLED at event //' | tr '\n' '|')" >> $OUTF
}
# references
rm -rf $RUN/ref_t03; env VT=$T/t03_meta12.py JS=4 VAR=patched RESUME1=0 $H/run_case.sh $RUN/ref_t03 > /dev/null 2>&1
rm -rf $RUN/ref_t09g1B; env VT=$T/t09_gen.py JS=4 GENS=1 STAS="$STAB" VAR=patched RESUME1=0 $H/run_case.sh $RUN/ref_t09g1B > /dev/null 2>&1
rm -rf $RUN/ref_t09g1C; env VT=$T/t09_gen.py JS=4 GENS=1 STAS="$STAC" VAR=patched RESUME1=0 $H/run_case.sh $RUN/ref_t09g1C > /dev/null 2>&1
B="VT=$T/t03_meta12.py JS=4"
# --- flip control: start 1 killed at its flip judge (every row made), then the carried sweep loses logs / mem dirs / gets a wrong log
case_ f1_nologs "EQUAL, 1 fliprun" ref_t03 $B KPAT_0=judge_flip 'PRE_1=rm -f *.log'
case_ f2_nomem "EQUAL, 1 fliprun" ref_t03 $B KPAT_0=judge_flip 'PRE_1=rm -rf mem_*'
case_ f3_badlog "EQUAL, 1 fliprun" ref_t03 $B KPAT_0=judge_flip 'PRE_1=for f in p*_m0.log; do sed -i "s/ DONE$/ HANG/" $f; done'
case_ f4_keep "EQUAL, 0 fliprun" ref_t03 $B KPAT_0=judge_flip
# kill INSIDE the fliprun (start 2) / at the flip judge after a rerun / in two successive fliprun reruns
case_ f5_kill_in_fliprun "EQUAL, fliprun redone" ref_t03 $B KPAT_0=judge_flip 'PRE_1=rm -f *.log' 'KPAT_1=vvp_start [0-9]+ 0 fliprun'
case_ f6_kill_at_flipjudge_after_rerun "EQUAL, fliprun redone" ref_t03 $B KPAT_0=judge_flip 'PRE_1=rm -f *.log' 'KPAT_1=judge_flip .*fliprun'
case_ f7_kill_in_fliprun_twice "EQUAL" ref_t03 $B KPAT_0=judge_flip 'PRE_1=rm -f *.log' 'KPAT_1=vvp_start [0-9]+ 0 fliprun' 'KPAT_2=vvp_start [0-9]+ 0 fliprun'
case_ f8_kill_at_have_judge "EQUAL" ref_t03 $B KPAT_0=judge_flip 'KPAT_1=judge sweep/p4840_m0'
case_ f9_kill_at_sort "EQUAL" ref_t03 $B KPAT_0=sort KPAT_1=sort
# --- seeding (DYN38_SEED_ROWS + DYN38_SEED_STA) from a "farm result" = the reference's sweep_sorted.tsv
SR=$RUN/ref_t03/out0/sweep/sweep_sorted.tsv; grep -P '^\d+\t0\t' $SR > $RUN/seed_m0.tsv
case_ s1_seed_all "EQUAL, 0 sweep runs, 1 fliprun" ref_t03 $B "SEED_ROWS=$SR" "SEED_STA=$STA0"
case_ s2_seed_meta0 "EQUAL, runs = META 1/2 only" ref_t03 $B "SEED_ROWS=$RUN/seed_m0.tsv" "SEED_STA=$STA0"
case_ s3_seed_killed "EQUAL (seed re-read each start)" ref_t03 $B "SEED_ROWS=$RUN/seed_m0.tsv" "SEED_STA=$STA0" KILLS="60 30"
for v in "7000.0 6990.0 9000.0 5500.1 5517.30" "7000.0 6990.0 9000.0 5500.1 5517.4" "7000.0  6990.0 9000.0 5500.1 5517.3" \
         "$(echo "$STA0" | tr ' ' '\t')" "$STA0 " "7000 6990.0 9000.0 5500.1 5517.3" ""; do
  id=s4_refuse_$(echo "$v" | md5sum | cut -c1-6); rm -rf $RUN/$id
  env $B SEED_ROWS=$SR SEED_STA="$v" $H/run_case.sh $RUN/$id > /dev/null 2>&1
  echo -e "$id\trefused (rc 1, no run)\trc=$(rc $RUN/$id) runs=$(cat $RUN/$id/hk0/ledger 2>/dev/null | wc -l) msg=$(grep -c 'DYN38_SEED_ROWS refused' $RUN/$id/log0) seed_sta='$(echo "$v" | cat -A | tr -d '\n')'" >> $OUTF
done
# seed rows from ANOTHER route whose 5 STA strings are equal (t09 gen 1 rows, route gen 0): accepted, silently
rm -rf $RUN/ref_t09g1A; env VT=$T/t09_gen.py JS=4 GENS=1 VAR=patched RESUME1=0 $H/run_case.sh $RUN/ref_t09g1A > /dev/null 2>&1
case_ s5_seed_other_route_same_sta "accepted (STA equal): DIFFERS from route gen 0" ref_t03 VT=$T/t09_gen.py JS=4 GENS=0 "SEED_ROWS=$RUN/ref_t09g1A/out0/sweep/sweep_sorted.tsv" "SEED_STA=$STA0"
# --- a rebuilt route (different STA, different verdicts) re-using OUT/sweep: nothing in edge38.sh stops it (the farm wrappers'
#     route-md5 gate does)
case_ r1_route_B_small_sta_change "DIFFERS (no check)" ref_t09g1B VT=$T/t09_gen.py JS=4 KILLS=150 GENS="0 1" "STAS=$STA0;$STAB"
case_ r2_route_B_inplace "DIFFERS (no check)" ref_t09g1B VT=$T/t09_gen.py JS=4 KILLS=150 GENS="0 1" "STAS=$STA0;$STAB" MODE=inplace
case_ r3_route_C_big_sta_change "DIFFERS or EQUAL by luck" ref_t09g1C VT=$T/t09_gen.py JS=4 KILLS=150 GENS="0 1" "STAS=$STA0;$STAC"
# --- cache anomalies (start 1 killed at event 150, the carried sweep edited)
case_ c1_dup_rows "EQUAL" ref_t03 $B KILLS=150 'PRE_1=cat sweep.tsv sweep.tsv > x && mv x sweep.tsv'
case_ c2_conflict "refused (rc 1)" ref_t03 $B KILLS=150 'PRE_1=awk -F"\t" -v OFS="\t" "NR==1{\$3 = (\$3 == \"PASS\" ? \"FAIL\" : \"PASS\"); print}" sweep.tsv >> sweep.tsv'
case_ c3_conflict_wall_only "EQUAL" ref_t03 $B KILLS=150 'PRE_1=awk -F"\t" -v OFS="\t" "NR==1{\$13 = 99999; print}" sweep.tsv >> sweep.tsv'
case_ c4_error_row "DIFFERS: an ERROR row is a cached FAIL" ref_t03 $B KILLS=150 'PRE_1=printf "4840\t2\tERROR\t\t\t\t\t\t\t\t\t\t7\n" >> sweep.tsv'
case_ c5_truncated_row "DIFFERS: truncated row taken" ref_t03 $B KILLS=150 'PRE_1=printf "4840\t2\tPA" >> sweep.tsv'
case_ c6_key_format "DIFFERS: 4840.0 row not seen as a conflict" ref_t03 $B KILLS=150 'PRE_1=printf "4840.0\t2\tFAIL\t10\t9\t1\t0\t0\t0\t0\t0\t10\t3\n" >> sweep.tsv'
case_ c7_alien_rows "EQUAL" ref_t03 $B KILLS=150 'PRE_1=printf "4841\t2\tFAIL\t10\t9\t1\t0\t0\t0\t0\t0\t10\t3\n4840\t3\tFAIL\t10\t9\t1\t0\t0\t0\t0\t0\t10\t3\n" >> sweep.tsv'
case_ c8_cache_only "EQUAL (rows only in cache.tsv)" ref_t03 $B KILLS="150 40"
# --- a simulator killed ALONE (OOM-style) at (4840, 2): sweep38 writes an ERROR row; the search goes on; later kill + resume
rm -rf $RUN/ref_t03_oom; env VT=$T/t03_meta12.py JS=4 VAR=patched RESUME1=0 HK_VVPDIE="4840 2" $H/run_case.sh $RUN/ref_t03_oom > /dev/null 2>&1
echo -e "o0_ref_with_oom\t(uninterrupted, same OOM)\t$(tail -1 $RUN/ref_t03_oom/out0/edge.txt | cut -f8-15 | tr '\t' ' ') vs no-OOM $(tail -1 $RUN/ref_t03/out0/edge.txt | cut -f8-15 | tr '\t' ' ')" >> $OUTF
case_ o1_oom_then_resume "EQUAL to the OOM run, DIFFERS from no-OOM" ref_t03_oom $B HK_VVPDIE="4840 2" KILLS="230"
