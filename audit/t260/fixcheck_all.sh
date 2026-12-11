cd /tmp/bot   # snap/ = copies of the six graphs + their sizes_0.vh; fc/ = outputs
for g in snap/su_*_0; do b=$(basename $g)
  for v in pre:/tmp/bot/rs27/research/tools/eventgraph fix:/tmp/bot/rsfix/research/tools/eventgraph mine:/tmp/bot/eg/mine; do
    python3 -I /tmp/bot/repo/audit/t260/fixcheck_one.py ${v#*:} $g $g.sizes_0.vh > fc/$b.${v%%:*}.txt 2>&1 &
  done
done; wait
