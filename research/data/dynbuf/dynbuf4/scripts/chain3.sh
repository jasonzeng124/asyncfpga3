#!/bin/bash
# chain3.sh -- the four lost-arc rows re-run with the patched fasm2net.py in the B worktree (the request body: route,
# gls38.sh, columns, controls at P and P/2), then one more GLS run at P/4 on each kept build (sweep38.sh, informational:
# the controls at this head read P and P/2 only). CPUs 16-17.
S=/tmp/bot/tmp/dynbuf4/scripts; T=/tmp/bot/tmp/dynbuf4; L=$T/chain3.log
echo "chain3 start $(date -u +%FT%TZ) fasm2net md5 $(md5sum < /tmp/bot/tmp/wt_dynbuf4_b/cells/gls/fid/fasm2net.py | cut -c1-12)" >> $L
for x in "b_f20a_7p dynbuf_f20a 7 countloop_s1" "b_f22b_180p dynbuf_f22b 180 crcu8_s1" "b_f22b_137p dynbuf_f22b 137 collatz64_s1" "b_omb_162p dynbuf_omb 162 horner_s2"; do
  set -- $x
  $S/rebuild_b.sh $1 $2 $3 >> $L 2>&1
  B=$T/$1/out/dyn38/$4
  P=$(grep -oP '^dyn_ctl .* P \K\d+' $T/$1/out/ctl/ctl.txt 2>/dev/null)
  if [ -n "$P" ] && [ -d $B/gls ]; then
    PQ=$(( P / 4 / 10 * 10 ))
    DYN38_J=2 DYN38_META_SEED=0 taskset -c 16-17 bash /tmp/bot/tmp/wt_dynbuf4_b/research/tools/dyn38/sweep38.sh $B $T/$1/p4 $PQ > $T/$1/p4.log 2>&1
    echo "P/4 $1: P $P P/4 $PQ: $(head -1 $T/$1/p4/p${PQ}_m0.judge 2>/dev/null)" >> $L
  else echo "P/4 $1: no P (no controls ran)" >> $L; fi
done
echo "chain3 end $(date -u +%FT%TZ)" >> $L
