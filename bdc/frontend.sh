#!/usr/bin/env bash
# C kernel -> handshake_transformed.mlir, reproducing Dynamatic's own
# tools/dynamatic/scripts/compile.sh by hand.
#
#   ./frontend.sh <kernel-name>
#   ./frontend.sh fir
#
# WHY THIS SCRIPT EXISTS AT ALL
#
# compile.sh is meant to run inside the `dynamatic` interactive driver shell,
# which sets up DYNAMATIC_DIR/bin (a symlink farm build.sh normally builds)
# and then sources compile.sh with ~18 positional arguments. Neither the
# driver (`build/bin/dynamatic`) nor `hls-verifier` built in this tree --
# both fail on a `dyn_cast` member call newer LLVM removed, in
# tools/hls-verifier/include/HlsTb.h. We don't need either: hls-verifier only
# matters for RTL-vs-software co-simulation, and the driver is just argument
# plumbing around compile.sh. So this script *is* that plumbing, with the
# path guesswork compile.sh's own comments admit to (it references both
# $DYNAMATIC_DIR/bin/... and $DYNAMATIC_DIR/build/bin/... for what are
# sometimes the same binary) resolved concretely for this checkout.
#
# We stop right after --handshake-infer-basic-blocks (compile.sh's
# F_HANDSHAKE_TRANSFORMED). We do NOT run --handshake-place-buffers: that
# pass runs a MILP against a target clock period, and there is no clock --
# see COMPILER-PLAN.md. It also isn't built here (no Gurobi, no CBC), so it
# would fail regardless.
#
# This script never edits anything under dynamatic/ -- it only reads
# binaries and headers out of it. All generated files land under build/,
# which is gitignored (see the repo-root .gitignore's unanchored `build/`
# pattern, the same convention cells/flow.sh uses for cells/build/).

set -euo pipefail
SELF="$(readlink -f "$0")"   # step 4h's A110 fallback runs this script again
# FE_EXITMERGE (step 4h's opt-in while it was a candidate) is removed: 4h is on. Its A/B arms' value 1 still passes;
# any other value is refused, so a "no 4h" control cannot build 4h silently (as audit T265 for flow v29's knobs).
case "${FE_EXITMERGE:-1}" in 1) ;; *) echo "FE_EXITMERGE=$FE_EXITMERGE: removed (step 4h is on, no knob); unset it"; exit 2;; esac
# FE_PREFETCH (step 4g's opt-in while it was a candidate) is removed the same way: 4g is on; 1 (the pf_ab arm's) passes.
case "${FE_PREFETCH:-1}" in 1) ;; *) echo "FE_PREFETCH=$FE_PREFETCH: removed (step 4g is on, no knob); unset it"; exit 2;; esac
# The caller's own fallback switches, before any re-run below sets one: step 4h's A110 re-run starts from them, i.e.
# exactly as the compile without 4h starts (4d's or the store form's re-run may have set one since).
export FE_A110_ENTRY="${FE_A110_ENTRY-u=${FE_UNROLL_MEMOK_FALLBACK:-}:p=${FE_PRED_STORE_FALLBACK:-}}"
cd "$(dirname "$0")/.."   # repo root, so every path below is unambiguous

# ---------------------------------------------------------------------------
# Fixed locations
# ---------------------------------------------------------------------------
DYN="$PWD/dynamatic"
LLVM_BIN="$DYN/build/llvm-project/bin"     # prebuilt clang/opt, NOT dynamatic/bin
DYN_BIN="$DYN/build/bin"                   # dynamatic-opt, source-rewriter, etc.
DYN_LIB="$DYN/build/lib"                   # clang plugin / opt-plugin .so files

# build.sh normally symlinks this in as build/include/clang_headers (see its
# create_include_symlink call); that symlink was never created here because
# the top-level `bin/` target of build.sh's OTHER symlinks never got built.
# The real directory it points at exists regardless -- clang's own bundled
# resource headers (stddef.h, stdarg.h, ...) -- so we use it directly instead
# of recreating a symlink inside dynamatic/, which we are not allowed to
# touch.
CLANG_HEADERS="$DYN/build/llvm-project/lib/clang/18/include"

# This script drives only prebuilt native binaries (clang, opt,
# dynamatic-opt, translate-llvm-to-std, source-rewriter) -- none of that
# needs Python or ninja. Both are pinned elsewhere in this project
# (/home/jayjay/.local/share/uv/python/cpython-3.12-linux-x86_64-gnu/bin/python3.12,
# ~/.local/bin/ninja) for build.sh and bdc/hs/*.py; this script has no call
# site for either, so none is hardcoded here.

CLANG="$LLVM_BIN/clang"
OPT="$LLVM_BIN/opt"
SOURCE_REWRITER="$DYN_BIN/source-rewriter"
TRANSLATE_LLVM_TO_STD="$DYN_BIN/translate-llvm-to-std"
DYNAMATIC_OPT="$DYN_BIN/dynamatic-opt"
DYN_PRAGMAS_PLUGIN="$DYN_LIB/DynPragmasPlugin.so"
MEM_DEP_ANALYSIS_PLUGIN="$DYN_LIB/MemDepAnalysis.so"

for f in "$CLANG" "$OPT" "$SOURCE_REWRITER" "$TRANSLATE_LLVM_TO_STD" \
         "$DYNAMATIC_OPT" "$DYN_PRAGMAS_PLUGIN" "$MEM_DEP_ANALYSIS_PLUGIN"; do
  [ -x "$f" ] || [ -e "$f" ] || { echo "missing required tool: $f"; exit 2; }
done
[ -d "$CLANG_HEADERS" ] || { echo "missing clang resource headers: $CLANG_HEADERS"; exit 2; }

# ---------------------------------------------------------------------------
# Arguments
# ---------------------------------------------------------------------------
KERNEL="${1:-}"
if [ -z "$KERNEL" ]; then
  echo "usage: $0 <kernel-name>   (e.g. $0 fir)"
  echo "kernel must be a directory under kernels/ or dynamatic/integration-test/ containing <kernel>.c"
  exit 2
fi

# Where a kernel lives. This repo's own kernels/ wins over Dynamatic's
# shipped integration-test/ so we can write kernels that exercise op and
# control-flow shapes the shipped suite doesn't reach, without editing the
# vendored tree. Same-named directory in kernels/ shadows the shipped one.
SRC_DIR="$PWD/kernels/$KERNEL"
[ -d "$SRC_DIR" ] || SRC_DIR="$DYN/integration-test/$KERNEL"
# Two of the shipped directories are groups, not tests: integration-test/memory/ holds 23 tests
# (memory/test_memory_1/test_memory_1.c, ...) and sharing/ holds 2. When neither place above has the name, take the
# ONE group member of that name; none or several and the error below stands. Names that resolved before resolve
# exactly as before (research/data/suite/dyn/README.md).
if [ ! -d "$SRC_DIR" ]; then
  NESTED=( "$DYN"/integration-test/*/"$KERNEL"/"$KERNEL".c )
  if [ "${#NESTED[@]}" -eq 1 ] && [ -f "${NESTED[0]}" ]; then SRC_DIR="$(dirname "${NESTED[0]}")"; fi
fi
SRC_C="$SRC_DIR/$KERNEL.c"
[ -f "$SRC_C" ] || { echo "no such kernel source: $SRC_C"; exit 2; }
echo "== $KERNEL: source $SRC_C =="

OUT="build/frontend/$KERNEL"
COMP="$OUT/comp"           # mirrors compile.sh's own $COMP_DIR naming
rm -rf "$OUT"
mkdir -p "$COMP"

# A step failed if its exit code is nonzero. Name it and stop -- do not let a
# later step run against a truncated/garbage file from a step that "mostly"
# worked. (This is the same contract cells/flow.sh's `|| { echo ...; exit 1; }`
# blocks give the PnR gates: printing a failure message must never be
# followed by falling through to exit 0.)
fail() { echo "FAILED at step: $1"; exit 1; }

# A step that "succeeded" but wrote nothing is worse than one that errored,
# because set -e won't catch it. Every stage below is checked for this.
require_nonempty() {
  [ -s "$1" ] || fail "$2 (produced empty output: $1)"
}

echo "== $KERNEL: 0/8 copy source =="
cp "$SRC_C" "$COMP/$KERNEL.c" || fail "copy source"

# ---------------------------------------------------------------------------
# Step 1 -- source-rewriter: disable short-circuit evaluation of && / ||.
# Dynamatic's semantics evaluate both operands of && / || always (no
# short-circuiting), because short-circuiting requires control-dependent
# operand suppression that the elastic dataflow model doesn't give you for
# free. This rewrites the C source in place. compile.sh only skips this step
# when ENABLE_SHORT_CIRCUIT=1; we never want that, so we always run it.
# ---------------------------------------------------------------------------
echo "== $KERNEL: 1/8 source-rewriter (disable short-circuit) =="
"$SOURCE_REWRITER" "$COMP/$KERNEL.c" -- \
  -I "$DYN/include" -I "$SRC_DIR" -I "$CLANG_HEADERS" \
  || fail "source-rewriter"
require_nonempty "$COMP/$KERNEL.c" "source-rewriter"

# ---------------------------------------------------------------------------
# Step 2 -- clang -O0 -emit-llvm, with Dynamatic's pragma-handling plugin.
# -ffp-contract=off (via -Xclang, so it survives clang's driver-level
# argument filtering) stops clang fusing float mul+add into a single op,
# which would hide an operation the handshake lowering needs to see.
# ---------------------------------------------------------------------------
echo "== $KERNEL: 2/8 clang -> LLVM IR =="
"$CLANG" -O0 -funroll-loops -S -emit-llvm "$COMP/$KERNEL.c" \
  -I "$DYN/include" \
  -I "$SRC_DIR" \
  -I "$CLANG_HEADERS" \
  -fplugin="$DYN_PRAGMAS_PLUGIN" \
  -Xclang \
  -ffp-contract=off \
  -o "$COMP/clang.ll" \
  || fail "clang -> LLVM IR"
require_nonempty "$COMP/clang.ll" "clang -> LLVM IR"

# ---------------------------------------------------------------------------
# Step 3 -- sed cleanups on the .ll text (verbatim from compile.sh):
#   - strip "optnone": -ffp-contract=off makes clang add it even though we
#     passed -O0 for real optimization further down via `opt`; optnone would
#     silently veto every pass in step 4.
#   - strip "noinline": clang always adds it; it would block the `inline`
#     pass compile.sh depends on the same way.
#   - strip "target datalayout" / "target triple": mlir-translate's LLVM
#     dialect importer doesn't understand these lines.
# ---------------------------------------------------------------------------
echo "== $KERNEL: 3/8 sed cleanups on .ll =="
sed -i "s/optnone//g" "$COMP/clang.ll" || fail "sed strip optnone"
sed -i "s/noinline//g" "$COMP/clang.ll" || fail "sed strip noinline"
sed -i "s/^target datalayout = .*$//g" "$COMP/clang.ll" || fail "sed strip target datalayout"
sed -i "s/^target triple = .*$//g" "$COMP/clang.ll" || fail "sed strip target triple"
require_nonempty "$COMP/clang.ll" "sed cleanups"

# ---------------------------------------------------------------------------
# Step 4 -- canonicalization passes (verbatim pass list from compile.sh: it
# inlines, promotes stack allocas to SSA registers, canonicalizes loops to
# do-while form, and lowers switches to branches -- all groundwork
# lower-cf-to-handshake later on assumes has already happened).
# ---------------------------------------------------------------------------
echo "== $KERNEL: 4/8 opt canonicalization passes =="
"$OPT" -S \
  -passes="inline,mem2reg,consthoist,instcombine<max-iterations=1000;no-use-loop-info>,function(loop-mssa(licm<no-allowspeculation>)),function(loop(loop-idiom,indvars,loop-deletion)),simplifycfg,loop-rotate,simplifycfg,sink,lowerswitch,simplifycfg,dce" \
  "$COMP/clang.ll" \
  > "$COMP/clang.opt.ll" \
  || fail "opt canonicalization passes"
require_nonempty "$COMP/clang.opt.ll" "opt canonicalization passes"

# ---------------------------------------------------------------------------
# Step 4b (opt-in, BDC_FE_EXITCOND=1; owner 2026-11-14, research/PROGRAM.md):
# LLVM's own exit-test rewrite. indvars turns `i + 1 < n` into `i + 1 != n`
# (with its own proof of the loop invariant), but only when a data layout
# names a legal integer width -- and step 3 strips it, so in step 4 it never
# fires. Here: one more indvars (+ simplifycfg to fold the preheader / LCSSA
# blocks the loop pass manager inserts) on step 4's output, with a data layout
# whose ONLY native width is 32 bits (nothing gets widened to i64), then the
# data layout is stripped again for step 6. Unset: this step does not run and
# every file is what it was.
# Checked with system LLVM 18 on kernels/*: xorshift's loop test becomes
# `icmp ne`; collatz, collatz64, ipow unchanged; isprime: a one-input phi
# folded, the inner increment loses nuw/nsw, an exit phi's operands reorder.
# ---------------------------------------------------------------------------
if [ "${BDC_FE_EXITCOND:-0}" = 1 ]; then
  echo "== $KERNEL: 4b/8 indvars exit-test rewrite (BDC_FE_EXITCOND=1) =="
  { echo 'target datalayout = "e-n32"'; cat "$COMP/clang.opt.ll"; } \
    | "$OPT" -S -passes="function(loop(indvars)),simplifycfg" \
    | sed "s/^target datalayout = .*$//" > "$COMP/clang.opt.iv.ll" \
    || fail "indvars exit-test rewrite"
  require_nonempty "$COMP/clang.opt.iv.ll" "indvars exit-test rewrite"
  mv "$COMP/clang.opt.iv.ll" "$COMP/clang.opt.ll"
fi

# ---------------------------------------------------------------------------
# Step 4f (ON, no knob, since 2026-12-22; research/data/ifconv, adopted after the if_ab A/B: 5 kernels 0.44-0.83 of their
# same-checkout ctl, 40 / 40 PASS / EQUIVALENT / clean; formal A106 sound; regression test research/data/ifconv/regress;
# research/data/validation/trace/valslow M7): if-conversion
# of the kernel's two-armed diamonds / triangles whose arms are safe to run on a discarded path (pure integer
# operations, and loads only of an address the branching block itself has already loaded; no store, call or divider),
# into selects. LLVM's simplifycfg in step 4 folds such a pattern only under its CPU cost threshold, without a reload in
# the arms and with at most 3 phis at the join. bdc/fe_ifconv.py states the exact condition (safety; it has no cost
# bound). Runs before 4d / 4e so that they see the one-block loops it makes. A kernel with nothing to convert is
# written out byte for byte as it came in.
# FE_IFCONV_NEG=1 (negative control, wrong on purpose): an arm's store is accepted and executed always.
# ---------------------------------------------------------------------------
echo "== $KERNEL: 4f/8 if-conversion of safe diamonds =="
python3 bdc/fe_ifconv.py "$COMP/clang.opt.ll" "$COMP/clang.opt.ic.ll" "$OPT" "$KERNEL" > "$COMP/ifconv.txt" \
  || { cat "$COMP/ifconv.txt"; fail "ifconv"; }
cat "$COMP/ifconv.txt"
require_nonempty "$COMP/clang.opt.ic.ll" "ifconv"
mv "$COMP/clang.opt.ic.ll" "$COMP/clang.opt.ll"

# ---------------------------------------------------------------------------
# Step 4d (ON, no knob, since flow v19; research 2026-11-30, adopted by the owner 2026-12-04 16:00 UTC after the v15u2
# A/B: -14.0 % geomean call latency over 69 pairs): LLVM's runtime unrolling by 2 of the kernel's innermost COUNTED
# loops (a trip count SCEV can compute), so a ring trip carries 2 source iterations and pays its handshake / control
# once (one exit test, one loop-back mux per value). A loop with a data-dependent exit (collatz, gcd, ipow, ...) stays
# rolled: the unroller would put an exit test and a steer in every copy, in series (collatz +23.5 % in that A/B); it
# gets the predicated form instead (step 4e, since flow v20). bdc/fe_unroll.py: outer loops are kept rolled (llvm.loop.unroll.disable on their
# latches), then loop-unroll -unroll-runtime -unroll-count=N, indvars (with a 32-bit-only data layout, as step 4b)
# to fold the unroller's second counter into the loop's own, simplifycfg, dce; no instcombine (it makes llvm.smin /
# llvm.abs out of the unrolled selects, which translate-llvm-to-std cannot import); an integer undef the unroller
# leaves becomes 0, and llvm.smin / smax / umin / umax / abs (a trip count with two exit bounds is a min) become icmp +
# select. The kernel is left as it was, with the reason printed, where unrolling would add a divider (a runtime trip
# count with a step other than 1) or another intrinsic call; and where nothing was unrolled, it comes out unchanged.
# ---------------------------------------------------------------------------
# FE_UNROLL_N (opt-in, 2026-12-06, research/data/unroll4): the unroll count, default 2. Unset: unchanged.
UNROLL_N=${FE_UNROLL_N:-2}
echo "== $KERNEL: 4d/8 loop-unroll innermost counted loops x$UNROLL_N =="
python3 bdc/fe_unroll.py "$COMP/clang.opt.ll" "$COMP/clang.opt.un.ll" "$UNROLL_N" "$OPT" "$KERNEL" > "$COMP/unroll.txt" \
  || { cat "$COMP/unroll.txt"; fail "loop-unroll"; }
cat "$COMP/unroll.txt"
require_nonempty "$COMP/clang.opt.un.ll" "loop-unroll"
mv "$COMP/clang.opt.un.ll" "$COMP/clang.opt.ll"

# ---------------------------------------------------------------------------
# Step 4e (ON, no knob, since flow v20; PROGRAM, owner 2026-12-04 16:00 UTC, item 2; research/data/predicate/, adopted by
# the suite13t_s5a_v18pr A/B: -25.7 % geomean call latency over 9 kernels, 32 pairs, none worse than +0.8 %): the
# predicated form of the kernel's DATA-DEPENDENT innermost loops (the ones step 4d keeps rolled), K = PRED_K source
# iterations per trip and ONE exit test per trip. bdc/fe_predicate.py: a single-block loop whose body is pure integer
# arithmetic gets K copies of its body chained on raw values, a guard per copy (the source loop stopped there) and a
# select per handed-on value holding it at that copy; anything else (memory, calls, dividers, more blocks) is left as
# it is. On the hand-built single-loop testbed collatz went 13.78 -> 9.89 (x2) / 8.01 (x4) ns per iteration.
# ---------------------------------------------------------------------------
PRED_K=${FE_PRED_K:-4}   # FE_PRED_K (opt-in, 2026-12-06, research/data/pred8): the copies per trip; unset 4 as before
echo "== $KERNEL: 4e/8 predicated data-dependent innermost loops x$PRED_K =="
python3 bdc/fe_predicate.py "$COMP/clang.opt.ll" "$COMP/clang.opt.pr.ll" "$PRED_K" "$OPT" "$KERNEL" > "$COMP/predicate.txt" \
  || { cat "$COMP/predicate.txt"; fail "predicate"; }
cat "$COMP/predicate.txt"
require_nonempty "$COMP/clang.opt.pr.ll" "predicate"
mv "$COMP/clang.opt.pr.ll" "$COMP/clang.opt.ll"

# ---------------------------------------------------------------------------
# Step 4g (ON, no knob, since flow v33; research/data/prefetch, adopted after the pf_ab A/B: ns_search 0.934 of its
# same-checkout ctl, 4 seeds, PASS / EQUIVALENT / clean; formal A109 sound for the condition the code checks;
# research/data/validation/trace/valslow2 ns_search F1): a one-stage software pipeline of the one load of a counted
# two-block loop with an early exit on the loaded value, in a kernel that writes no memory. Trip l loads the element of
# trip l + 1, guarded by the loop's own bound test (l + 1 < N, else this trip's own element), and carries it to trip
# l + 1 in a phi; the first element is loaded before the loop. bdc/fe_prefetch.py states the exact condition (read-only
# kernel; 0 <= C0 < N <= the row's extent from the C declaration, so every load issued is in the loop's own index range
# and in bounds). Runs after 4d / 4e, on the loop they leave rolled, and before 4h (which then accepts the loop: the two
# compose). A kernel with nothing to rewrite is written out byte for byte as it came in.
# FE_PREFETCH_NEG=1 / =noguard: negative controls (off by one / no bound guard), wrong on purpose.
# ---------------------------------------------------------------------------
echo "== $KERNEL: 4g/8 prefetch the next trip's load =="
python3 bdc/fe_prefetch.py "$COMP/clang.opt.ll" "$COMP/clang.opt.pf.ll" "$OPT" "$KERNEL" "$SRC_C" > "$COMP/prefetch.txt" \
  || { cat "$COMP/prefetch.txt"; fail "prefetch"; }
cat "$COMP/prefetch.txt"
require_nonempty "$COMP/clang.opt.pf.ll" "prefetch"
mv "$COMP/clang.opt.pf.ll" "$COMP/clang.opt.ll"

# ---------------------------------------------------------------------------
# Step 4c (ON by default since 2026-11-18 21:50 UTC; BDC_FE_UREM=0 turns it off; PROGRAM lead 4, subagent divmod):
# unsigned remainder as x - (x / y) * y. Dynamatic's handshake dialect has
# divsi, remsi and divui but no remui (HandshakeArithOps.td), so
# lower-cf-to-handshake stops at every C `%` on unsigned operands ("failed to
# legalize operation 'arith.remui'"). Each `%r = urem iN %x, %y` becomes
#     %bdc.urem.q.r = udiv iN %x, %y
#     %bdc.urem.m.r = mul iN %bdc.urem.q.r, %y
#     %r            = sub iN %x, %bdc.urem.m.r
# (exact in arithmetic mod 2^N for y != 0; y = 0 is UB for urem and udiv alike),
# then early-cse merges the new udiv with an existing `x / y` (digitsum's
# `v % b` and `v / b` become ONE divider). LLVM's own div-rem-pairs pass does
# the pair case but inserts `freeze`, which translate-llvm-to-std crashes on;
# and this runs after step 4 because instcombine there would fold the
# expansion back into urem. A urem line of any other shape (metadata, vector
# types) is left alone and the step fails loudly. The step runs only when the
# KERNEL's own function has a urem: early-cse works on the whole module, and on
# polyn_mult (whose only urems are in main, which step 7 drops) it changed the
# kernel's own loads (checked 2026-11-18: with this test, all 108 other
# fixtures come out byte-identical with the knob on). In a kernel that has a
# urem, early-cse may merge other repeated expressions too. Why on by default:
# it changes only a kernel whose own function has a urem (which otherwise does
# not compile), every committed fixture comes out byte-identical with it on
# (111 / 111), and a fixture built with an opt-in knob would be a setting chosen
# for one kernel, which the automatic path must not carry (owner, auditor T156).
# BDC_FE_UREM=0: this step does not run (the old behaviour).
# ---------------------------------------------------------------------------
if [ "${BDC_FE_UREM:-1}" = 1 ] && awk -v k="@$KERNEL(" 'index($0, "define") == 1 && index($0, k) { f = 1 }
     f && / = urem / { found = 1 } f && /^}/ { f = 0 } END { exit !found }' "$COMP/clang.opt.ll"; then
  echo "== $KERNEL: 4c/8 urem -> udiv, mul, sub + early-cse (BDC_FE_UREM=1) =="
  sed -E 's/^([[:space:]]*)%([-a-zA-Z$._0-9]+) = urem (i[0-9]+) ([^,]+), ([^,]+)$/\1%bdc.urem.q.\2 = udiv \3 \4, \5\n\1%bdc.urem.m.\2 = mul \3 %bdc.urem.q.\2, \5\n\1%\2 = sub \3 \4, %bdc.urem.m.\2/' \
    "$COMP/clang.opt.ll" > "$COMP/clang.opt.urem.ll" || fail "urem rewrite"
  ! grep -q ' = urem ' "$COMP/clang.opt.urem.ll" || fail "urem rewrite (a urem of an unexpected shape is left)"
  "$OPT" -S -passes=early-cse "$COMP/clang.opt.urem.ll" > "$COMP/clang.opt.cse.ll" || fail "early-cse after urem rewrite"
  require_nonempty "$COMP/clang.opt.cse.ll" "early-cse after urem rewrite"
  mv "$COMP/clang.opt.cse.ll" "$COMP/clang.opt.ll"
  rm -f "$COMP/clang.opt.urem.ll"
fi

# ---------------------------------------------------------------------------
# Step 4h (ON, no knob, since flow v33; research/data/exitmerge, adopted after the loopexit_ab / loopexit2_ab A/Bs; formal A107 sound,
# A110 handled below; research/data/trace37 binary_search, M7 family, break form; v2 exitwide helper 2026-12-22, formal
# A107 Q4 / Q5): ONE exit steer per trip for a two-block loop -- a header with an early exit and a latch that holds
# only total pure integer ops (e.g. the induction update and its bound test; prime's i * i > n; one-entry phis). The
# latch's ops move into the header (in parallel with the body's load), the header branches once on "continue" (= the
# early exit not taken and the latch's test passed), and which exit was taken is told apart after the loop (the exit
# phis become selects on the break test, or an exit block branches on it). bdc/fe_exitmerge.py states the exact condition (nothing moves but the latch's add / sub / mul /
# shifts / logic / icmp / select / casts -- no divider, load, store or call; a header with a store or call is
# refused; a kernel with a switch / indirectbr / callbr, or a phi it cannot parse in full, is refused). Runs last of
# the IR steps: after 4d / 4e (which see the loop as the C has it) and after 4g's prefetch (whose loop it then
# accepts: the two compose). A kernel with nothing to rewrite is written out byte for byte as it came in.
# Formal A110: where 4h's output lowers to a cond_br to one block twice (canonicalize folded a passthrough exit into X's
# edge), the kernel is compiled again from the start without this step (the check before lower-cf-to-handshake;
# FE_EXITMERGE_A110 is that re-run's own switch, not a knob).
# FE_EXITMERGE_NEG=exit / =nexti / =pol: negative controls (the other exit's value; the next i at the break exit; the
# merged branch's exit constant inverted).
# ---------------------------------------------------------------------------
if [ -z "${FE_EXITMERGE_A110:-}" ]; then
  echo "== $KERNEL: 4h/8 one exit steer per trip for break loops =="
  python3 bdc/fe_exitmerge.py "$COMP/clang.opt.ll" "$COMP/clang.opt.em.ll" "$OPT" "$KERNEL" > "$COMP/exitmerge.txt" \
    || { cat "$COMP/exitmerge.txt"; fail "exitmerge"; }
  cat "$COMP/exitmerge.txt"
  require_nonempty "$COMP/clang.opt.em.ll" "exitmerge"
  mv "$COMP/clang.opt.em.ll" "$COMP/clang.opt.ll"
else
  # The re-run of a compile whose 4h output met formal A110's shape (see the check before lower-cf-to-handshake): the
  # kernel is compiled without 4h, and exitmerge.txt says so.
  echo "fe_exitmerge: $KERNEL refused after lowering: $FE_EXITMERGE_A110; compiled without step 4h (formal A110)" \
    | tee "$COMP/exitmerge.txt"
fi

# ---------------------------------------------------------------------------
# Step 5 -- memory dependence analysis. Attaches !dest.ops metadata to
# load/store pairs so the handshake lowering knows which memory accesses
# must be ordered against each other. A no-op for kernels with no array
# accesses (test_loop_free, gcd), which is expected, not a failure.
# ---------------------------------------------------------------------------
echo "== $KERNEL: 5/8 mem-dep-analysis =="
"$OPT" -S \
  -load-pass-plugin "$MEM_DEP_ANALYSIS_PLUGIN" \
  -passes="mem-dep-analysis" \
  -polly-process-unprofitable \
  "$COMP/clang.opt.ll" \
  > "$COMP/clang.opt.dep.ll" \
  || fail "mem-dep-analysis"
require_nonempty "$COMP/clang.opt.dep.ll" "mem-dep-analysis"

# ---------------------------------------------------------------------------
# Step 6 -- LLVM IR -> MLIR `cf` dialect.
# ---------------------------------------------------------------------------
echo "== $KERNEL: 6/8 translate-llvm-to-std -> cf.mlir =="
"$TRANSLATE_LLVM_TO_STD" \
  "$COMP/clang.opt.dep.ll" \
  -function-name "$KERNEL" \
  -csource "$SRC_C" \
  -dynamatic-path "$DYN" \
  -o "$COMP/cf.mlir" \
  || fail "translate-llvm-to-std"
require_nonempty "$COMP/cf.mlir" "translate-llvm-to-std"

# ---------------------------------------------------------------------------
# Step 7 -- cf-level transformations, then lower cf -> handshake.
# Four dynamatic-opt invocations, each writing the file the next one reads,
# same as compile.sh's non-FTD, non-straight-to-queue, non-duplication path
# (the driver's default: FAST_TOKEN_DELIVERY=0, STRAIGHT_TO_QUEUE=0,
# ENABLE_DUPLICATION unset).
#
# The DISABLE_LSQ branch point in compile.sh has no established default in
# this environment (it's a positional argument the driver would normally
# supply). We always take the --mark-memory-interfaces branch rather than
# --force-memory-interface="force-mc=true": it's the more general pass (lets
# Dynamatic pick MC vs LSQ per access pattern instead of forcing MC
# everywhere) and, empirically, none of the four kernels here have memory
# access patterns requiring an actual LSQ, so it produces the same MC-only
# result --force-mc=true would while remaining correct for kernels that
# would need an LSQ.
# ---------------------------------------------------------------------------
echo "== $KERNEL: 7/8 cf transformations + lower-cf-to-handshake =="
"$DYNAMATIC_OPT" \
  --allow-unregistered-dialect \
  "$COMP/cf.mlir" \
  --drop-unlisted-functions="function-names=$KERNEL" \
  --func-set-arg-names="source=$SRC_C" \
  --flatten-memref-row-major \
  --canonicalize \
  --arith-reduce-strength="max-adder-depth-mul=3" \
  --push-constants \
  > "$COMP/cf_transformed.mlir" \
  || fail "cf transformations"
require_nonempty "$COMP/cf_transformed.mlir" "cf transformations"

"$DYNAMATIC_OPT" \
  --allow-unregistered-dialect \
  "$COMP/cf_transformed.mlir" \
  --consume-producer-output-attr-marker \
  > "$COMP/cf_consumed_pragmarkers.mlir" \
  || fail "consume producer-output pragma markers"
require_nonempty "$COMP/cf_consumed_pragmarkers.mlir" "consume producer-output pragma markers"

# Store loops (step 4e, adopted 2026-12-06, research/data/storegen): a store-predicated loop's two stores alias off the path
# (the second repeats the first's write), so --mark-memory-interfaces would give them an LSQ, which bdc lowers none of.
# Step 4e makes that form only in a kernel whose one memory access is the loop's store, so force-mc changes only that
# pair's interface: one mem_controller with Dynamatic's deps list (store0 <-> store1, distance 0), which bdc's
# pstore_rewrite turns into the RAM's two ports where it proves them disjoint (checked at the end; else made again).
MEMIF=--mark-memory-interfaces
if grep -q "store-predicated" "$COMP/predicate.txt"; then
  MEMIF=--force-memory-interface="force-mc=true"
  echo "== $KERNEL: 7/8 a store-predicated loop; force-mc =="
fi
"$DYNAMATIC_OPT" "$COMP/cf_consumed_pragmarkers.mlir" \
  "$MEMIF" \
  > "$COMP/cf_mem_interface_marked.mlir" \
  || fail "mark memory interfaces"
require_nonempty "$COMP/cf_mem_interface_marked.mlir" "mark memory interfaces"

# lower-cf-to-handshake miscompiles a cond_br whose two successors are the same block with different arguments: the
# false edge gets the true edge's values (formal A110: gy7, gx129, gv1). Refuse it here, loudly; bdc/samecond_check.py.
# Step 4h can make that shape (its exit block X, when canonicalize folds a passthrough exit into the edge). Then the
# whole kernel is compiled again from the start without 4h, with the caller's own fallback switches (FE_A110_ENTRY):
# the refusal is decided on the file that is lowered, not predicted. Without 4h the shape fails as before.
if ! SC=$(python3 bdc/samecond_check.py "$COMP/cf_mem_interface_marked.mlir"); then
  echo "$SC"
  if [ -z "${FE_EXITMERGE_A110:-}" ] && grep -q "given one exit" "$COMP/exitmerge.txt"; then
    echo "== $KERNEL: step 4h's output has a cond_br to one block twice (formal A110); compiling again without 4h =="
    U=${FE_A110_ENTRY#u=}; U=${U%%:p=*}; P=${FE_A110_ENTRY##*:p=}
    exec env -u FE_UNROLL_MEMOK_FALLBACK -u FE_PRED_STORE_FALLBACK ${U:+FE_UNROLL_MEMOK_FALLBACK=$U} \
      ${P:+FE_PRED_STORE_FALLBACK=$P} FE_EXITMERGE_A110="a cond_br to one block twice in cf_mem_interface_marked.mlir" \
      bash "$SELF" "$KERNEL"
  fi
  fail "a cond_br to one block twice, which lower-cf-to-handshake miscompiles (formal A110)"
fi

"$DYNAMATIC_OPT" "$COMP/cf_mem_interface_marked.mlir" \
  --lower-cf-to-handshake \
  > "$COMP/handshake.mlir" \
  || fail "lower-cf-to-handshake"
require_nonempty "$COMP/handshake.mlir" "lower-cf-to-handshake"

# ---------------------------------------------------------------------------
# Step 8 -- handshake-level transformations. This is the deliverable file.
#   --handshake-deactivate-mem-dependencies / --handshake-replace-memory-interfaces:
#     resolve the interface markers step 7 attached into real mem_controller
#     / lsq ops.
#   --handshake-remove-unused-memrefs: drop memref args nothing reads/writes.
#   --handshake-optimize-bitwidths: narrow channel widths where legal (e.g.
#     the array-index channels above end up i10, not i32).
#   --handshake-materialize: enforces one-producer/one-consumer per SSA
#     value by inserting fork/sink -- this is the channel discipline the rest
#     of this project's op->cell mapping is built on.
#   --handshake-infer-basic-blocks: tags any operation step 7/8 introduced
#     without a handshake.bb attribute (forks, sinks, materialized ops).
# We stop here. --handshake-place-buffers is never run -- see header comment.
# ---------------------------------------------------------------------------
echo "== $KERNEL: 8/8 handshake transformations -> handshake_transformed.mlir =="
"$DYNAMATIC_OPT" "$COMP/handshake.mlir" \
  --handshake-deactivate-mem-dependencies --handshake-replace-memory-interfaces \
  --handshake-remove-unused-memrefs \
  --handshake-optimize-bitwidths \
  --handshake-materialize --handshake-infer-basic-blocks \
  > "$COMP/handshake_transformed.mlir" \
  || fail "handshake transformations"
require_nonempty "$COMP/handshake_transformed.mlir" "handshake transformations"

# ---------------------------------------------------------------------------
# Step 9 (with step 4e, since flow v20; research/data/predicate/, adopted by the suite13t_s5a_v18pr A/B): when step 4e
# predicated a loop, one source-fired constant per reader (bdc/fe_const_split.py, the unrw helper's const_split.py).
# One block then holds K copies of the body, and Dynamatic gives a block ONE source -> fork -> constant per value: a
# shared constant's fork waits for all its readers, which couples copy K's readers to copy 1's. A source fires without
# bound, so each reader sees the same tokens. A kernel with no predicated loop is left byte for byte as it was.
# ---------------------------------------------------------------------------
if grep -q "loop(s) predicated" "$COMP/predicate.txt"; then
  echo "== $KERNEL: 9/9 const_split (a loop was predicated) =="
  rc=0; python3 bdc/fe_const_split.py "$COMP/handshake_transformed.mlir" "$COMP/handshake_transformed.cs.mlir" || rc=$?
  case $rc in
    0) require_nonempty "$COMP/handshake_transformed.cs.mlir" "const_split"
       mv "$COMP/handshake_transformed.cs.mlir" "$COMP/handshake_transformed.mlir";;
    3) rm -f "$COMP/handshake_transformed.cs.mlir"; echo "const_split: no source-fired constant to split; unchanged";;
    *) fail "const_split";;
  esac
fi

# ---------------------------------------------------------------------------
# Step 4d's memory refusal is lifted (since 2026-12-06, no knob; PROGRAM, owner 2026-12-06 03:50 UTC, "surely you can
# just chain arbiters"; research/data/unrollmem RESULT): a loop whose copies add memory accesses is unrolled, and the
# unrolled form is kept only under criterion C -- every controller has at most 2 accessors or bdc banks it
# (bdc/fe_unroll_check.py) -- and only if Dynamatic placed no LSQ (bdc lowers none). Otherwise the kernel is made again
# from the start with FE_UNROLL_MEMOK_FALLBACK=1 (frontend.sh's own switch), i.e. exactly as before the lift. Measured:
# C's kernels 46 pairs -33.3 %, what it keeps rolled +12.4 % had it been unrolled (a 3-way tree up to +55 %).
# ---------------------------------------------------------------------------
if grep -q "memory accesses added" "$COMP/unroll.txt" && [ "${FE_UNROLL_MEMOK_FALLBACK:-0}" != 1 ]; then
  if grep -q ' = lsq\[' "$COMP/handshake_transformed.mlir" \
     || ! python3 bdc/fe_unroll_check.py "$COMP/handshake_transformed.mlir"; then
    echo "== $KERNEL: the unrolled form has an LSQ or fails criterion C; made again rolled =="
    exec env FE_UNROLL_MEMOK_FALLBACK=1 bash "$0" "$KERNEL"
  fi
fi

# Store loops (above): the form pays only as bdc's predicated store on the RAM's two ports; chained on one port it
# was +16.9 % (research/data/storepred). bdc/fe_pstore_check.py runs bdc's own match and proof; where they fail (or an
# LSQ appeared), the kernel is made again from the start without the store form (FE_PRED_STORE_FALLBACK=1).
if grep -q "store-predicated" "$COMP/predicate.txt" && [ "${FE_PRED_STORE_NEG:-0}" != 1 ]; then   # neg: wrong on purpose
  if grep -q ' = lsq\[' "$COMP/handshake_transformed.mlir" \
     || ! python3 bdc/fe_pstore_check.py "$COMP/handshake_transformed.mlir"; then
    echo "== $KERNEL: store loop: bdc would not take the store pair on two ports; made again without the store form =="
    exec env FE_PRED_STORE_FALLBACK=1 bash "$0" "$KERNEL"
  fi
fi

echo "== $KERNEL: done -> $COMP/handshake_transformed.mlir =="
