# repin_body.py FILE: the pin edit shared by the Dynamatic bodies (vdyn.sh, dynedge38_u8.sh, dynedge38_u8b.sh, dynedge38_u4b_body.sh)
import sys, re
p = sys.argv[1]; s = open(p).read(); n0 = s
def rep(old, new, count=1):
    global s
    assert s.count(old) == count, (p, old[:80], s.count(old))
    s = s.replace(old, new)
# 1. the worktree at the pin commit (pin38.sh), not 8acc13adfc
old_wt = '''T8=$RUNS/t8; git worktree add -q --detach "$T8" 8acc13adfc > /dev/null 2>&1 || { echo "status=FLOW-FAILED kernel=$K seed=$S (worktree at 8acc13adfc)" > "$OUT/result.txt"; exit 0; }
cd "$T8" || exit 0
[ "$(git rev-parse HEAD:cells/gls)" = 509229e060058417fcd0e720ebab87cd9bd599b7 ] && [ "$(git rev-parse HEAD:research/tools/dyn38)" = 931a6cd90692866b4d36fc1dc87ac31b0b688b50 ] \\
  || { echo "status=FLOW-FAILED task=$TASK (cells/gls or research/tools/dyn38 is not dynedge38_c's 8acc13adfc)" > "$OUT/result.txt"; exit 0; }
cells/verify/toolchain.sh >> "$OUT/toolchain.txt" 2>&1 \\
  || { echo "status=FLOW-FAILED kernel=$K seed=$S (cells/verify/toolchain.sh at 8acc13adfc)" > "$OUT/result.txt"; exit 0; }
'''
new_wt = '''# the tool pin (research/tools/dyn38c/pin38.sh, re-pinned 2026-12-22 from 8acc13adfc's vvp to the generator switch commit):
# a worktree at the pin commit, its research/tools/dyn38, cells/gls and generator checked there, and nextpnr the image's
. research/tools/dyn38c/pin38.sh || { echo "status=FLOW-FAILED task=$TASK (research/tools/dyn38c/pin38.sh)" > "$OUT/result.txt"; exit 0; }
PIN=$(pin38_commit) || { echo "status=FLOW-FAILED kernel=$K seed=$S (no commit of this checkout has pin38.sh's dyn38 / cells/gls / generator)" > "$OUT/result.txt"; exit 0; }
T8=$RUNS/t8; git worktree add -q --detach "$T8" "$PIN" > /dev/null 2>&1 || { echo "status=FLOW-FAILED kernel=$K seed=$S (worktree at the pin $PIN)" > "$OUT/result.txt"; exit 0; }
cd "$T8" || exit 0
[ "$(git rev-parse HEAD)" = "$PIN" ] && pin38_ok HEAD \\
  || { echo "status=FLOW-FAILED task=$TASK (cells/gls, research/tools/dyn38 or the generator at ${PIN:0:10} is not pin38.sh's)" > "$OUT/result.txt"; exit 0; }
cells/verify/toolchain.sh >> "$OUT/toolchain.txt" 2>&1 \\
  || { echo "status=FLOW-FAILED kernel=$K seed=$S (cells/verify/toolchain.sh at the pin ${PIN:0:10})" > "$OUT/result.txt"; exit 0; }
NP=$(sha256sum "$TC"/openxc7/bin/nextpnr-xilinx | cut -c1-16)
[ "$NP" = "$PIN38_NEXTPNR" ] || { echo "status=FLOW-FAILED kernel=$K seed=$S (nextpnr $NP is not the Dynamatic image's $PIN38_NEXTPNR; TC=$TC)" > "$OUT/result.txt"; exit 0; }
echo "pin ${PIN:0:10} (research/tools/dyn38c/pin38.sh: research/tools/dyn38 ${PIN38_DYN38:0:10}, cells/gls ${PIN38_GLS:0:10}, generator $PIN38_GEN, tag $PIN38_TAG)" >> "$OUT/task.txt"
'''
rep(old_wt, new_wt)
# 2. the resume cache: edge38_cache_gensim.patch (the switched edge38.sh), not edge38_cache.patch
old_rs = '''# A RESUMED task (DYN38_RESUME=1: the resume wrappers) runs edge38.sh with research/tools/dyn38c/edge38_cache.patch (see its
# header): the saved rows are only a cache and the search replays from the top of the ladder, so a resumed search makes
# exactly the uninterrupted one's runs (8acc13adfc's resume could leave periods of an interrupted window unrun). Without
# DYN38_RESUME, 8acc13adfc's edge38.sh runs unchanged.
if [ "${DYN38_RESUME:-0}" = 1 ]; then
  git apply "$OLDPWD/research/tools/dyn38c/edge38_cache.patch" && sha256sum -c --quiet "$OLDPWD/research/tools/dyn38c/edge38_cache.sha256" \\
    || { echo "status=FLOW-FAILED kernel=$K seed=$S (research/tools/dyn38c/edge38_cache.patch did not apply to 8acc13adfc's edge38.sh)" > "$OUT/result.txt"; exit 0; }
  echo "research/tools/dyn38c/edge38_cache.patch applied (DYN38_RESUME=1)" >> "$OUT/task.txt"
fi
'''
new_rs = '''# A RESUMED task (DYN38_RESUME=1: the resume wrappers) runs edge38.sh with research/tools/dyn38c/edge38_cache_gensim.patch
# (edge38_cache.patch rebased onto the switched edge38.sh; see its header): the saved rows are only a cache and the search
# replays from the top of the ladder, so a resumed search makes exactly the uninterrupted one's runs, and rows saved under
# another pin (8acc13adfc's vvp) are never used (OUT/sweep/sim.txt). Without DYN38_RESUME, the pin's edge38.sh runs unchanged.
if [ "${DYN38_RESUME:-0}" = 1 ]; then
  git apply "$OLDPWD/research/tools/dyn38c/edge38_cache_gensim.patch" && sha256sum -c --quiet "$OLDPWD/research/tools/dyn38c/edge38_cache_gensim.sha256" \\
    || { echo "status=FLOW-FAILED kernel=$K seed=$S (research/tools/dyn38c/edge38_cache_gensim.patch did not apply to the pin's edge38.sh)" > "$OUT/result.txt"; exit 0; }
  echo "research/tools/dyn38c/edge38_cache_gensim.patch applied (DYN38_RESUME=1)" >> "$OUT/task.txt"
fi
'''
if old_rs in s:
    rep(old_rs, new_rs)
else:
    assert 'edge38_cache' not in s, p   # dynedge38_u8b.sh has no resume block (as before)
# 3. the nextpnr line: checked above, printed as before
rep('''echo "nextpnr $(sha256sum "$TC"/openxc7/bin/nextpnr-xilinx | cut -c1-16)" >> "$OUT/task.txt"''', '''echo "nextpnr $NP" >> "$OUT/task.txt"''')
open(p, 'w').write(s)
print(p, "edited")
