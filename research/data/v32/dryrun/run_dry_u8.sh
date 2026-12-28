#!/bin/bash
# run_dry_u8.sh -- the dry runs after u8m's adoption and ifconv's landing (helper retime, 2026-12-22 15:4x-16:xx UTC), as
# run_dry.sh's, at heads made by mkvar.sh from research HEAD 2283f552a7 (ifconv LANDED at 72f125bf83 = helper iflanding's
# ba000541; u8m RESULT 42f9e2f848 before it) and research/data/v32/landing_u8/:
#   h8         2283f552a7 + u8_landing.patch + u8_brhash_ifconv.patch                  + v32 for ADOPTED=ifconv
#   neg_hnou8  2283f552a7 (the x8 form not landed)                                      + v32 for ADOPTED=ifconv
#   neg_hnobr  2283f552a7 + u8_landing.patch (brhash's x8 form missing)                 + v32 for ADOPTED=ifconv
# plus v32_check at 2283f552a7 itself: as is (fails on the x8 lines: not landed) and with fingerprints.txt less its x8 lines
# (everything ifconv / M3 / the other candidates pin must hold at the real landing).
# Records: research/data/v32/dryrun/records/at_2283f552a7/.
set -u
DR=/tmp/bot/tmp/retime/dr; D=$(cd "$(dirname "$0")" && pwd); O=${DRYOUT:-$D/records/at_2283f552a7}; RQD=research/data/v32/requests_NOT_FILED
L=$D/../landing_u8; H=2283f552a7
mkdir -p "$O"
dr() { local c=$1 tag=$2 rq=$3 t=$4; shift 4; bash "$D/dryrun.sh" "$DR/$c" "$RQD/$rq.sh" "$t" "$tag" "$@" > "$O/$tag.txt" 2>&1
       echo "$tag: $(grep -h 'status=' "$O/$tag.txt" | tail -1 | cut -c1-200)"; }
specs() { ( cd "$DR/$1" && V32_NOFETCH=1 bash research/data/v32/mk_v32_specs.sh e1 $(cut -f1 research/data/v32/reuse_counts.tsv | grep -v '^#' | sort -u) ) > "$2" 2>&1; tail -4 "$2"; }
[ "${SKIP_MK:-0}" = 1 ] || {
  bash $DR/mkvar.sh h8 $H ifconv "" $L/u8_landing.patch $L/u8_brhash_ifconv.patch
  bash $DR/mkvar.sh neg_hnou8 $H ifconv ""
  bash $DR/mkvar.sh neg_hnobr $H ifconv "" $L/u8_landing.patch; }
# v32_check at the landing commit itself (neg_hnou8 is 2283f552a7 + research/data/v32 + the stubs, nothing else)
( cd $DR/neg_hnou8 && export TMPDIR=/tmp/bot/tmp/retime && . research/data/v32/v32_code.sh && echo "as is: $(v32_check; echo rc=$?)"
  cp research/data/v32/fingerprints.txt /tmp/bot/tmp/retime/fp_full.txt
  grep -v 'frontend_u8\|u8:x8' /tmp/bot/tmp/retime/fp_full.txt > research/data/v32/fingerprints.txt
  echo "less the x8 lines ($(grep -c . research/data/v32/fingerprints.txt) lines): $(v32_check; echo rc=$?)"
  cp /tmp/bot/tmp/retime/fp_full.txt research/data/v32/fingerprints.txt ) > "$O/v32check_at_2283f552a7.txt" 2>&1; cat "$O/v32check_at_2283f552a7.txt"
specs h8 "$O/specs_e1.txt"
diff <(grep -v '^#' $DR/h8/research/data/v32/edge_tasks.txt) <(grep -v '^#' $D/../edge_tasks.txt) > /dev/null && echo "h8's edge_tasks.txt = the committed draft's" || echo "h8's edge_tasks.txt DIFFERS from the draft's"
dr h8 e1v_t1 v32e1_v 1; dr h8 e1v_t5 v32e1_v 5; dr h8 e1s_t1 v32e1_s 1; dr h8 d_t1_checks v32d 1 TC=/nonexistent; dr h8 d_t5_checks v32d 5 TC=/nonexistent
# negatives: each must FLOW-FAIL in v32_check
dr neg_hnou8 neg_e1v_t1_x8_not_landed v32e1_v 1
dr neg_hnobr neg_e1v_t1_no_brhash_x8 v32e1_v 1
# set f (one form per task, v32_build.sh): no ADOPTED set makes such a line, so four were appended BY HAND to h8's
# tasks_build.txt (uncommitted), with a stand-in v32b request (the body line only); task 4 expects a wrong x8 netlist
H8=$DR/h8; cp $D/../v32_build.sh $D/../mk_v32_specs.sh $D/../v32_edge.sh $H8/research/data/v32/
printf '#!/bin/bash\n#CLUSTER array=1-4 cores=2 mem=16G time=720\n# LOCAL DRY-RUN STAND-IN (helper retime): set f (one form per task) lines appended by hand to tasks_build.txt\nRQ=v32b exec bash research/data/v32/v32_build.sh\n' > $H8/$RQD/v32b.sh
printf 'varshift 3 f x2 x2:a4686053\nvarshift 3 f u4 u4:4169f374\nvarshift 3 f u8 u8:382be502\nvarshift 3 f u8 u8:deadbeef\n' >> $H8/research/data/v32/tasks_build.txt
for t in 1 2 3; do dr h8 f_t${t}_varshift_s3 v32b $t; done; dr h8 neg_f_t4_varshift_u8_wrong_md5 v32b 4
