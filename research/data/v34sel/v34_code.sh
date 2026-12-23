#!/bin/bash
# v34_code.sh -- sourced by research/data/v34sel/v34_build.sh (and by checks/v34check_neg.sh) from the checkout's root: is this
# checkout the code flow v34's refresh was drafted and start-tested for (research/data/v34sel/README.md)?  The rule code and the
# flow code are pinned HERE and nowhere else.
#   v34_check            0 if so; else prints the first reason and returns 1.
#   v34_flow_code        "flow_code=<12 hex> flow_dirty=0|1": sha1 over "<path> <blob id>" of every file under V34_FLOW_PATHS
#                        (tracked files of a directory and untracked ones git does not ignore; working blobs, as
#                        research/tools/static/rule_code.sh does for RULE_PATHS), LC_ALL=C order.  It identifies what the rule
#                        code does not (land341b README sec. 6, audit T273 V-4): the suite verdict (suite_one.sh,
#                        signoff_verdict.sh, corner_tri.py), the sizer loop around rule() (auto_size.sh), the GLS and its
#                        generator (cells/gls, the speed/gen sources), the kernel-window rule (kwin_sum.py, bench_sta.py),
#                        the controls (route_ctl.sh), the area count (area.py), the build (build_bench.sh, flow.sh, lane2.sh)
#                        and this refresh's own body, task list and fingerprints.
#   v32_emit FIXTURE / v32_tc   from research/data/v32/v32_code.sh, unchanged (flow v34's nextpnr is v32's: npnr_a21
#                        e5015ac1c00ecc25).
# v34_check = (1) flow v30's code outside the candidates (v33_check's first test); (2) research/data/v34sel/fingerprints_v33.txt as the
# checkout has it (v32_check's kinds: emission, committed fixtures, steps present / absent) and research/data/v34sel/fingerprints.txt
# (v34's own greps); (3) the rule
# code (rule_code.sh) = V34_RULE_CODE with code_dirty=0; (4) the flow code = V34_FLOW_CODE with flow_dirty=0.
# A checkout at another rule code (v34 8775aff33888, v34.1a 38b998c0e8d1, ...), with RULE_CORNERS changed, with any file
# under the flow paths edited, or with a fixture v33 pins changed fails it (checks/v34check_neg.sh shows each).
# RE-PIN: when the stack the refresh is filed at moves, set both codes from that checkout (rule_code.sh .; v34_flow_code)
# and re-run checks/v34check_neg.sh there; nothing else holds a code.
. research/data/v32/v32_code.sh
V34_RULE_CODE=9e84d69e6af3      # set by research/data/v34sel/pin_codes.sh: v34.1b rule code at the stack the refresh is filed at
V34_FLOW_CODE=4d7c9b50b038      # set by research/data/v34sel/pin_codes.sh at the stack the refresh is filed at
V34_FLOW_PATHS="research/data/v34sel/arm.sh research/data/v34sel/selline.patch research/data/v34sel/v34_build.sh research/data/v34sel/tasks_v34.txt research/data/v34sel/fingerprints.txt research/data/v34sel/fingerprints_v33.txt
 research/tools/suite/suite_one.sh research/tools/auto/auto_size.sh research/tools/verdict research/tools/eventgraph/bench_gate.sh
 research/tools/eventgraph/gensim.sh research/tools/eventgraph/simagg.sh research/tools/margin/margin_gate.sh
 research/tools/ctl/route_ctl.sh research/tools/static/area.py research/tools/band_inst_list.py research/tools/compile_slot.sh
 research/tools/suite/runstable.sh research/tools/suite/oracle.sh research/tools/suite/oracle_mem.sh
 research/tools/fifteen/lane2.sh research/tools/fifteen/kernel_oracle.sh cells/hw/build_bench.sh cells/flow.sh cells/gls
 research/data/speed/gen/gen_sim.py research/data/speed/gen/netparse.py research/data/speed/gen/ext.py research/data/speed/gen/rt.c
 research/data/speed/gen/rt_ext.c research/data/speed/gen/bench.c research/data/speed/gen/bench_dyn.c"
v34_flow_code() {
  local L D=0
  L=$( for p in $V34_FLOW_PATHS; do
         if [ -d "$p" ]; then { git ls-files -- "$p"; git ls-files --others --exclude-standard -- "$p"; } | grep -v '__pycache__\|\.pyc$'
         elif [ -f "$p" ]; then echo "$p"
         else echo "$p MISSING"; fi
       done | LC_ALL=C sort -u | while read -r f x; do
         if [ -n "${x:-}" ]; then echo "$f MISSING"; else echo "$f $(git hash-object "$f")"; fi
       done )
  # shellcheck disable=SC2086
  git diff --quiet HEAD -- $V34_FLOW_PATHS 2>/dev/null || D=1
  # shellcheck disable=SC2086
  [ -n "$(git ls-files --others --exclude-standard -- $V34_FLOW_PATHS 2>/dev/null)" ] && D=1
  echo "flow_code=$(echo "$L" | sha1sum | cut -c1-12) flow_dirty=$D"
}
v34_check() {
  # (1) flow v30's code outside the candidates, as v32_check / v33_check test it first
  grep -q "^TRIP_FUSE = True" bdc/emit.py && grep -q "^def _sink_classes" bdc/emit.py \
    && grep -q "The lap cut (the rule since flow v29" cells/verify/skew.py && ! grep -q 'X4_ALWAYS:-0' research/tools/suite/suite_x4.sh \
    && grep -q 'BDC_MAX_FUSE_NODES", "128"' bdc/emit.py \
    && grep -q 'BDC_LINK_FASTFALL = not _auto.has_memory(func)' bdc/emit.py \
    || { echo "not flow v30's code outside the candidates (or ffm's fast fall landed: v34 does not carry ffm)"; return 1; }
  # (2) the fingerprints: research/data/v34sel/fingerprints_v33.txt as the checkout has it (flow v33's emission, fixtures and steps; a
  # landing that changes it, e.g. divack's lines, changes the flow code, which pins it) and v34's own lines
  local FP kind p want why got n=0 rc fc
  for FP in research/data/v34sel/fingerprints_v33.txt research/data/v34sel/fingerprints.txt; do [ -f $FP ] || { echo "no $FP"; return 1; }; done
  while IFS=$'\t' read -r kind p want why; do
    case $kind in
      ""|\#*) continue;;
      emit) got=$(v32_emit "$p"); [ "$got" = "$want" ] || { echo "not flow v34's bdc: $p emits $got, v34 emits $want [$why]"; return 1; };;
      fixture) [ -f "$p" ] && got=$(md5sum < "$p" | cut -c1-8) || got=-   # want "-": the form must not exist
               [ "$got" = "$want" ] || { echo "not flow v34's fixture: $p is $got, v34's is $want [$why]"; return 1; };;
      grep) grep -q -- "$want" "$p" 2>/dev/null || { echo "not flow v34: $p lacks '$want' [$why]"; return 1; };;
      grep-absent) ! grep -q -- "$want" "$p" 2>/dev/null || { echo "not flow v34: $p has '$want' [$why]"; return 1; };;
      *) echo "fingerprints.txt: kind $kind"; return 1;;
    esac
    n=$((n + 1))
  done < <(cat research/data/v34sel/fingerprints_v33.txt research/data/v34sel/fingerprints.txt)
  [ $n -gt 0 ] || { echo "the fingerprint files have no lines"; return 1; }
  # (3) the rule code (what decides CLEAN / NOT-CLEAN: rule(), race_check(), RULE_CORNERS, size_step.sh, the sign-off audit)
  rc=$(research/tools/static/rule_code.sh . 2>/dev/null)
  case "$rc" in
    "rule_code=$V34_RULE_CODE "*" code_dirty=0") ;;
    *) echo "not flow v34's rule: rule_code.sh says '$rc', v34 pins rule_code=$V34_RULE_CODE code_dirty=0"; return 1;;
  esac
  # (4) the flow code (the verdict, the sizer loop, the GLS, the kernel window, the controls, area, the build, this body)
  fc=$(v34_flow_code)
  [ "$fc" = "flow_code=$V34_FLOW_CODE flow_dirty=0" ] \
    || { echo "not flow v34's flow: v34_flow_code says '$fc', v34 pins flow_code=$V34_FLOW_CODE flow_dirty=0"; return 1; }
  return 0
}
