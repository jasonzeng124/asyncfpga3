# sourced by the PATH shims: count one event; SIGKILL this process group at event number HK_KILLAT (one start's kill point)
# or at the first event whose label matches the ERE HK_KILLPAT
hk_event() {
  [ -n "${HK_DIR:-}" ] || return 0
  local n
  exec 9>>"$HK_DIR/lock"; flock 9
  n=$(( $(/usr/bin/cat "$HK_DIR/count" 2>/dev/null || echo 0) + 1 )); echo "$n" > "$HK_DIR/count"; echo "$n $1" >> "$HK_DIR/events"
  flock -u 9; exec 9>&-
  if [ "$n" = "${HK_KILLAT:-0}" ] || { [ -n "${HK_KILLPAT:-}" ] && grep -qE -- "$HK_KILLPAT" <<< "$1"; }; then
    echo "KILLED at event $n ($1)" >> "$HK_DIR/killed"
    kill -"${HK_SIG:-KILL}" -- -"$(ps -o pgid= -p $$ | tr -d ' ')"; sleep 30
  fi
}
