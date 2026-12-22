#!/usr/bin/env bash
# harness.sh: re-exec tests of the A110 fallback (frontend.sh = research HEAD + fe_exitmerge_v2_a110.patch).
# Every test runs gy7 (or binary_search) and prints: rc, how many times the script started (count of "source" lines),
# the fallback messages, and where handshake_transformed.mlir landed (md5).
A=/tmp/bot/t270/a110; X=$A/reexec; L=$X/logs; mkdir -p "$L"
CTL=c21041fd   # gy7 FE_UNROLL_N=1 no-4h control (flow/matrix.out)
summ() {  # name rc log builddir kernel
  local n=$1 rc=$2 log=$3 bd=$4 k=$5
  local starts; starts=$(grep -c "^== $k: source" "$log")
  local fb; fb=$(grep -c "compiling again without 4h" "$log")
  local hs="none"; [ -f "$bd/build/frontend/$k/comp/handshake_transformed.mlir" ] && hs=$(md5sum < "$bd/build/frontend/$k/comp/handshake_transformed.mlir" | cut -c1-8)
  local em="-"; [ -f "$bd/build/frontend/$k/comp/exitmerge.txt" ] && em=$(cut -c1-70 "$bd/build/frontend/$k/comp/exitmerge.txt")
  local last; last=$(grep -E "FAILED|done ->" "$log" | tail -1 | cut -c1-110)
  printf '%-28s rc=%-3s starts=%s fallbacks=%s hs[%s]=%s | %s | %s\n' "$n" "$rc" "$starts" "$fb" "$(basename "$bd")" "$hs" "$em" "$last"
}
clean() { env -u FE_EXITMERGE -u FE_EXITMERGE_A110 -u FE_UNROLL_N -u A110_INJECT -u A110_CALLLOG "$@"; }

# T1: from another cwd, relative script path
rm -rf $A/tree_a110/build/frontend/gy7
( cd $A/flow/out && clean FE_UNROLL_N=1 FE_EXITMERGE=1 timeout 600 bash ../../tree_a110/bdc/frontend.sh gy7 ) > $L/t1.log 2>&1
summ T1_other_cwd_relpath $? $L/t1.log $A/tree_a110 gy7

# T2: path with spaces (tree and script), run from another cwd with a relative path
SP="$X/sp ace/tree a110"
( cd $X/stubdyn && clean FE_UNROLL_N=1 FE_EXITMERGE=1 timeout 600 bash "../sp ace/tree a110/bdc/frontend.sh" gy7 ) > $L/t2.log 2>&1
summ T2_spaces $? $L/t2.log "$SP" gy7

# T3: tree reached through a symlinked directory
rm -rf $A/tree_a110/build/frontend/gy7
( cd $X && clean FE_UNROLL_N=1 FE_EXITMERGE=1 timeout 600 bash treelink/bdc/frontend.sh gy7 ) > $L/t3.log 2>&1
summ T3_symlinked_tree $? $L/t3.log $A/tree_a110 gy7

# T4: bdc/frontend.sh itself a symlink into ANOTHER tree (parent's repo root != child's)
rm -rf "$SP/build/frontend/gy7"
( cd $X/tree_x && clean FE_UNROLL_N=1 FE_EXITMERGE=1 timeout 600 bash bdc/frontend.sh gy7 ) > $L/t4.log 2>&1; rc=$?
summ T4_symlinked_script_parent $rc $L/t4.log $X/tree_x gy7
summ T4_symlinked_script_child $rc $L/t4.log "$SP" gy7

# T5: second trip (stub injects a same-target cond_br in EVERY run)
rm -f $L/t5.calls
( cd $X/tree_stub && clean FE_UNROLL_N=1 FE_EXITMERGE=1 A110_INJECT=1 A110_CALLLOG=$L/t5.calls timeout 600 bash bdc/frontend.sh gy7 ) > $L/t5.log 2>&1
summ T5_second_trip $? $L/t5.log $X/tree_stub gy7
echo "   T5 dynamatic-opt calls by env:"; cut -d' ' -f2-4 $L/t5.calls | sort | uniq -c | sed 's/^/     /'

# T6: trip, FE_EXITMERGE=1, but 4h rewrote nothing (x2: gy7 not rewritten) -> no fallback, fail
( cd $X/tree_stub && clean FE_EXITMERGE=1 A110_INJECT=1 timeout 600 bash bdc/frontend.sh gy7 ) > $L/t6.log 2>&1
summ T6_trip_4h_norewrite $? $L/t6.log $X/tree_stub gy7

# T7: trip, FE_EXITMERGE unset -> fail as gate (a)
( cd $X/tree_stub && clean FE_UNROLL_N=1 A110_INJECT=1 timeout 600 bash bdc/frontend.sh gy7 ) > $L/t7.log 2>&1
summ T7_trip_no_4h $? $L/t7.log $X/tree_stub gy7

# T8: a stale FE_EXITMERGE_A110 in the caller's env, with FE_EXITMERGE=1 and the real gy7 trip -> no fallback, fail
( cd $A/tree_a110 && clean FE_UNROLL_N=1 FE_EXITMERGE=1 FE_EXITMERGE_A110=stale timeout 600 bash bdc/frontend.sh gy7 ) > $L/t8.log 2>&1
summ T8_stale_A110_env_4h $? $L/t8.log $A/tree_a110 gy7

# T9: a stale FE_EXITMERGE_A110, FE_EXITMERGE unset -> compiles; exitmerge.txt claims a refusal that never happened
( cd $A/tree_a110 && clean FE_UNROLL_N=1 FE_EXITMERGE_A110=stale timeout 600 bash bdc/frontend.sh gy7 ) > $L/t9.log 2>&1
summ T9_stale_A110_env_no4h $? $L/t9.log $A/tree_a110 gy7

# T10: env passthrough: an env var the parent was given reaches the child (FE_UNROLL_N=1 and BDC_FE_UREM=0 seen by the stub)
rm -f $L/t10.calls
( cd $X/tree_stub && clean FE_UNROLL_N=1 FE_EXITMERGE=1 A110_CALLLOG=$L/t10.calls timeout 600 bash bdc/frontend.sh gy7 ) > $L/t10.log 2>&1
summ T10_stub_noinject $? $L/t10.log $X/tree_stub gy7
echo "   T10 dynamatic-opt calls by env:"; cut -d' ' -f2-4 $L/t10.calls | sort | uniq -c | sed 's/^/     /'

# T11: the 4h negative control on a tripping kernel: the NEG silently becomes the control
( cd $A/tree_a110 && clean FE_UNROLL_N=1 FE_EXITMERGE=1 FE_EXITMERGE_NEG=exit timeout 600 bash bdc/frontend.sh gy7 ) > $L/t11.log 2>&1
summ T11_4h_NEG_exit $? $L/t11.log $A/tree_a110 gy7
