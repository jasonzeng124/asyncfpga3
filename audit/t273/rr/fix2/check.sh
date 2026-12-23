#!/usr/bin/env bash
# check.sh PICK_PY -- the helper's expectations on the synthetic inputs (gen.py); one line per NEG, PASS = pick.py did
# what the claim says. Run on research's new pick.py and on one-edit mutants (must FAIL somewhere).
PK=$1; W=$(mktemp -d /tmp/bot/t273/rr/f2/tmp/ck.XXXX); cd /tmp/bot/t273/rr/f2/syn
A="--refused ref.tsv --arms arms.tsv --portb-cols pbcols.tsv --portb-refused pbref.tsv"
python3 -I $PK table plc.tsv cols.tsv $A > $W/t.tsv 2>/dev/null || echo "table rc=$?"
python3 -I $PK pick plc.tsv cols.tsv $A --next $W/next.tsv --scan scan.tsv --portb-next $W/pbn.tsv > $W/p.txt 2>/dev/null || echo "pick rc=$?"
pk() { awk -F'\t' -v k=$1 '$1==k && $16=="pick"{print $2}' $W/t.tsv; }
ed() { awk -F'\t' -v k=$1 '$1==k && $16=="pick"{print $15}' $W/t.tsv; }
ex() { local id=$1 want=$2 got=$3; [ "$want" == "$got" ] && r=PASS || r=FAIL; printf '%-4s %-12s want [%s] got [%s]\n' $r "$id" "$want" "$got"; }
ex E1_lo        "edge: may improve: CP 1.5"                  "$(ed e_lo)"
ex E2_hi        "edge: may improve: CP 150; refine: CP 82"   "$(ed e_hi)"
ex E3_mid       "-"                                          "$(ed e_mid)"
ex E4_nlo       "edge: may improve: CP 2.25"                 "$(ed e_nlo)"
ex E5_nhi       "edge: may improve: CP 9"                    "$(ed e_nhi)"
ex E6_rlo       "-"                                          "$(ed e_rlo)"
ex E7_rhi       "-"                                          "$(ed e_rhi)"
ex E8_span      "refine: CP 48"                              "$(ed e_span)"
ex E9_spantop   "edge: may improve: CP 150; refine: CP 24"   "$(ed e_spantop)"
ex E10_loinf    "-"                                          "$(ed e_loinf)"
ex E11_alg      "edge: may improve: CP 1.5"                  "$(ed e_alg)"
ex E12_front2   "edge: may improve: CP 24; refine: CP 12"    "$(ed e_front2)"
ex E13_ref12    "-"                                          "$(ed e_ref12)"
ex E14_failnext "edge closed by a FAILED arm (rule: any status)" "$( [ "$(ed e_failnext)" == "-" ] && echo 'edge closed by a FAILED arm (rule: any status)' || ed e_failnext)"
ex E15_omwin_next "no --next row (om pick; best MILP at CP 2, 0.1% behind)" "$(grep -q '^e_omwin' $W/next.tsv && echo 'has next row' || echo 'no --next row (om pick; best MILP at CP 2, 0.1% behind)')"
ex E16_next     "e_hi:82,150 e_lo:1.5 e_nlo:2.25 e_span:48" "$(awk -F'\t' '$1~/^e_(lo|hi|nlo|span)$/{printf "%s:%s ", $1, $4}' $W/next.tsv | sed 's/ $//')"
ex R1_fast      "front_milp/front__fpga20_4"                 "$(pk r_fast)"
ex R1_row       "refused:front_milp/front__fpga20_2:1"        "$(awk -F'\t' '$1=="r_fast" && $16=="refused"{print $16":"$2":"$19}' $W/t.tsv)"
ex R2_all       "NO-PICK|2 refused rows"                      "$(awk -F'\t' '$1=="r_all" && $16=="pick"{print $18}' $W/t.tsv)|$(awk -F'\t' '$1=="r_all" && $16=="refused"' $W/t.tsv | wc -l) refused rows"
ex R3_pbref     "front_milp/front__fpga20_4 | refused row +portb" "$(pk p_ref) | $(awk -F'\t' '$1=="p_ref" && $16=="refused" && $2 ~ /\+portb$/{print "refused row +portb"}' $W/t.tsv)"
ex R4_sup       "refused-superseded, count 0"                "$(awk -F'\t' '$1=="r_sup" && $16!="pick"{print $16}' $W/t.tsv), count $(awk -F'\t' '$1=="r_sup" && $16=="pick"{print $17}' $W/t.tsv)"
ex R5_held      "pick:s3 n_pick=3"                           "$(awk -F'\t' '$1=="r_held" && $16=="pick"{print $19" n_pick="$8}' $W/t.tsv)"
ex R6_notplc    "shown (not a candidate)"                    "$(grep -q 'front__fpga20_9.*not a candidate' $W/t.tsv && echo 'shown (not a candidate)')"
ex R7_om1       "om seed-1 refused -> om not a candidate; MILP picked though om 2x faster held-out" "$( [ "$(pk r_om1)" == "front_milp/front__fpga20_4" ] && echo 'om seed-1 refused -> om not a candidate; MILP picked though om 2x faster held-out' || pk r_om1)"
ex P1_om        "front+portb"                                "$(pk p_om)"
ex P2_milp      "p_milp front__fpga20_2 portb"               "$(grep '^p_milp' $W/p.txt)"
ex P3_tiewave   "front_milp/front__fpga20_4"                 "$(pk p_tiewave)"
ex P4_tieom     "front"                                      "$(pk p_tieom)"
ex P5_next      "pn:fpga20_16 pn:fpga20_2 pn:fpga20_3"       "$(awk -F'\t' '$1=="pn"{sub(/front_milp\/front__/,"",$2); printf "pn:%s ", $2}' $W/pbn.tsv | sed 's/ $//')"
ex P6_noscan    "fpga20_8 (no scan row, figure = best) NOT requested" "$(grep -q 'pn.front_milp/front__fpga20_8' $W/pbn.tsv && echo requested || echo 'fpga20_8 (no scan row, figure = best) NOT requested')"
ex P7_om_norow  "om front with no port-B row NOT requested"  "$(grep -qP '^pn\tfront\t' $W/pbn.tsv && echo requested || echo 'om front with no port-B row NOT requested')"
rm -rf $W
