#!/bin/bash
# fx_check.sh: emission old (worktree wt = 0784a9e2df) vs new (repo) for 62 kernels; which change, and whether the
# diff touches anything but udone / upr / uhphase / k_ack / s_ack[0] lines
D=/tmp/bot/runs/fx; rm -rf $D; mkdir -p $D/old $D/new; cd /tmp/bot/repo
KS=$(grep -o '^KS=(.*)' research/cluster/requests/suite13t_s5a_v17_1a.sh | sed 's/KS=(//; s/)//')
export BDC_MEM_FASTFALL=2 BDC_MEM_2PORT=1 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_AUTO_REWRITES=0
for K in $KS; do M=build/frontend/$K/comp/handshake_transformed.mlir
  python3 /tmp/bot/runs/hsplit/wt/bdc/emit.py $M --no-top --host-mem -o $D/old/$K.v > /dev/null 2>&1 || echo "EMITFAIL old $K"
  python3 bdc/emit.py $M --no-top --host-mem -o $D/new/$K.v > /dev/null 2>&1 || echo "EMITFAIL new $K"; done
ch=""; for K in $KS; do cmp -s $D/old/$K.v $D/new/$K.v || ch="$ch $K"; done
echo "changed ($(echo $ch | wc -w)):$ch"
for K in $ch; do diff $D/old/$K.v $D/new/$K.v | grep '^[<>]' | grep -vE 'udone|upr|uhphase|LUT6_2 #|LUT6 #|\.I0\(|\.O5\(|\.O\(done|k_ack = m_ack|s_ack\[0\] = a_ack|done \(O6\)|isochronic|joined -> udone|together \(audit|port.s request\)|is on it, and p_req|^. *//$|wire m_req|wire hphase' | sed "s/^/$K: /"; done | head -20
echo "station LUT6_2 count new: $(cat $D/new/*.v | grep -c 'LUT6_2 #(.INIT(64.h00C8_00C8_0C0C_0C0C)) udone'), old udone LUT6: $(cat $D/old/*.v | grep -c "LUT6 #(.INIT(64'h00C8_00C8_00C8_00C8)) udone"); hsplit new $(cat $D/new/*.v | grep -c '00EA_00EA_0C0C_0C0C'), old $(cat $D/old/*.v | grep -c 'uhphase (')"
echo "$ch" > $D/changed.txt
