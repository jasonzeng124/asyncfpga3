# pin38.sh -- the tool pin of the Dynamatic farm bodies (sourced, not run): research/data/validation/vdyn.sh (and vdynr.sh
# around it), research/data/unroll8/dynedge38_u8.sh / dynedge38_u8b.sh, research/data/dynsame/dynedge38_u4b_body.sh,
# research/data/unroll8/local_tools/job_dyn.sh. Every Dynamatic column is made by ONE pipeline: the bodies run
# research/tools/dyn38/run38.sh in a worktree at the pin commit, never at the checkout, so a later change of HEAD's tools
# (ours) cannot move a Dynamatic number, and two requests filed weeks apart give the same verdicts on the same route.
# Re-pinned 2026-12-22 (helper dynrepin) from 8acc13adfc (cells/gls 509229e060, research/tools/dyn38 931a6cd906: iverilog +
# vvp) to the generator switch (research/data/speed/held/switch/: gensim_switch.patch): the pin is the FIRST commit of
# this checkout's history at which research/tools/dyn38, cells/gls and the generator (research/data/speed/gen's 7 source
# files + research/tools/eventgraph/gensim.sh, as git blob ids) are all as below -- the switch commit, found by content
# because its hash was not known when the pin was written. The bodies check the three again in the worktree, check
# nextpnr (the Dynamatic image's), and print the commit in task.txt. A re-pin = new values here (pin38_show prints a
# checkout's) and a new research/tools/dyn38c/edge38_cache_*.patch if edge38.sh changed; edge38's resume cache keeps
# rows of one pin only (OUT/sweep/sim.txt names the commit), so no search resumes across a re-pin.
PIN38_DYN38=2744ccba9308f639b55294c627a6ec4d2a76839a   # research/tools/dyn38 (gensim_switch.patch: gls38 / sweep38 / edge38 / run38)
PIN38_GLS=57c2c91a99d3f5a46f7b4cfb76dcba3710b39343     # cells/gls (registered DSP B cascade, RAMB18 port B, gsplit, ...)
PIN38_GEN=c30c6bdca5ebe829                             # pin38_gen: the generator's 7 files + gensim.sh (gcc -O1)
PIN38_NEXTPNR=6e5d224472232d5d                         # $TC/openxc7/bin/nextpnr-xilinx, sha256 (the image's; never npnr_a18)
PIN38_FILES="research/data/speed/gen/gen_sim.py research/data/speed/gen/netparse.py research/data/speed/gen/ext.py research/data/speed/gen/rt.c research/data/speed/gen/rt_ext.c research/data/speed/gen/bench.c research/data/speed/gen/bench_dyn.c research/tools/eventgraph/gensim.sh"
PIN38_TAG=g$(echo "$PIN38_DYN38 $PIN38_GLS $PIN38_GEN" | sha1sum | cut -c1-8)   # names resume state per pin
pin38_gen() {   # pin38_gen [COMMIT]: the generator's key at COMMIT (default HEAD)
  local c=${1:-HEAD} f
  for f in $PIN38_FILES; do git rev-parse -q --verify "$c:$f" || echo "missing:$f"; done | sha1sum | cut -c1-16
}
pin38_ok() {   # pin38_ok [COMMIT]: rc 0 when dyn38, cells/gls and the generator at COMMIT are the pin's
  local c=${1:-HEAD}
  [ "$(git rev-parse -q --verify "$c:research/tools/dyn38")" = "$PIN38_DYN38" ] \
    && [ "$(git rev-parse -q --verify "$c:cells/gls")" = "$PIN38_GLS" ] && [ "$(pin38_gen "$c")" = "$PIN38_GEN" ]
}
pin38_commit() {   # the pin commit: the oldest commit of HEAD's history at which pin38_ok holds (empty if none)
  local c
  for c in $(git rev-list --reverse HEAD -- research/tools/dyn38 cells/gls $PIN38_FILES); do
    pin38_ok "$c" && { echo "$c"; return 0; }
  done
  return 1
}
pin38_show() {   # for a re-pin or a landing check: this checkout's values and the pin's
  echo "HEAD $(git rev-parse --short=10 HEAD): research/tools/dyn38 $(git rev-parse HEAD:research/tools/dyn38) (pin $PIN38_DYN38)"
  echo "  cells/gls $(git rev-parse HEAD:cells/gls) (pin $PIN38_GLS); generator $(pin38_gen) (pin $PIN38_GEN); tag $PIN38_TAG"
  echo "  pin commit: $(pin38_commit || echo "NONE (no commit of this history has the pinned tools)")"
}
