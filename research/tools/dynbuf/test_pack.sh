#!/bin/bash
# test_pack.sh [MODE] -- packed Dynamatic route requests (mkreq.py --pack, req/pack_wrap.sh, supersede.py's packed
# mapping; helper dynpack 2026-12-24, weekly review 12-24 part 3a: "pack 8-16 rows per task, cores=1").
# Fixture: WAVE rows (mkreq.py) of 11 rows, 3 x8 (kx1-kx3, form u8) and 8 x2 (k4, k5a, k6fail, k7hang, k8nores, k9, ka10,
# kb11), REQ_TIME=20, REQ_TIME_X8=50, --pack 4.
#   M1  two parts: dynbuf_tpa = task 1 (rows 1-4: an x8 row -> mem 32G, time 3 x 50 + 20 + 2 = 172), dynbuf_tpb = tasks 2-3
#       (rows 5-11, 16G, time 4 x 20 + 2 = 82); cores=1; a PACK=4 line; ROWMIN [1]=50 .. [4]=20 / [5]=20 .. [11]=20
#   M2  the body between the heredoc lines = req/route_body.sh with its placeholders filled, byte for byte, and = the
#       body of the UNPACKED request of the same part name (the same wave without --pack)
#   M3  row_times_<wave>.tsv: each row's own minutes -> ROWMIN and the task time (sum + 2)
#   N1  NEG --pack 1 / --pack 17: exit 1, nothing written;  N2 NEG a task over 720 min: exit 1;  N3 NEG row_times
#       missing a row: exit 1
# Wrapper run (dynbuf_tpb tasks 2 and 3, the body replaced by a stub that records the checkout it starts from, then
# dirties a tracked file, adds an untracked file and rewrites build/frontend, as a VAL row does; row 7's limit set to
# 0.05 min), in a scratch git checkout:
#   E1  rows 5-8 / 9-11 in r<row>/: r5 OK, r6 NO-CHECK (body exit 1: the next row still runs), r7 FLOW-FAILED
#       reason=row-timeout-0.05min with its identity, r8 FLOW-FAILED reason=row-left-no-result.txt..., r9-r11 OK
#   E2  every row started from the task's starting checkout (the stub's record = the one taken before the task)
#   E3  after the task the checkout is as it started (git status, a.txt, build/frontend)
#   E4  pack.txt: one line per row with its status;  E5 a file 3 levels down (r5/d1/d2/x) copied up as r5/d1/d2__x
#   N4  NEG: the same task with the restore switched off: rows see the previous row's changes (E2's check fails)
# Collect (supersede.py --requests, the packed request file; results = the wrapper's OUT per task):
#   C1  one row dir per routes row, in row order (res/dynbuf_tpb/2/r5 .. 3/r11); collect_cols.py on them: 4 OK rows with
#       sta_so_slow 1000 x row (k5a 5000, k9 9000, ka10 10000, kb11 11000), 3 refusals (k6fail, k7hang, k8nores)
#   C2  a packed rerun (dynbuf_tpbr, task 2 r6 OK) replaces row 6's NO-CHECK
#   N5  NEG rows r9 / r10 of task 3 swapped: exit 1 (identity);  N6 NEG r9 inside task 2's dir: exit 1 (not its rows);
#   N7  NEG a result.txt in a packed task's own dir: exit 1
# MODE head: HEAD's supersede.py (git show HEAD:..., before the packed mapping) for C1 / C2 -> FAILS before the patch lands;
#      patched (default): this checkout's -> must PASS
set -uo pipefail
MODE=${1:-patched}
T=$(cd "$(dirname "$0")/../../.." && pwd)
W=$(mktemp -d "${TMPDIR:-/tmp}/tpk.XXXXXX"); O=$T/research/data/dynbuf/zz_test_pack_$$; trap 'rm -rf "$W" "$O"' EXIT
MQ=research/tools/dynbuf/mkreq.py SUP=$T/research/tools/dynbuf/supersede.py CC=$T/research/tools/static/collect_cols.py
[ "$MODE" = head ] && { git -C "$T" show HEAD:research/tools/dynbuf/supersede.py > "$W/sup_head.py" || exit 1; SUP=$W/sup_head.py; }
bad=0; ok() { echo "PASS $1"; }; no() { echo "FAIL $1"; bad=1; }
mkdir -p "$O" "$W/plc" "$W/req" "$W/requ"
RTREL=research/data/dynbuf/zz_test_pack_$$/routes_tp.tsv
printf '# kf\tkernel\tform\tfront\tfixroot\tmanifest\tenv\tset\n' > "$O/scope.tsv"
printf '# placements (empty)\n' > "$W/plc/placements.tsv"; printf '# kernel\tfront\tform\treason\n' > "$W/plc/refused.tsv"
KS="kx1:u8 kx2:u8 kx3:u8 k4:x2 k5a:x2 k6fail:x2 k7hang:x2 k8nores:x2 k9:x2 ka10:x2 kb11:x2"
{ echo $'# n\tkernel\tseed\tform\tfront\tmanifest\tenv\tref_sta_ps\tref_edge_ps\ttables'; i=0
  for kf in $KS; do i=$((i + 1)); printf '%d\t%s\t2\t%s\tfront_milp/front__fpga20_4\tm\t-\t-\t-\tdynbuf_pick:fpga20:4\n' $i ${kf%%:*} ${kf#*:}; done; } > "$W/rows.tsv"
for kf in $KS; do echo "0123  ./front_milp/front__fpga20_4/${kf%%:*}/hw.mlir"; done > "$O/fronts_manifest.sha256"
printf 'STHEAD\tx\nSTRESULT\tx\nSTTIME\tx\nSTRSS\tx\nMANDATE\tx\nSTWHO\tx\n' > "$O/header_vars.txt"
printf 'ROWSWHY\tthe test fixture\nPRED\tnone\nKNOWN\tnone\n' > "$O/header_vars_tp.txt"
mq() {  # mq REQDIR ARGS...
  local d=$1; shift
  ( cd "$T" && R=$T REQ_TIME=20 REQ_TIME_X8=50 python3 $MQ rows "$O/scope.tsv" "$W/plc/placements.tsv" "$O" "$d" "$W/rows.tsv" --wave-name tp "$@" ) > "$W/mq.log" 2>&1; }
cl() { sed -n 2p "$1"; }
mq "$W/requ"; rcu=$?
mq "$W/req" --pack 4; rc=$?
A=$W/req/dynbuf_tpa.sh B=$W/req/dynbuf_tpb.sh
[ $rc = 0 ] && [ $rcu = 0 ] && [ "$(ls "$W/req" | tr '\n' ' ')" = "dynbuf_tpa.sh dynbuf_tpb.sh " ] \
  && [ "$(cl "$A")" = "#CLUSTER array=1-1 cores=1 mem=32G time=172" ] && [ "$(cl "$B")" = "#CLUSTER array=2-3 cores=1 mem=16G time=82" ] \
  && grep -qx "PACK=4" "$B" && grep -qx "ROWMIN=(\[1\]=50 \[2\]=50 \[3\]=50 \[4\]=20)" "$A" \
  && grep -qx "ROWMIN=(\[5\]=20 \[6\]=20 \[7\]=20 \[8\]=20 \[9\]=20 \[10\]=20 \[11\]=20)" "$B" && ! grep -q '@[A-Z]*@' "$A" "$B" \
  && ok "M1 parts by task: tpa task 1 (x8 row -> 32G, 172 min), tpb tasks 2-3 (16G, 82 min), cores=1, PACK=4, ROWMIN" \
  || no "M1 rc=$rc/$rcu $(ls "$W/req" | tr '\n' ' ') '$(cl "$A" 2>/dev/null)' '$(cl "$B" 2>/dev/null)' ($(tail -1 "$W/mq.log"))"
body() { awk '/^ROUTE_ROW_BODY_EOF$/ {f=0} f {print} /<<.ROUTE_ROW_BODY_EOF.$/ {f=1}' "$1"; }
sed -e "s|@NAME@|dynbuf_tpb|g" -e "s|@ROUTES@|$RTREL|g" -e "s|@FMS@|research/data/dynbuf/zz_test_pack_$$/fronts_manifest.sha256|g" \
  "$T/research/tools/dynbuf/req/route_body.sh" > "$W/body_want.sh"
sed -n '/^NAME=dynbuf_tpb$/,$p' "$W/requ/dynbuf_tpb.sh" > "$W/body_unpacked.sh"
body "$B" > "$W/body_packed.sh"
cmp -s "$W/body_packed.sh" "$W/body_want.sh" && cmp -s "$W/body_packed.sh" "$W/body_unpacked.sh" \
  && ok "M2 the packed body = route_body.sh filled = the unpacked request's body, byte for byte ($(wc -l < "$W/body_packed.sh") lines)" \
  || no "M2 packed body differs (vs template: $(cmp "$W/body_packed.sh" "$W/body_want.sh" 2>&1 | head -1); vs unpacked: $(cmp "$W/body_packed.sh" "$W/body_unpacked.sh" 2>&1 | head -1))"
{ echo "# kernel seed form front minutes why"; i=0; for kf in $KS; do i=$((i + 1)); printf '%s\t2\t%s\tfront_milp/front__fpga20_4\t%d\tt\n' ${kf%%:*} ${kf#*:} $((i + 4)); done; } > "$O/row_times_tp.tsv"
rm -f "$W/req"/*; mq "$W/req" --pack 4; rc=$?
[ $rc = 0 ] && [ "$(cl "$A")" = "#CLUSTER array=1-1 cores=1 mem=32G time=28" ] && [ "$(cl "$B")" = "#CLUSTER array=2-3 cores=1 mem=16G time=44" ] \
  && grep -qx "ROWMIN=(\[5\]=9 \[6\]=10 \[7\]=11 \[8\]=12 \[9\]=13 \[10\]=14 \[11\]=15)" "$B" \
  && ok "M3 row_times_tp.tsv: per-row ROWMIN, task time = sum + 2 (tpa 5+6+7+8+2 = 28, tpb max(9+10+11+12, 13+14+15) + 2 = 44)" \
  || no "M3 rc=$rc '$(cl "$A")' '$(cl "$B")' ($(tail -1 "$W/mq.log"))"
for n in 1 17; do rm -f "$W/req"/*; mq "$W/req" --pack $n; r=$?; [ $r = 1 ] && [ -z "$(ls "$W/req")" ] || { no "N1 --pack $n rc=$r"; continue; }; done
[ $bad = 0 ] && ok "N1 NEG --pack 1 / 17: exit 1, nothing written"
sed -i 's/\t15\tt$/\t700\tt/' "$O/row_times_tp.tsv"; rm -f "$W/req"/*; mq "$W/req" --pack 4; r=$?
[ $r = 1 ] && grep -q "> 720" "$W/mq.log" && [ -z "$(ls "$W/req")" ] && ok "N2 NEG a task of 13+14+700+2 min: exit 1 (> 720)" || no "N2 rc=$r ($(tail -1 "$W/mq.log"))"
sed -i '$d' "$O/row_times_tp.tsv"; rm -f "$W/req"/*; mq "$W/req" --pack 4; r=$?
[ $r = 1 ] && grep -q "has no minutes" "$W/mq.log" && ok "N3 NEG row_times missing a row: exit 1" || no "N3 rc=$r ($(tail -1 "$W/mq.log"))"
rm -f "$O/row_times_tp.tsv" "$W/req"/*; mq "$W/req" --pack 4
# ---- the wrapper, run with a stub body in a scratch checkout
G=$W/repo; mkdir -p "$G/$(dirname $RTREL)" "$G/build/frontend/x/comp"
cp "$O/routes_tp.tsv" "$G/$RTREL"; echo "tracked" > "$G/a.txt"; echo "build/" > "$G/.gitignore"; echo "farm fixture" > "$G/build/frontend/x/comp/f.txt"
( cd "$G" && git init -q && git add -A && git -c user.name=t -c user.email=t@t commit -qm fixture ) || exit 1
cat > "$W/stub.sh" <<EOF
RT=$RTREL
set -uo pipefail
IFS=\$'\\t' read -r _ K S F FR _ < <(grep -v '^#' "\$RT" | awk -F'\\t' -v n="\$TASK" '\$1 == n')
{ git status --porcelain; md5sum < a.txt; ls -R build/frontend; cat build/frontend/x/comp/f.txt; } | md5sum | cut -c1-12 > "\$OUT/seen.txt"
echo "dirty by \$TASK" >> a.txt; echo x > "new_\$TASK.txt"; echo "val \$TASK" > build/frontend/x/comp/f.txt; mkdir -p build/frontend/y\$TASK
mkdir -p "\$OUT/d1/d2/d3"; echo deep > "\$OUT/d1/d2/x"; echo deeper > "\$OUT/d1/d2/d3/y"
case \$K in
  k7hang) sleep 300;;
  k8nores) exit 0;;
  k6fail) echo "status=NO-CHECK reason=REBUILD-FAILED kernel=\$K seed=\$S form=\$F front=\$FR" > "\$OUT/result.txt"; exit 1;;
esac
echo "status=OK kernel=\$K seed=\$S form=\$F front=\$FR" > "\$OUT/result.txt"
printf 'kernel\\tseed\\tsta_so_slow\\n%s\\t%s\\t%s\\n' "\$K" "\$S" "\$((1000 * TASK))" > "\$OUT/cols.tsv"
cat "\$OUT/result.txt"
EOF
stubify() {  # stubify REQ OUTREQ: the packed request with the stub as its row body and row 7's limit at 0.05 min
  awk -v s="$W/stub.sh" '/^ROUTE_ROW_BODY_EOF$/ {f=0} /<<.ROUTE_ROW_BODY_EOF.$/ {print; while ((getline l < s) > 0) print l; f=1; next} !f {print}' "$1" \
    | sed 's/\[7\]=20/[7]=0.05/' > "$2"; }
stubify "$B" "$W/tpb_stub.sh"
start=$( cd "$G" && { git status --porcelain; md5sum < a.txt; ls -R build/frontend; cat build/frontend/x/comp/f.txt; } | md5sum | cut -c1-12 )
for t in 2 3; do ( cd "$G" && TASK=$t OUT=$W/out$t RUNS=$W/runs$t bash "$W/tpb_stub.sh" > "$W/run$t.log" 2>&1 ); mkdir -p "$W/out$t"; done
st() { head -1 "$W/out$1/r$2/result.txt" 2>/dev/null | cut -d' ' -f1-2; }
[ "$(st 2 5)" = "status=OK kernel=k5a" ] && [ "$(st 2 6)" = "status=NO-CHECK reason=REBUILD-FAILED" ] \
  && grep -qx "status=FLOW-FAILED reason=row-timeout-0.05min kernel=k7hang seed=2 form=x2 front=front_milp/front__fpga20_4" "$W/out2/r7/result.txt" 2>/dev/null \
  && [ "$(st 2 8)" = "status=FLOW-FAILED reason=row-left-no-result.txt(rc=0)" ] && [ "$(st 3 9)" = "status=OK kernel=k9" ] \
  && [ "$(st 3 11)" = "status=OK kernel=kb11" ] && [ ! -e "$W/out2/r9" ] && [ ! -e "$W/out3/r8" ] \
  && ok "E1 r5 OK, r6 NO-CHECK, r7 row-timeout (identity kept), r8 no result.txt, r9-r11 OK in task 3; no row outside its task" \
  || no "E1 r5 '$(st 2 5)' r6 '$(st 2 6)' r7 '$(st 2 7)' r8 '$(st 2 8)' r9 '$(st 3 9)' ($(tail -2 "$W/run2.log" | tr '\n' ' '))"
seen=$(cat "$W"/out2/r*/seen.txt "$W"/out3/r*/seen.txt 2>/dev/null | sort -u)
[ "$seen" = "$start" ] && [ "$(cat "$W"/out?/r*/seen.txt | wc -l)" = 7 ] && ok "E2 each of the 7 rows started from the task's starting checkout ($start)" \
  || no "E2 rows saw $(echo $seen) (start $start)"
now=$( cd "$G" && { git status --porcelain; md5sum < a.txt; ls -R build/frontend; cat build/frontend/x/comp/f.txt; } | md5sum | cut -c1-12 )
[ "$now" = "$start" ] && [ -z "$(cd "$G" && git status --porcelain)" ] && ok "E3 the checkout is as it started after the task" || no "E3 checkout after: $now ($(cd "$G" && git status --porcelain | head -3 | tr '\n' ' '))"
[ "$(grep -v '^#' "$W/out2/pack.txt" | cut -f1,4 | tr '\t\n' ': ')" = "5:OK 6:NO-CHECK 7:FLOW-FAILED 8:FLOW-FAILED " ] \
  && ok "E4 pack.txt: one line per row with its status" || no "E4 pack.txt: $(grep -v '^#' "$W/out2/pack.txt" | cut -f1,4 | tr '\n' ' ')"
[ -f "$W/out2/r5/d1/d2__x" ] && [ ! -e "$W/out2/r5/d1/d2/d3__y" ] && ok "E5 r5/d1/d2/x copied up as r5/d1/d2__x (deeper files not)" || no "E5 $(cd "$W/out2/r5" && find . -type f | tr '\n' ' ')"
sed 's/^  if restore; then$/  if true; then/' "$W/tpb_stub.sh" > "$W/tpb_norestore.sh"
( cd "$G" && TASK=2 OUT=$W/outn RUNS=$W/runsn bash "$W/tpb_norestore.sh" > /dev/null 2>&1 )
[ "$(cat "$W"/outn/r*/seen.txt 2>/dev/null | sort -u | wc -l)" -gt 1 ] && ok "N4 NEG restore off: the rows saw $(cat "$W"/outn/r*/seen.txt | sort -u | wc -l) different checkouts (E2's check can fail)" \
  || no "N4 restore off: rows saw one checkout"
( cd "$G" && git checkout -q -- . && git clean -qfd && rm -rf build/frontend && mkdir -p build/frontend/x/comp && echo "farm fixture" > build/frontend/x/comp/f.txt )
# ---- collect
mkdir -p "$W/res/dynbuf_tpb" "$W/res/dynbuf_tpbr/2/r6" "$W/q"; cp -r "$W/out2" "$W/res/dynbuf_tpb/2"; cp -r "$W/out3" "$W/res/dynbuf_tpb/3"
cp "$B" "$W/q/dynbuf_tpb.sh"; cp "$B" "$W/q/dynbuf_tpbr.sh"
echo "status=OK kernel=k6fail seed=2 form=x2 front=front_milp/front__fpga20_4" > "$W/res/dynbuf_tpbr/2/r6/result.txt"
printf 'kernel\tseed\tsta_so_slow\nk6fail\t2\t6600\n' > "$W/res/dynbuf_tpbr/2/r6/cols.tsv"
sup() { ( cd "$G" && python3 "$SUP" --requests "$W/q" "$@" ) 2> "$W/sup.err"; }
sup "$W/res/dynbuf_tpb" > "$W/dirs.txt"; r=$?
want=$(for x in 2/r5 2/r6 2/r7 2/r8 3/r9 3/r10 3/r11; do echo "$W/res/dynbuf_tpb/$x"; done)
python3 "$CC" $(cat "$W/dirs.txt") --refused "$W/refused.tsv" > "$W/cols.tsv" 2> /dev/null
cols=$(awk -F'\t' 'NR > 1 {printf "%s:%s ", $1, $3}' "$W/cols.tsv"); refs=$(awk -F'\t' 'NR > 1 {printf "%s:%s ", $1, $7}' "$W/refused.tsv" 2>/dev/null)
[ $r = 0 ] && [ "$(cat "$W/dirs.txt")" = "$want" ] && [ "$cols" = "k5a:5000 k9:9000 ka10:10000 kb11:11000 " ] \
  && [ "$refs" = "k6fail:NO-CHECK k7hang:FLOW-FAILED k8nores:FLOW-FAILED " ] \
  && ok "C1 one row dir per routes row (2/r5 .. 3/r11); cols $cols; refused $refs" \
  || no "C1 rc=$r dirs '$(sed "s|$W/res/||" "$W/dirs.txt" | tr '\n' ' ')' cols '$cols' refused '$refs' ($(tail -1 "$W/sup.err"))"
sup "$W/res/dynbuf_tpb" "$W/res/dynbuf_tpbr" --rerun dynbuf_tpbr > "$W/dirs2.txt"; r=$?
[ $r = 0 ] && grep -qx "$W/res/dynbuf_tpbr/2/r6" "$W/dirs2.txt" && ! grep -qx "$W/res/dynbuf_tpb/2/r6" "$W/dirs2.txt" && [ "$(wc -l < "$W/dirs2.txt")" = 7 ] \
  && ok "C2 a packed rerun's r6 replaces row 6's NO-CHECK" || no "C2 rc=$r '$(sed "s|$W/res/||" "$W/dirs2.txt" | tr '\n' ' ')'"
neg() {  # neg NAME PATTERN : supersede on res/dynbuf_tpb as changed must exit 1 with PATTERN, nothing printed
  sup "$W/res/dynbuf_tpb" > "$W/neg.out"; local r=$?
  [ $r = 1 ] && [ ! -s "$W/neg.out" ] && grep -q "$2" "$W/sup.err" && ok "$1 (exit 1: $(tail -1 "$W/sup.err" | sed "s|$W/||g" | cut -c1-90))" || no "$1 rc=$r ($(tail -1 "$W/sup.err"))"; }
D3=$W/res/dynbuf_tpb/3; mv "$D3/r9" "$D3/rx"; mv "$D3/r10" "$D3/r9"; mv "$D3/rx" "$D3/r10"
neg "N5 NEG rows r9 / r10 of task 3 swapped" "result names"
mv "$D3/r9" "$D3/rx"; mv "$D3/r10" "$D3/r9"; mv "$D3/rx" "$D3/r10"
mv "$D3/r9" "$W/res/dynbuf_tpb/2/r9"; neg "N6 NEG r9 in task 2's dir" "not one of packed task"; mv "$W/res/dynbuf_tpb/2/r9" "$D3/r9"
cp "$D3/r9/result.txt" "$D3/result.txt"; neg "N7 NEG a result.txt in a packed task's own dir" "holds a result.txt"; rm "$D3/result.txt"
sup "$W/res/dynbuf_tpb" > "$W/dirs3.txt" && cmp -s "$W/dirs.txt" "$W/dirs3.txt" && ok "fixture restored (same row dirs)" || no "fixture not restored"
[ $bad = 0 ] && echo "PASS test_pack.sh ($MODE)" || echo "FAIL test_pack.sh ($MODE)"
exit $bad
