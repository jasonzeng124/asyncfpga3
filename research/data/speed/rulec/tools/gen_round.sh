#!/bin/bash
# gen_round.sh NAME SRCDIR KIND NEXTPNR NOTE... -- one corpus round: copy the rule's inputs, run corner_audit.py of the
# reference tree (REF, default /tmp/bot/tmp/rulepar/old = HEAD e1a3615e58) at 0.20 and 0.31 exactly as size_step.sh /
# auto_size.sh rule() run it (flow v30 env), merge_rules.py the two bands, pack everything into $PACK/NAME.tar.xz.
set -uo pipefail
N=$1; S=$2; KIND=$3; NP=$4; shift 4; NOTE="$*"
[ "$N" = __controls__ ] && { /tmp/bot/tmp/rulepar/rulec/tools/controls.sh; echo "controls done: /tmp/bot/tmp/rulepar/rulec/ctl/controls.txt"; exit 0; }
REF=${REF:-/tmp/bot/tmp/rulepar/old}; W=${CW:-/tmp/bot/tmp/rulepar/corpus/work}; PACK=${PACK:?}
[ -e "$PACK/$N.tar.xz" ] && { echo "$N: packed already, skipped"; exit 0; }
mkdir -p "$W" && mkdir "$W/$N.lock" 2>/dev/null || { echo "$N: taken by another queue, skipped"; exit 0; }
R=$W/$N; rm -rf "$R"; mkdir -p "$R/in/seed1/pnr" "$R/in/extra"
x=$S/soak_xray.sdf; [ -e "$x" ] || x=$S/xray.sdf; j=$S/soak_routed.json; [ -e "$j" ] || j=$S/routed.json
cp -L "$x" "$R/in/seed1/pnr/soak_xray.sdf"; cp -L "$j" "$R/in/seed1/pnr/soak_routed.json"; cp -L "$S/sizes.vh" "$R/in/seed1/pnr/sizes.vh"
for f in nextpnr.sdf status.txt ca_0.20.txt ca_0.31.txt; do [ -e "$S/$f" ] && cp -L "$S/$f" "$R/in/extra/"; done
BANDS="0.20 0.31"
{ echo "name $N"; echo "kind $KIND"; echo "nextpnr $NP"; echo "note $NOTE"; echo "source $S"
  echo "reference_tree $(git -C "$REF" rev-parse HEAD) ($REF)"; echo "run_root $R"; echo "bands $BANDS"
  echo "env BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_JOBS=1"
  echo "argv python3 TREE/research/tools/corner_audit.py RUN/in/seed1 --prefix bridge_i.udut. --band BAND --inst-rx '\.chain\.g\[\d+\]\.u\$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out RUN/rule_BAND"
  echo "merge python3 TREE/research/tools/auto/merge_rules.py RUN/rule RUN/rule_0.20 RUN/rule_0.31"
  echo "python $(python3 --version 2>&1)"; echo "started $(date -u +%FT%TZ) load $(cut -d' ' -f1 /proc/loadavg)"; } > "$R/knobs.txt"
for B in $BANDS; do
  env BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 \
    BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 \
    CA_PAD_STALL_PS=10 CA_JOBS=1 TMPDIR=/tmp/bot/tmp/rulepar/tmp \
    /usr/bin/time -f "wall %e user %U sys %S maxrss_kb %M" -o "$R/time_$B.txt" \
    python3 "$REF/research/tools/corner_audit.py" "$R/in/seed1" --prefix bridge_i.udut. --band "$B" \
      --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out "$R/rule_$B" > "$R/stdout_$B.txt" 2>&1 < /dev/null
  echo "rc_$B $?" >> "$R/knobs.txt"
done
python3 "$REF/research/tools/auto/merge_rules.py" "$R/rule" "$R/rule_0.20" "$R/rule_0.31"; echo "rc_merge $?" >> "$R/knobs.txt"
echo "ended $(date -u +%FT%TZ) load $(cut -d' ' -f1 /proc/loadavg)" >> "$R/knobs.txt"
( cd "$R" && find . -type f | sort | xargs md5sum ) > "$R/MANIFEST.md5"
mkdir -p "$PACK"; tar -C "$W" -cf - "$N" | xz -T1 -6 > "$PACK/$N.tar.xz.tmp" && mv "$PACK/$N.tar.xz.tmp" "$PACK/$N.tar.xz"
echo "$N $(cat "$R"/time_0.20.txt) | $(cat "$R"/time_0.31.txt) | $(grep rc_ "$R/knobs.txt" | tr '\n' ' ')"
