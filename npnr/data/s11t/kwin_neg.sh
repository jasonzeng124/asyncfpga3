#!/usr/bin/env bash
# kwin_neg.sh -- the kernel-window monitor's start net, old (ea5c9fd7c4c) against new (kwin_start.patch), on each arm's GLS
# work dir (ARM_s1/gls/max, made by gls_arms.sh with the patched tree), and the new one's negative controls on copies of
# base's work dir (only nets.map, names.map, netlist_baked.v, provenance.txt are read): the flop absent from names.map,
# two netlist cells at its BEL, names.map pointing the BEL at another flop (the two methods then disagree), the synth
# JSON naming a flop the routed JSON lacks, and no synth JSON at all (the old method alone, as before).
set -u
D=$HOME/dev2/proj/afpga-npnr; R=$D/runs/s11t; OLD=$R/res/cells/gls/ps/gen_kwin_mon.py; NEW=$R/arm/cells/gls/ps/gen_kwin_mon.py
N=$R/kneg; rm -rf $N; mkdir -p $N
mon() { local tag=$1 w=$2 py=$3; python3 $py $w $N/$tag.v > $N/$tag.log 2>&1; local rc=$?
  printf '  %-26s rc=%d start=%-7s v=%s | %s\n' "$tag" $rc "$(grep -o 'always @(tb_ps.dut.n[0-9]*) if (tb_ps.dut.n[0-9]* === 1.b1) begin kw_t0' $N/$tag.v 2>/dev/null | grep -o 'n[0-9]*' | head -1)" \
    "$( [ -s $N/$tag.v ] && md5sum < $N/$tag.v | cut -c1-8 || echo -)" "$(tr '\n' ' ' < $N/$tag.log | cut -c1-230)"; }
echo "== each arm's work dir: old vs new monitor"
for a in base abc9 depth; do
  W=$R/arms/${a}_s1/gls/max
  mon ${a}_old $W $OLD; mon ${a}_new $W $NEW
  [ -s $N/${a}_old.v ] && [ -s $N/${a}_new.v ] && echo "  $a: kwin_mon.v old vs new $(cmp -s $N/${a}_old.v $N/${a}_new.v && echo BYTE-EQUAL || echo DIFFER)"
  echo "  $a: the GLS run's own kwin_mon.v vs new here: $(cmp -s $W/kwin_mon.v $N/${a}_new.v && echo BYTE-EQUAL || echo DIFFER)"
done
B=$R/arms/base_s1; W=$B/gls/max
mk() { local c=$N/$1; mkdir -p $c; cp $W/nets.map $W/names.map $W/provenance.txt $c/; ln -s $W/netlist_baked.v $c/netlist_baked.v; echo $c; }
BEL=$(python3 - $B <<'PY'
import json, sys
B = sys.argv[1]
s = json.load(open(B + "/varshift_bench_gen.json"))["modules"]
m = [m for m in s.values() if "bridge_i.req_core" in m.get("netnames", {})][0]
b = m["netnames"]["bridge_i.req_core"]["bits"]
d = [cn for cn, c in m["cells"].items() for p, bb in c["connections"].items() if c["port_directions"].get(p) == "output" and any(x in b for x in bb)][0]
r = [m for m in json.load(open(B + "/varshift_bench_gen_routed.json"))["modules"].values()][0]["cells"][d]
print(r["attributes"]["NEXTPNR_BEL"])
PY
)
echo "== negative controls on copies of base's work dir (req_core flop at $BEL)"
c=$(mk absent); grep -v " $BEL\$" $W/names.map > $c/names.map; mon neg_absent $c $NEW
c=$(mk twocells); { cat $W/names.map; echo "c_999999 $BEL"; } > $c/names.map; mon neg_two_cells_at_bel $c $NEW
OTH=$(grep -E ' SLICE_X[0-9]+Y[0-9]+/[A-D]FF$' $W/names.map | grep -v " $BEL\$" | head -1 | cut -d' ' -f2)
c=$(mk swapped); sed "s# $BEL\$# TMPBEL#; s# $OTH\$# $BEL#; s# TMPBEL\$# $OTH#" $W/names.map > $c/names.map; echo "  (swapped with $OTH)"; mon neg_bel_swapped $c $NEW
# a HW dir whose synth JSON names another (absent) flop, and one with no synth JSON
H=$N/hw_renamed; mkdir -p $H; ln -s $B/varshift_bench_gen_routed.json $H/varshift_bench_gen_routed.json
python3 - $B/varshift_bench_gen.json $H/varshift_bench_gen.json <<'PY'
import json, sys
s = json.load(open(sys.argv[1]))
for m in s["modules"].values():
    if "bridge_i.req_core" in m.get("netnames", {}):
        b = m["netnames"]["bridge_i.req_core"]["bits"]
        d = [cn for cn, c in m["cells"].items() for p, bb in c["connections"].items() if c["port_directions"].get(p) == "output" and any(x in b for x in bb)][0]
        m["cells"]["s11t_negctl_" + d] = m["cells"].pop(d)
json.dump(s, open(sys.argv[2], "w"))
PY
c=$(mk renamed); sed -i "s#<- .*_routed.json#<- $H/varshift_bench_gen_routed.json#" $c/provenance.txt; mon neg_synth_flop_not_routed $c $NEW
H2=$N/hw_nosynth; mkdir -p $H2; ln -s $B/varshift_bench_gen_routed.json $H2/varshift_bench_gen_routed.json
c=$(mk nosynth); sed -i "s#<- .*_routed.json#<- $H2/varshift_bench_gen_routed.json#" $c/provenance.txt; mon base_no_synth_json $c $NEW
A=$R/arms/abc9_s1/gls/max; c=$N/abc9_nosynth; mkdir -p $c; cp $A/nets.map $A/names.map $A/provenance.txt $c/; ln -s $A/netlist_baked.v $c/
H3=$N/hw_abc9_nosynth; mkdir -p $H3; ln -s $R/arms/abc9_s1/varshift_bench_gen_routed.json $H3/
sed -i "s#<- .*_routed.json#<- $H3/varshift_bench_gen_routed.json#" $c/provenance.txt; mon abc9_no_synth_json $c $NEW
