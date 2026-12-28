NAME=@NAME@
RT=@ROUTES@; export DYNSTA_ROUTES=$PWD/$RT
PACK=@PACK@
# PACKED TASK (mkreq.py --pack; helper dynpack, 2026-12-24): task T runs routes rows (T-1)*PACK+1 .. T*PACK of $RT, one
# after the other, each through the single-row body between the ROUTE_ROW_BODY_EOF lines -- byte for byte the body an
# unpacked request of this wave runs (research/tools/dynbuf/req/@BODYFILE@, placeholders filled) -- with TASK=<row> and
# OUT=$OUT/r<row>: a row's files are an unpacked task's $OUT, one level down. Before every row the checkout is put back
# to the state this task started in (tracked files, untracked files, build/frontend as the farm filled it; checked with
# git status), so each row sees what an unpacked task sees: the body applies the dynsta set itself, and a VAL row's tool
# patches / fixture copies never reach the next row (a failed restore refuses the row: status=FLOW-FAILED
# reason=pack-restore-failed). Each row runs under its own limit, ROWMIN[row] minutes (its 3x-history budget; timeout -k
# 60 stops the whole process group); a row that reaches it reads status=FLOW-FAILED reason=row-timeout-<m>min (its
# partial result.txt kept as result_partial.txt, big files deleted as dynsta_task.sh does). No row's status stops the
# next. The farm publishes 2 directory levels under $OUT: a row's files 3 levels down (r<row>/dyn38/<K>_s<S>/*,
# r<row>/ctl/sweep/*, ...) are copied up as r<row>/<a>/<b>__<file> (what an unpacked task publishes, under 1 MB each).
# $OUT/pack.txt: one line per row (row rc wall_s status reason). Collect: pass2.py / supersede.py read r<row>/ as routes
# row <row> (this request's PACK= line).
set -uo pipefail
export LC_ALL=C
ROWMIN=(@ROWMIN@)
P0=$OUT T0=$TASK W0=${RUNS:-${TMPDIR:-/tmp}}/pack_t$TASK
S0=$P0/pack.txt
echo "# pack.txt: $NAME task $T0 = rows $(( (T0 - 1) * PACK + 1 ))-$(( T0 * PACK )) of $RT (PACK=$PACK; row rc wall_s status reason)" > "$S0"
pfail() { echo "pack=FAILED reason=$1" >> "$S0"; cat "$S0"; exit 0; }
case "$(cd "$P0" && pwd -P)/" in "$(pwd -P)"/*) pfail "OUT-is-inside-the-checkout(the-restore-would-delete-it)";; esac
rm -rf "$W0"; mkdir -p "$W0" || pfail "no-work-dir-$W0"
case "$(cd "$W0" && pwd -P)/" in "$(pwd -P)"/*) pfail "RUNS-is-inside-the-checkout";; esac
cat > "$W0/route_row.sh" <<'ROUTE_ROW_BODY_EOF'
@BODY@ROUTE_ROW_BODY_EOF
# the task's starting checkout: tracked changes, untracked files, build/frontend, and git status of it all
git diff --binary > "$W0/base.diff" && git ls-files --others --exclude-standard | sort > "$W0/untracked.0" \
  && git status --porcelain > "$W0/status.0" || pfail "cannot-record-the-checkout"
rm -rf "$W0/frontend0"; if [ -d build/frontend ]; then cp -a build/frontend "$W0/frontend0" || pfail "cannot-copy-build/frontend"; fi
restore() {
  git checkout -q -- . || return 1
  [ ! -s "$W0/base.diff" ] || git apply --whitespace=nowarn "$W0/base.diff" || return 1
  git ls-files --others --exclude-standard | sort | comm -13 "$W0/untracked.0" - | while IFS= read -r f; do rm -f -- "$f"; done
  rm -rf build/frontend; if [ -d "$W0/frontend0" ]; then cp -a "$W0/frontend0" build/frontend || return 1; fi
  git status --porcelain | cmp -s - "$W0/status.0"; }
for ((row = (T0 - 1) * PACK + 1; row <= T0 * PACK; row++)); do
  IFS=$'\t' read -r _ K S F FR _ < <(grep -v '^#' "$RT" | awk -F'\t' -v n="$row" '$1 == n')
  [ -n "${K:-}" ] || { printf '%s\t-\t-\tABSENT\tno-row-%s-in-%s\n' "$row" "$row" "$RT" >> "$S0"; continue; }
  O=$P0/r$row; rm -rf "$O"; mkdir -p "$O"
  M=${ROWMIN[$row]:-@DEFMIN@}
  t0=$(date +%s)
  if restore; then
    TASK=$row OUT=$O timeout -k 60 "${M}m" bash "$W0/route_row.sh"
    rc=$?
  else
    echo "status=FLOW-FAILED reason=pack-restore-failed kernel=$K seed=$S form=$F front=$FR" > "$O/result.txt"; rc=0
    git status --porcelain | diff "$W0/status.0" - > "$O/restore_diff.txt" 2>&1
  fi
  if [ $rc = 124 ] || [ $rc = 137 ]; then
    [ -f "$O/result.txt" ] && mv "$O/result.txt" "$O/result_partial.txt"
    echo "status=FLOW-FAILED reason=row-timeout-${M}min kernel=$K seed=$S form=$F front=$FR" > "$O/result.txt"
    find "$O" -type f \( -name '*.vvp' -o -name 'netlist*.v' -o -name '*.sdf' -o -name '*.json' -o -name '*.fasm' -o -name '*.bit' \
      -o -name '*.frames' -o -name '*.vcd' -o -name '*.trace' -o -name '*.bin' -o -name 'gensim' -o -name 'net_gen.c' \) -delete 2>/dev/null
    find "$O" -type d \( -name fid -o -name rtl -o -name v -o -name gensim_cache -o -name 'mem_p*' \) -prune -exec rm -rf {} + 2>/dev/null
  fi
  [ -s "$O/result.txt" ] || echo "status=FLOW-FAILED reason=row-left-no-result.txt(rc=$rc) kernel=$K seed=$S form=$F front=$FR" > "$O/result.txt"
  find "$O" -mindepth 3 -maxdepth 3 -type f -size -1024k 2>/dev/null | while IFS= read -r f; do
    d=$(dirname "$f"); cp -p "$f" "$(dirname "$d")/$(basename "$d")__$(basename "$f")" 2>/dev/null; done
  L=$(head -1 "$O/result.txt")
  printf '%s\t%s\t%s\t%s\t%s\n' "$row" "$rc" "$(( $(date +%s) - t0 ))" "$(echo "$L" | grep -oE '^status=[^ ]+' | cut -d= -f2)" \
    "$(echo "$L" | grep -oE ' reason=[^ ]+' | cut -d= -f2-)" >> "$S0"
done
restore || echo "pack=WARNING restore after the last row failed" >> "$S0"
cat "$S0"
exit 0
