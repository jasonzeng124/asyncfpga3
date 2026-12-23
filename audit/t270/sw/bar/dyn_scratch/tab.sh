#!/bin/bash
# tab.sh: one line per task dir: part task status kernel seed form + key fields
R=/tmp/bot/t270/sw/tmp/cl/results
for p in gendyn_a1 gendyn_a2 gendyn_v; do for d in $(ls $R/$p | grep -E '^[0-9]+$' | sort -n); do
 f=$R/$p/$d/result.txt
 if [ -f $f ]; then
  l=$(cat $f)
  g() { grep -oP "(?:^|\s)$1=\K\S+" <<< "$l" | head -1; }
  echo -e "$p\t$d\t$(g status)\t$(g kernel)\t$(g seed)\t$(g form)\t$(g level)\trows=$(g rows)\trowset=$(g rowset)\tedge=$(g edge)\tflip=$(g flip)\tvvp=$(g vvp)\trefused=$(g refused)\tfailed=$(g failed)\ttoolfail=$(g toolfail)\ttrace=$(g trace)\troute=$(g route)\tjref=$(g jref)\treplay=$(g replay)\tgen_md5=$(g gen_md5)\tgen=$(g gen)\tref=$(g ref)\treason=$(g reason)"
 else echo -e "$p\t$d\tNO-RESULT"; fi
done; done
