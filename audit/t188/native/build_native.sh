#!/bin/bash
# T188: compile formal's closure + Main.lean to C with lean -c and link a native binary with leanc
set -e
B=$HOME/.elan/toolchains/leanprover--lean4---v4.35.0/bin; SRC=/tmp/bot/wt-f188/formal/lean; N=/tmp/bot/t188/native
rm -rf $N; mkdir -p $N/c $N/o $N/olean/Formal/Net $N/olean/Formal/Rewrite/Board
for m in Formal.Net.KahnLTS Formal.Net.Kahn Formal.Net.GcdHwLib Formal.Net.AutoLib Formal.Rewrite.Board.AutoQuadrecBQ13; do
  f=$SRC/$(echo $m | tr . /).lean
  env LEAN_PATH=$N/olean $B/lean -j2 -DautoImplicit=false --root=$SRC -o $N/olean/$(echo $m | tr . /).olean -c $N/c/$m.c $f > /dev/null 2>&1
  echo "lean -c $m ok"
done
env LEAN_PATH=$N/olean $B/lean -c $N/c/Main.c /tmp/bot/repo/audit/t188/native/Main.lean
for f in $N/c/*.c; do $B/leanc -O3 -c $f -o $N/o/$(basename $f .c).o; done
$B/leanc -o $N/qnative $N/o/*.o
echo built $N/qnative
