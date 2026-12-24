#!/bin/bash
# v32_code.sh -- sourced by research/data/v32/v32_build.sh, v32_edge.sh and v32_dyn.sh from the checkout's root: is this
# checkout flow v32's code for the ADOPTED set research/data/v32/mk_v32.py was last run for (research/data/v32/README.md)?
#   v32_check            0 if so; else prints the first reason and returns 1.
#   v32_emit FIXTURE     the md5 (8 hex) of the kernel.v this checkout's bdc emits from FIXTURE, line 1 (the source path)
#                        ignored, under flow v30's bdc environment (the BDC_* knobs of its export line; BDC_AUTO=1 on
#                        emit.py, as suite_one.sh's compile step), every other BDC_* unset; "FAIL" if bdc refuses it.
#                        (v31_code.sh's v31_emit, renamed.)
# The check is by EMISSION and by the committed FIXTURES, not by grepping bdc's source, so a landing commit that words a patch
# differently still passes, and any other bdc change, a patch landed that ADOPTED does not name, or a fixture the frontend
# step did not make, fails it. research/data/v32/fingerprints.txt (written by mk_v32.py from scan/table16.tsv) lists:
#   emit     PATH MD5   v32_emit PATH must give MD5 (M3's test_memory_10; collatz, no candidate; one fixture per bdc patch:
#                       the subset's md5 if adopted, HEAD's if not)
#   fixture  PATH MD5   the committed fixture's md5 (8): a frontend step's output if adopted, HEAD's if not; MD5 '-' = no such file
#                       (a form the step's output does not have, e.g. xbingcd p8 without ifconv)
#   grep / grep-absent  PATH WORD   a step / the rule half present (adopted) or absent (not)
#   (and the x8 form: suite_x4.sh's forms loop with u8:x8, each cloud/fixtures/frontend_u8 fixture, one x8 netlist)
v32_emit() {
  local FX=$1 W; W=$(mktemp -d "${TMPDIR:-/tmp}/v32em.XXXXXX")
  ( for v in $(compgen -e | grep '^BDC_'); do unset "$v"; done
    export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
      BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
    python3 bdc/auto.py "$FX" "$W/auto.mlir" > "$W/log" 2>&1 \
      && BDC_AUTO=1 python3 bdc/emit.py "$W/auto.mlir" --no-top -o "$W/kernel.v" >> "$W/log" 2>&1 ) \
    && tail -n +2 "$W/kernel.v" | md5sum | cut -c1-8 || echo FAIL
  rm -rf "$W"
}
v32_check() {
  # flow v30's code outside the candidates (as research/data/v31/v31_code.sh and the A/B bodies check it), less their
  # 'for f in u4:x4 p8:p8': v32 tries x8 too (u8m), and fingerprints.txt greps suite_x4.sh for 'for f in u4:x4 u8:x8 p8:p8'
  # and pins cloud/fixtures/frontend_u8 (research/data/v32/landing_u8/)
  grep -q "^TRIP_FUSE = True" bdc/emit.py && grep -q "^def _sink_classes" bdc/emit.py \
    && grep -q "The lap cut (the rule since flow v29" cells/verify/skew.py && ! grep -q 'X4_ALWAYS:-0' research/tools/suite/suite_x4.sh \
    && grep -q 'BDC_MAX_FUSE_NODES", "128"' bdc/emit.py \
    && grep -q 'BDC_LINK_FASTFALL = not _auto.has_memory(func)' bdc/emit.py \
    || { echo "not flow v30's code outside the candidates (or ffm's fast fall landed: v32 does not carry ffm)"; return 1; }
  local FP=research/data/v32/fingerprints.txt kind p want why got
  [ -f $FP ] || { echo "no $FP"; return 1; }
  while IFS=$'\t' read -r kind p want why; do
    case $kind in
      ""|\#*) continue;;
      emit) got=$(v32_emit "$p"); [ "$got" = "$want" ] || { echo "not flow v32's bdc ($(head -1 research/data/v32/ADOPTED)): $p emits $got, v32 emits $want [$why]"; return 1; };;
      fixture) [ -f "$p" ] && got=$(md5sum < "$p" | cut -c1-8) || got=-   # want "-": the form must not exist
               [ "$got" = "$want" ] || { echo "not flow v32's fixture: $p is $got, v32's is $want [$why]"; return 1; };;
      grep) grep -q "$want" "$p" 2>/dev/null || { echo "not flow v32: $p lacks '$want' [$why]"; return 1; };;
      grep-absent) ! grep -q "$want" "$p" 2>/dev/null || { echo "not flow v32: $p has '$want' [$why]"; return 1; };;
      *) echo "fingerprints.txt: kind $kind"; return 1;;
    esac
  done < $FP
  return 0
}
# Flow v32's nextpnr (FOR-NPNR 2026-12-22 22:23: a21 ADOPTED for flow v32): npnr's a21 = a18 + the DSP-chain legaliser fix
# (claude/npnr npnr/patches/a21/npnr-async-timing.patch, sha256 5d2a2f956ffb4977; npnr/data/a21/README.md), the binary
# np_build_a21 made (sha256 e5015ac1c00ecc25; $SHARED/npnr/tc/a21), installed for the flow as $SHARED/research_tc/npnr_a21.
# V32_NPNR_FP is a literal of the fix (its log_info when it packs a chain type column by column): CHECKED present in
# e5015ac1c00ecc25 and absent in a18's 8eb763d9512916cd (helper x8land, 2026-12-22). cells/verify/toolchain.sh does not tell
# a21 from a18 (10 ok on both); the flow's switch adds this fingerprint there (CLAUDE.md).
V32_NPNR=npnr_a21; V32_NPNR_SHA=e5015ac1c00ecc25; V32_NPNR_FP='chains of type %s column by column'
#   v32_tc  sets and exports TC = $SHARED/research_tc/$V32_NPNR after checking it (sha, fingerprint, sizer, in-process
#           re-place, cells/verify/toolchain.sh into $OUT/toolchain.txt); else prints the first reason and returns 1.
v32_tc() {
  local NT=$SHARED/research_tc/$V32_NPNR B
  B=$NT/openxc7/bin/nextpnr-xilinx
  [ -x "$B" ] || { echo "no nextpnr at \$SHARED/research_tc/$V32_NPNR (flow v32's toolchain is not installed)"; return 1; }
  [ "$(sha256sum "$B" | cut -c1-16)" = "$V32_NPNR_SHA" ] || { echo "$V32_NPNR is not $V32_NPNR_SHA"; return 1; }
  grep -aqF -- "$V32_NPNR_FP" "$B" || { echo "$V32_NPNR lacks a21's legaliser fix ('$V32_NPNR_FP')"; return 1; }
  grep -aq "re-place: attempt" "$B" || { echo "$V32_NPNR lacks the in-process re-place"; return 1; }
  grep -aq NEXTPNR_SIZER_DIR "$B" || { echo "$V32_NPNR lacks the sizer"; return 1; }
  local L=/dev/null; [ -n "${OUT:-}" ] && L=$OUT/toolchain.txt
  TC=$NT BD_NPNR_REQUIRE=${V32_NPNR#npnr_} BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$L" 2>&1 || { echo "toolchain.sh on $V32_NPNR"; return 1; }
  # BD_NPNR_REQUIRE: every toolchain.sh the flow step runs also asks for a21's fingerprint, once toolchain.sh has the opt-in
  # check (helper x8land's toolchain_a21.patch; an older toolchain.sh ignores it)
  export TC=$NT BD_NPNR_REQUIRE=${V32_NPNR#npnr_}
}
