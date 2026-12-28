#!/bin/bash
# thr_watch.sh -- (emland helper) threshold u8 runs 30 min in step 8's dynamatic-opt and times out (base lane: rc 124 at
# 1800 s). For the v1 / v2 lanes: once that run's handshake.mlir (step 7) exists, record its 4h line and the md5s of
# clang.opt.ll and handshake.mlir, then stop the run (its step 8 input is then known; compare with base's same files).
T=/tmp/bot/tmp/emland; done_l=""
while [ ! -f $T/var.done ]; do
  for p in $(ps -u $(id -u) -o pid=,args= | awk '$2=="bash" && $3=="bdc/frontend.sh" && $4=="threshold" {print $1}'); do
    d=$(readlink /proc/$p/cwd 2>/dev/null) || continue; case "$d" in $T/scr.*) ;; *) continue;; esac
    C=$d/build/frontend/threshold/comp; [ -s $C/handshake.mlir ] && pgrep -P $p -f 'handshake-deactivate' > /dev/null || continue
    case " $done_l " in *" $p "*) continue;; esac
    echo "$(date -u +%T) pid $p dir $d :: $(cat $C/exitmerge.txt) :: clang.opt.ll $(tail -n +2 $C/clang.opt.ll | md5sum | cut -c1-8) (less line 1) handshake.mlir $(md5sum < $C/handshake.mlir | cut -c1-8)" >> $T/thr_watch.txt
    tp=$(ps -o ppid= -p $p | tr -d " "); kill $(pgrep -P $p) $tp $p 2>/dev/null; done_l="$done_l $p"
  done
  sleep 5
done
