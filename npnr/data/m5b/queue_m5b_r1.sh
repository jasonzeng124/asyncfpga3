#!/usr/bin/env bash
# (queue_m5b_r1.sh: queue_m5b_u.sh plus the R1 lanes tm_pR1 / tm_cR1 / tm_fR1 at runs/m5b/resR1 = a3cb05fa07 + R1 1-3, with tc/m5b / tc/m5bc built from npnr-m5b's R1 commits,
#  and the review tests tm_xuR1 tm_xnR1 tm_cmdR1 tm_bcR1 tm_bsR1: see their cases)
# queue_m5b.sh LANE... -- M5b's in-place lanes, one after the other (each under the desktop's lock, lane_m5b.sh), with
# research f095e385ee (runs/m5b/res, its size_step.sh unpatched, md5 fec178b0).  After each lane: cmp_round.py (M5b's:
# + verdict.tsv) against its Python-step baseline, and the fallbacks counted in pnr.log.  Log runs/m5b/queue.log.
#   cl_p / hn_p / tm_p  countloop s1 / horner s2 x8 / test_memory_10 s2: the Python step at f095e385ee (tc/m5, M5's flow
#                       build, NEXTPNR_SIZER_INPROC unset: nextpnr runs size_step.sh) -- the baselines
#   cl_c / hn_c / tm_c  tc/m5bc (the harness build), in-process         check 3 vs the baseline
#   cl_f / hn_f / tm_f  tc/m5b (the flow build), in-process             check 3's flow lanes vs the baseline
#   cl_u                tc/m5b, NEXTPNR_SIZER_INPROC unset              check 4 vs cl_p
# A115 (research a3cb05fa07, runs/m5b/res115; tc/m5b / tc/m5bc rebuilt with the A115 port): the same lanes with the suffix
# A -- tm_pA / hn_pA (the Python step at a3cb05fa07, tc/m5), tm_cA tm_fA vs tm_pA, hn_cA hn_fA vs hn_pA, and cl_cA cl_fA
# cl_uA vs cl_p (research f095e385ee: A115 changes nothing in a design without a RAM, which countloop is: no uco line)
D=$HOME/dev2/proj/afpga-npnr; cd "$D" || exit 1
RES=runs/m5b/res; RA=runs/m5b/res115; Q=runs/m5b/queue.log
CL=repo/npnr/data/cyc/specs/countloop_s1.spec; HN=runs/rcsz/specs/horner_s2.spec
TM=$RES/research/data/suite/board/tree/test_memory_10_s2.spec; TMA=$RA/research/data/suite/board/tree/test_memory_10_s2.spec
IP=NEXTPNR_SIZER_INPROC=1
RR=runs/m5b/resR1; TMR=$RR/research/data/suite/board/tree/test_memory_10_s2.spec
SZ=lane/sizer
for L in "$@"; do
  case $L in
    cl_p) a=($CL cl_p tc/m5 $RES); base=;;
    hn_p) a=($HN hn_p tc/m5 $RES); base=;;
    tm_p) a=($TM tm_p tc/m5 $RES); base=;;
    cl_c) a=($CL cl_c tc/m5bc $RES $IP); base=runs/m5b/cl_p/$SZ/bq_countloop_1;;
    cl_f) a=($CL cl_f tc/m5b $RES $IP); base=runs/m5b/cl_p/$SZ/bq_countloop_1;;
    cl_u) a=($CL cl_u tc/m5b $RES); base=runs/m5b/cl_p/$SZ/bq_countloop_1;;
    hn_c) a=($HN hn_c tc/m5bc $RES $IP); base=runs/m5b/hn_p/$SZ/bq_horner_2;;
    hn_f) a=($HN hn_f tc/m5b $RES $IP); base=runs/m5b/hn_p/$SZ/bq_horner_2;;
    tm_c) a=($TM tm_c tc/m5bc $RES $IP); base=runs/m5b/tm_p/$SZ/bq_test_memory_10_2;;
    tm_f) a=($TM tm_f tc/m5b $RES $IP); base=runs/m5b/tm_p/$SZ/bq_test_memory_10_2;;
    tm_pA) a=($TMA tm_pA tc/m5 $RA); base=;;
    tm_cA) a=($TMA tm_cA tc/m5bc $RA $IP); base=runs/m5b/tm_pA/$SZ/bq_test_memory_10_2;;
    tm_fA) a=($TMA tm_fA tc/m5b $RA $IP); base=runs/m5b/tm_pA/$SZ/bq_test_memory_10_2;;
    cl_cA) a=($CL cl_cA tc/m5bc $RA $IP); base=runs/m5b/cl_p/$SZ/bq_countloop_1;;
    cl_fA) a=($CL cl_fA tc/m5b $RA $IP); base=runs/m5b/cl_p/$SZ/bq_countloop_1;;
    cl_uA) a=($CL cl_uA tc/m5b $RA); base=runs/m5b/cl_p/$SZ/bq_countloop_1;;
    tm_uA) a=($TMA tm_uA tc/m5b $RA); base=runs/m5b/tm_pA/$SZ/bq_test_memory_10_2;;
    tm_pR1) a=($TMR tm_pR1 tc/m5 $RR); base=;;
    tm_cR1) a=($TMR tm_cR1 tc/m5bc $RR $IP); base=runs/m5b/tm_pR1/$SZ/bq_test_memory_10_2;;
    tm_fR1) a=($TMR tm_fR1 tc/m5b $RR $IP); base=runs/m5b/tm_pR1/$SZ/bq_test_memory_10_2;;
    # the review of npnr-v34 (scratch/review/REVIEW.md), at npnr-m5b's review commit (tc/m5bc: compat, so a route that
    # fell back to the step is byte-comparable with tm_pR1's)
    tm_cR1f) a=($TMR tm_cR1f tc/m5bc $RR $IP); base=runs/m5b/tm_pR1/$SZ/bq_test_memory_10_2;;   # the final commit's builds
    tm_fR1f) a=($TMR tm_fR1f tc/m5b $RR $IP); base=runs/m5b/tm_pR1/$SZ/bq_test_memory_10_2;;
    tm_xuR1) a=($TMR tm_xuR1 tc/m5bc $RR $IP XRAY_RC_NEGCTL=unresolved); base=runs/m5b/tm_pR1/$SZ/bq_test_memory_10_2;;
    tm_xnR1) a=($TMR tm_xnR1 tc/m5bc $RR $IP XRAY_RC_NEGCTL=noconn); base=runs/m5b/tm_pR1/$SZ/bq_test_memory_10_2;;
    tm_cmdR1) a=($TMR tm_cmdR1 tc/m5bc $RR $IP M5B_REBUILD=$D/scratch/m5b/rebuild_variant_ip_cmd.sh M5B_SIZER_CMD=$D/scratch/m5b/size_step_wrap.sh); base=runs/m5b/tm_pR1/$SZ/bq_test_memory_10_2;;
    tm_bcR1) a=($TMR tm_bcR1 tc/m5b $RR M5B_REBUILD=$D/scratch/m5b/rebuild_variant_ip_cmd.sh M5B_SIZER_CMD=$D/scratch/m5b/size_step_wrap.sh M5B_WRAP=badchains); base=;;
    tm_bsR1) a=($TMR tm_bsR1 tc/m5b $RR M5B_REBUILD=$D/scratch/m5b/rebuild_variant_ip_cmd.sh M5B_SIZER_CMD=$D/scratch/m5b/size_step_wrap.sh M5B_WRAP=badstatus); base=;;
    hn_pA) a=($HN hn_pA tc/m5 $RA); base=;;
    hn_cA) a=($HN hn_cA tc/m5bc $RA $IP); base=runs/m5b/hn_pA/$SZ/bq_horner_2;;
    hn_fA) a=($HN hn_fA tc/m5b $RA $IP); base=runs/m5b/hn_pA/$SZ/bq_horner_2;;
    *) echo "== $(date -u +%FT%TZ) unknown lane $L" >> $Q; continue;;
  esac
  echo "== $(date -u +%FT%TZ) $L start: ${a[*]}" >> $Q
  scratch/m5b/lane_m5b.sh "${a[@]}" > runs/m5b/$L.out 2>&1
  echo "== $(date -u +%FT%TZ) $L rc $?: $(grep '^final' runs/m5b/$L/info.txt); $(tail -1 runs/m5b/$L/time.txt 2>/dev/null)" >> $Q
  echo "   fallbacks: $(grep -c 'IN-PROCESS ROUND FAILED' runs/m5b/$L/pnr.log 2>/dev/null); $(grep -m1 'M5 in-process rounds:' runs/m5b/$L/pnr.log 2>/dev/null | sed 's/.*sizer: //')" >> $Q
  S=$(ls -d runs/m5b/$L/$SZ/bq_* 2>/dev/null | head -1)
  if [ -n "$base" ] && [ -n "$S" ]; then
    python3 scratch/m5b/cmp_round.py "$base" "$S" > runs/m5b/$L.cmp 2>&1
    k=$(basename "$S" | sed 's/^bq_//; s/_[0-9]*$//')
    { echo "final base: $(scratch/m5/final_md5.sh "$(dirname "$base")/../hw/$(basename "$base")" "$k")"
      echo "final $L:  $(scratch/m5/final_md5.sh "runs/m5b/$L/lane/hw/$(basename "$S")" "$k")"; } >> runs/m5b/$L.cmp
    echo "   cmp vs $base: $(grep '^VERDICT' runs/m5b/$L.cmp)" >> $Q; tail -2 runs/m5b/$L.cmp | sed 's/^/   /' >> $Q
  fi
done
echo "== $(date -u +%FT%TZ) queue done: $*" >> $Q
