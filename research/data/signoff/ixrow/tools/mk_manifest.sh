#!/bin/bash
# mk_manifest.sh -- keep/MANIFEST.txt: file, md5, what it is
K=$SHARED/helpers/ixrow/keep
declare -A W=(
 [ixrow.patch]="THE FIX: research/tools/corner_audit.py rule_i_cross (+ _reach_one_edge); applies on origin/claude/research 7e9ae3892e and 5b6e4f2723 (git apply --check); memo-key file: land when no AUTO_CKPT flow is in flight"
 [ix_onedge_test.py]="synthetic test, destination research/data/signoff/tests/ix_onedge_test.py; PASS on the patch, FAIL on HEAD / patch without fallback / patch without skip set"
 [formal_question.md]="Q-IX1 for research/ONCALL/formal.md: the soundness argument (a)-(d) and 4 open questions"
 [tools/ixdump.py]="dump rule_i_cross's legs per upstream stage as paths, three walks (shipped / one-edge / one-edge+skip) with margins"
 [tools/ixcmp.py]="compare two verdict.tsv: every Ix row HEAD -> patched, any non-Ix difference"
 [tools/run_ca.sh]="corner_audit --no-size in the shipped flow's environment on a ROUTE_DIR (seed1/pnr/{soak_routed.json,soak_xray.sdf,sizes.vh})"
 [tools/gen_ix_mon.py]="PS_MON_GEN for cells/gls/ps/build_ps.sh: rule-I capture monitor on one link's latch LUT pins (EN fall vs last D change; late D changes)"
 [tools/vertex_gls.sh]="one routed bits-decoded GLS at sign-off vertex v1 (chains 0.20 / rest 0.31) or v2 (reverse), with gen_ix_mon"
 [tools/sdf_scale.py]="the NEG's SDF edit: scale IOPATH + INTERCONNECT delays of instances matching a regex"
 [tools/mk_manifest.sh]="this manifest's generator"
 [tools/sdf_add.py]="the data-side NEG's SDF edit: add ps to INTERCONNECTs into matching pins (D wires of one link's latches)"
 [tools/sample_audit.sh]="HEAD vs patched audit (both bands) on a rebuilt shipped route of the sample"
 [tools/rebase_audits.sh]="the rebased patch vs its unpatched base (origin/claude/research 2e3b7f3877) on the rebuilt routes"
 [prediction.txt]="predictions, time-stamped (date -u) before each measured result: P1-P5, sample choice, addenda 2-4"
)
cd "$K" || exit 1
{ echo "# helper ixrow keep/ $(date -u +%FT%TZ): file  md5  what"
  find . -type f ! -name MANIFEST.txt | sed 's|^\./||' | sort | while read -r f; do
    w=${W[$f]:-}
    [ -z "$w" ] && case $f in
      data/gls_*) w="GLS of the rebuilt it_1 route (bits-decoded netlist, fid model, ps7_bench host), monitor gen_ix_mon on ulink_n73_folink";;
      data/*it1*) w="task 106's SHIPPED route su_sqrtsub_1_1 rebuilt (sdf d6befad3, npnr_a21 e5015ac1c00ecc25)";;
      data/*r4*) w="the killed local flow's sizer round 4 of su_sqrtsub_1_0 (HEAD audit = farm it_0's Ix -6350/-7407; npnr_a21)";;
      data/*r1*) w="sizer round 1 of su_sqrtsub_1_0, nextpnr NOMINAL delays (not a corner), earlier ixdump (fwd skip by latch regex)";;
      data/sample_*) w="sample re-run (chosen before results): HEAD (63b6bca298 = the flow's code) vs patched, rebuilt shipped route";;
      data/rebased_*) w="the REBASED patch vs its base origin/claude/research 2e3b7f3877 (unpatched), rebuilt shipped routes";;
      data/ix_rows_census*) w="every Ix row of the shipped iteration of every NOT-CLEAN fofall_a1/a2/a8 task (origin/claude/cluster f2d161b04b)";;
      data/sqrtsub_exp*) w="expected odata per vector, from compiling kernels/sqrtsub/sqrtsub.c on vec.hex (= vec.exp)";;
      *) w="-";;
    esac
    printf '%s  %s  %s\n' "$f" "$(md5sum < "$f" | cut -c1-32)" "$w"
  done; } > MANIFEST.txt
wc -l MANIFEST.txt
