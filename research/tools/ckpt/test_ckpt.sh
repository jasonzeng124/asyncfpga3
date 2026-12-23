#!/usr/bin/env bash
# test_ckpt.sh BUILD_DIR PERIOD_PS OUT [REF_BIN] [KILL_S...] -- the simulator checkpoint (research/data/speed/gen/rt.c,
# "checkpoint / resume") on one Dynamatic route: BUILD_DIR is a build38.sh + gls38.sh dir (gls/netlist_baked.v,
# gls/dyn38_mem.v, host/, vec.hex, tcall.hex, mem/, est.txt). Helper ckpt, 2026-12-23. Exit 0 only if every check holds.
# Binaries, all from this checkout's generator on the route's net_gen.c (gen_sim.py code), gcc -O1 as gensim.sh:
#   B0   -DCK_PERIOD_S=0 (a checkpoint at the top of EVERY call: the most kill points);  B  the default period;
#   NEG  B0 with one byte of state (r_go, the host's go toggle) registered as excluded, i.e. not restored: its resume
#        must DIFFER (the exactness check can fail);  NEGU  B0 with an unregistered static: its self-check must refuse.
# REF: REF_BIN uninterrupted (e.g. the simulator without this patch), else B uninterrupted. Each run is sweep38.sh's
# command (same plusargs, env and cwd; the log truncated and the dump dir emptied before each start).
# Checks (log, every array dump and judge38.py's verdict line byte for byte against REF; no .ckpt left at the end):
#   U      B0 and B uninterrupted;
#   Kn     killed right after the n-th checkpoint (dieafter.so, LD_PRELOAD: the binary itself unchanged, its bytes are
#          in the key), resumed; every n up to the call count;  KK  killed twice (after checkpoint 2, then after the
#          next one), resumed;  Ts   SIGKILL s seconds into the run (inside the simulator), resumed, for each KILL_S;
#   refused (each must say "checkpoint refused", run from time 0 and give REF): one bit flipped mid-payload, truncated
#          to half, cut inside the header, another period's checkpoint, another META_SEED's, another binary's (B given
#          B0's), a checkpoint made before an input change (one vec.hex bit; one delay of the route), each run must
#          equal an uninterrupted run on the new input, and a temp file left by a kill mid-save (ignored);
#   NEG must differ from REF; NEGU must print "checkpoint off: object ... is not registered" and write no checkpoint.
set -uo pipefail
B=$(cd "$1" && pwd); P=$2; mkdir -p "$3"; O=$(cd "$3" && pwd); REFBIN=${4:-}; shift 4 2>/dev/null || shift $#
R=$(cd "$(dirname "$0")/../../.." && pwd); GEN=$R/research/data/speed/gen; J=$R/research/tools/dyn38/judge38.py
GL=$R/cells/gls; FAIL=0
ok() { echo "PASS $*"; }; bad() { echo "FAIL $*"; FAIL=1; }
# --- binaries
mkdir -p "$O/gen"
( cd "$B/gls" && GENSIM_HOST=dyn38 GENSIM_DYN_HOST=$B/host/dynsil_ps7.v GENSIM_DYN_MEM=$B/gls/dyn38_mem.v \
    python3 -I "$GEN/gen_sim.py" code netlist_baked.v "$O/gen" > "$O/gen/gen.log" 2>&1 ) || { echo "FAIL gen_sim.py"; exit 1; }
for v in B0 B NEG NEGU; do
  mkdir -p "$O/$v"; cp "$GEN"/rt.c "$GEN"/rt_ext.c "$GEN"/bench.c "$GEN"/bench_dyn.c "$O/gen/net_gen.c" "$O/$v/"
done
sed -i 's/CKR(r_go);/CKX(r_go);/' "$O/NEG/rt.c"
sed -i 's/^static int ck_on, ck_resume/static int ck_neg_unregistered = 7; static int ck_on, ck_resume/; s/^static void ck_call(int j) {/static void ck_call(int j) { ck_neg_unregistered += j;/; s/^static void ck_done(void) {/static void ck_done(void) { if (ck_neg_unregistered == 8) fputs("x", stderr);/' "$O/NEGU/rt.c"
grep -q 'CKX(r_go)' "$O/NEG/rt.c" && grep -q 'ck_neg_unregistered += j' "$O/NEGU/rt.c" || { echo "FAIL the negative builds' edits did not apply"; exit 1; }
for v in B0 NEG NEGU; do ( cd "$O/$v" && gcc -O1 -w -DCK_PERIOD_S=0 -o gensim rt.c -lm ) || { echo "FAIL gcc $v"; exit 1; }; done
( cd "$O/B" && gcc -O1 -w -o gensim rt.c -lm ) || { echo "FAIL gcc B"; exit 1; }
gcc -O1 -shared -fPIC -o "$O/dieafter.so" "$(dirname "$0")/dieafter.c" -ldl || { echo "FAIL gcc dieafter.so"; exit 1; }
cp "$O/gen/delays.bin" "$O/delays.bin"
python3 "$J" --stoptab "$O/stop38.txt" - "$B" "$B/est.txt" || { echo "FAIL judge38.py --stoptab"; exit 1; }
NW=$(cat "$B/nwords"); TCM=$(python3 -c "print(max(int(x, 16) for x in open('$B/tcall.hex').read().split()))")
run() {   # run BIN DIR [META_SEED] [PERIOD]
  local ms=${3:-0} p=${4:-$P}; mkdir -p "$2"; rm -rf "$2/mem_p${p}_m$ms"; mkdir -p "$2/mem_p${p}_m$ms"
  ( cd "$B/gls" && GENSIM_BENCH_SRC=$B/host/dynsil_ps7.v GENSIM_TB_SRC=$GL/ps/tb_ps.v "$1" -d "${DLY:-$O/delays.bin}" +FCLK_PS="$p" \
      +NWORDS="$NW" +VECFILE="$B/vec.hex" +TCFILE="$B/tcall.hex" +TCALL="$TCM" +MEMDIR="$B/mem" +MEMOUT="$2/mem_p${p}_m$ms" \
      +META_SEED="$ms" +TEND=200000000 +STOPEXP="$O/stop38.txt" > "$2/p${p}_m$ms.log" 2> "$2/p${p}_m$ms.err" )
}
die() { LD_PRELOAD=$O/dieafter.so CK_DIE_AFTER=$1 run "${@:2}"; }
row() { python3 "$J" "$1/p${P}_m0.log" "$B" "$B/est.txt" --memout "$1/mem_p${P}_m0" 2>&1 | head -1; }
notes() { grep -h '^gensim: \(resumed\|checkpoint\)' "$1/p${P}_m0.err" | tr '\n' ' '; }
same() {  # DIR: log, dumps, verdict as REF's, no checkpoint left
  cmp -s "$O/REF/p${P}_m0.log" "$1/p${P}_m0.log" && diff -rq "$O/REF/mem_p${P}_m0" "$1/mem_p${P}_m0" > /dev/null \
    && [ "$(row "$1")" = "$RR" ] && [ -z "$(ls "$1"/*.ckpt* 2>/dev/null)" ]
}
run "${REFBIN:-$O/B/gensim}" "$O/REF"; RR=$(row "$O/REF"); echo "REF ($( [ -n "$REFBIN" ] && echo "$REFBIN" || echo B)): $RR"
NC=$(grep -c '^DYNRES ' "$O/REF/p${P}_m0.log"); SZ=""
for v in B0 B; do run "$O/$v/gensim" "$O/U_$v"; same "$O/U_$v" && ok "U_$v uninterrupted = REF" || bad "U_$v uninterrupted differs from REF"; done
for n in $(seq 1 "$NC"); do
  D=$O/K$n; die "$n" "$O/B0/gensim" "$D"; [ -s "$D/mem_p${P}_m0.ckpt" ] || { bad "K$n: no checkpoint after the kill"; continue; }
  SZ="$SZ $(stat -c %s "$D/mem_p${P}_m0.ckpt")"
  run "$O/B0/gensim" "$D"; same "$D" && notes "$D" | grep -q resumed && ok "K$n killed after checkpoint $n, resumed = REF ($(notes "$D"))" || bad "K$n ($(notes "$D"))"
done
D=$O/KK; die 2 "$O/B0/gensim" "$D"; die 1 "$O/B0/gensim" "$D"; run "$O/B0/gensim" "$D"
same "$D" && ok "KK killed twice, resumed = REF ($(notes "$D"))" || bad "KK ($(notes "$D"))"
for s in "$@"; do
  D=$O/T$s; mkdir -p "$D"; setsid bash -c "$(declare -f run); B='$B' O='$O' P='$P' NW='$NW' TCM='$TCM' GL='$GL' run '$O/B0/gensim' '$D'" < /dev/null > /dev/null 2>&1 & pid=$!
  sleep "$s"; sid=$(ps -o sid= -p $pid | tr -d ' '); [ -n "$sid" ] && kill -9 $(ps -o pid= -s "$sid") 2>/dev/null; wait $pid 2>/dev/null
  c=$(ls "$D"/*.ckpt 2>/dev/null | wc -l); run "$O/B0/gensim" "$D"
  same "$D" && ok "T$s SIGKILL ${s}s into the run (checkpoint there: $c), resumed = REF ($(notes "$D"))" || bad "T$s ($(notes "$D"))"
done
mk() { rm -rf "$1"; die 2 "$O/B0/gensim" "$1"; }
refused() { run "${3:-$O/B0/gensim}" "$1"; same "$1" && notes "$1" | grep -q 'checkpoint refused' && ok "refused: $2 ($(notes "$1"))" || bad "not refused or not REF: $2 ($(notes "$1"))"; }
D=$O/n_flip; mk "$D"; python3 -c "import sys; p = sys.argv[1]; b = bytearray(open(p, 'rb').read()); b[len(b) // 2] ^= 1; open(p, 'wb').write(b)" "$D/mem_p${P}_m0.ckpt"; refused "$D" "one bit flipped mid-payload"
D=$O/n_half; mk "$D"; f=$D/mem_p${P}_m0.ckpt; truncate -s $(( $(stat -c %s "$f") / 2 )) "$f"; refused "$D" "truncated to half"
D=$O/n_hdr; mk "$D"; f=$D/mem_p${P}_m0.ckpt; truncate -s 20 "$f"; refused "$D" "cut inside the header"
P2=$(( P + 100 )); rm -rf "$O/src_p"; die 2 "$O/B0/gensim" "$O/src_p" 0 "$P2"; D=$O/n_period; rm -rf "$D"; mkdir -p "$D"
cp "$O/src_p/mem_p${P2}_m0.ckpt" "$D/mem_p${P}_m0.ckpt" && refused "$D" "another period's checkpoint ($P2 ps)"
rm -rf "$O/src_m"; die 2 "$O/B0/gensim" "$O/src_m" 1; D=$O/n_seed; rm -rf "$D"; mkdir -p "$D"
cp "$O/src_m/mem_p${P}_m1.ckpt" "$D/mem_p${P}_m0.ckpt" && refused "$D" "another META_SEED's checkpoint (1)"
D=$O/n_bin; mk "$D"; refused "$D" "another binary's checkpoint (B given B0's)" "$O/B/gensim"
# another input: a symlink copy of the build whose vec.hex is a real file; the checkpoint is made on it, then the last
# vector word's low bit is flipped (a later call's argument) and the same run is started again
B1=$B; B2=$O/bcopy; rm -rf "$B2"; cp -as "$B" "$B2" && rm -f "$B2/vec.hex" && cp "$B/vec.hex" "$B2/vec.hex"
D=$O/n_input; rm -rf "$D"; B=$B2; die 2 "$O/B0/gensim" "$D"
python3 - "$B2/vec.hex" <<'PY'
import sys, re
p = sys.argv[1]; t = open(p).read(); m = list(re.finditer(r'(?m)^([0-9a-fA-F]+)\b', t))[-1]   # the last call's first word
w = m.group(1); w2 = w[:-1] + '%x' % (int(w[-1], 16) ^ 1); open(p, 'w').write(t[:m.start(1)] + w2 + t[m.end(1):])
PY
run "$O/B0/gensim" "$D"; run "$O/B/gensim" "$O/REF_input"; B=$B1
if notes "$D" | grep -q 'checkpoint refused: made by other inputs' && cmp -s "$O/REF_input/p${P}_m0.log" "$D/p${P}_m0.log"; then
  ok "refused: a checkpoint made before an input change (vec.hex, one bit) -- the run equals an uninterrupted run on the new input"
else bad "input change not refused ($(notes "$D"))"; fi
# another route: the same structure with one delay changed (delays.bin's first interconnect delay, 1 ps more or less; a reroute that
# moved one wire); the checkpoint was made on the original delays
python3 - "$O/delays.bin" "$O/delays2.bin" <<'PY'
import sys
b = bytearray(open(sys.argv[1], 'rb').read()); b[68] ^= 1; open(sys.argv[2], 'wb').write(b)
PY
D=$O/n_route; mk "$D"; DLY=$O/delays2.bin run "$O/B0/gensim" "$D"; DLY=$O/delays2.bin run "$O/B/gensim" "$O/REF_route"
if notes "$D" | grep -q 'checkpoint refused: made by other inputs' && cmp -s "$O/REF_route/p${P}_m0.log" "$D/p${P}_m0.log"; then
  ok "refused: a checkpoint made before a delay change (delays.bin, one bit) -- the run equals an uninterrupted run on the new delays (log $(cmp -s "$O/REF/p${P}_m0.log" "$D/p${P}_m0.log" && echo "= REF's: this bit did not move the result" || echo "differs from REF's"))"
else bad "delay change not refused ($(notes "$D"))"; fi
D=$O/n_tmp; rm -rf "$D"; mkdir -p "$D"; head -c 1000 /dev/urandom > "$D/mem_p${P}_m0.ckpt.tmp"; run "$O/B0/gensim" "$D"
same "$D" && ok "a partial temp file from a kill mid-save is ignored and removed" || bad "temp file case"
D=$O/neg; rm -rf "$D"; LD_PRELOAD=$O/dieafter.so CK_DIE_AFTER=2 run "$O/NEG/gensim" "$D"; run "$O/NEG/gensim" "$D"
if notes "$D" | grep -q resumed && ! same "$D"; then ok "NEG (r_go not restored) resumed and DIFFERS from REF: the check can fail ($(python3 "$J" "$D/p${P}_m0.log" "$B" "$B/est.txt" --memout "$D/mem_p${P}_m0" 2>&1 | head -1 | grep -o 'VERDICT.*'))"
else bad "NEG did not differ (resume: $(notes "$D")): this route does not exercise r_go at the 2nd checkpoint, or the check cannot fail"; fi
D=$O/negu; rm -rf "$D"; LD_PRELOAD=$O/dieafter.so CK_DIE_AFTER=1 run "$O/NEGU/gensim" "$D"
grep -q 'checkpoint off: object ck_neg_unregistered' "$D/p${P}_m0.err" && [ -z "$(ls "$D"/*.ckpt 2>/dev/null)" ] \
  && ok "NEGU: an unregistered static switches the checkpoint off ($(grep -h 'checkpoint off' "$D/p${P}_m0.err"))" || bad "NEGU"
echo "checkpoint sizes after checkpoint 1..$NC (bytes):$SZ"
[ $FAIL = 0 ] && echo "ALL PASS" || echo "SOME FAILED"
exit $FAIL
