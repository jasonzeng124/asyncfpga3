#!/bin/bash
# stage3.sh CMPROOT DEST NT ROUTE... (R1 pass: recmp3 / md5list3, + ackcut_<arm>.txt per mode, dbg_order.txt)
# stage.sh CMPROOT DEST NT ROUTE... -- per route: row.tsv, recmp.txt (recmp.sh), md5_<mode>.tsv (md5list.sh), task.txt,
# route.txt, walk_new.txt -> DEST/<route>/
RF=/tmp/bot/tmp/rf; C=$1; D=$2; NT=$3; shift 3
for r in "$@"; do
  [ -f $RF/$C/$r/row.tsv ] || continue
  $RF/bin/recmp3.sh $RF/$C/$r $NT > $RF/$C/$r/recmp.txt; $RF/bin/md5list3.sh $RF/$C/$r $NT
  mkdir -p $D/$r; for f in row.tsv recmp.txt md5_S.tsv md5_J.tsv md5_K.tsv task.txt route.txt walk_new.txt dbg_order.txt; do [ -f $RF/$C/$r/$f ] && cp $RF/$C/$r/$f $D/$r/; done
  for m in S J K; do for a in old new; do [ -f $RF/$C/$r/$m/ackcut_$a.txt ] && cp $RF/$C/$r/$m/ackcut_$a.txt $D/$r/ackcut_${m}_$a.txt; done; done
done
