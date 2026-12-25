#!/usr/bin/env bash
# annotfix test: annot_gate.py and gen.py, before (orig/) and after (new/) the fix, on abc9 memsum x2 s3's g_flip route
# (runs/s11ab/smoke/ms129, np_s11b's body, annotate DONE/51), plus two edited routed.json negatives.
#   A  annot_gate orig on the route: the 51 lines (50 no-path + "... N more")      new: 0 warnings, the arcs unused
#   B  gen.py orig vs new on the route: every output file and stdout identical
#   C  NEG loaded: DSP48_X0Y27's CARRYOUT3 on a new net a top output reads -> new annot_gate refuses its arcs, new
#      gen.py exits with the refusal
#   D  connected, no load: the same net with no reader -> still unused / dropped
set -u
D=$HOME/dev2/proj/afpga-npnr; T=$D/runs/s11ab/annotfix
E=$D/runs/s11ab/smoke/ms129/RUNS/s11/abc9_r129/runs/g/su_memsum_3_0/ctl/g_flip/env
. ~/.venvs/afpga/bin/activate
run_gate() {  # VARIANT WORKDIR OUT
  (cd "$2" && taskset -c 4,5 nice -n 10 python3 "$T/$1/research/data/speed/gen/annot_gate.py" . netlist_split.v \
    netlist_split.v.class.tsv > "$3" 2>&1; echo "rc $?" >> "$3")
}
summ() { echo "  warn $(grep -ciE 'SDF (WARNING|ERROR)' "$1"), $(grep -c ANNOTATE_DONE "$1") ANNOTATE_DONE, $(tail -1 "$1")"
         grep -E '^GENANNOT' "$1" | cut -c1-260 | sed 's/^/  /'; grep -E '^unused.*DSP' "$1" | cut -c1-200 | sed 's/^/  /'; }
mkwork() {  # DIR [edit]: the files annot_gate reads, routed.json optionally edited
  rm -rf "$1"; mkdir -p "$1"
  for f in routed.sdf annot.sdf names.map netlist_split.v netlist_split.v.class.tsv; do ln -s "$E/$f" "$1/$f"; done
  python3 - "$E/routed.json" "$1/routed.json" "${2:-}" <<'EOF'
import json, sys
j = json.load(open(sys.argv[1])); t = j["modules"]["top"]; mode = sys.argv[3]
if mode:
    c = t["cells"]["DSP48_X0Y27/DSP48E1"]
    nb = 1 + max(b for cc in t["cells"].values() for bs in cc["connections"].values() for b in bs if isinstance(b, int))
    c["connections"]["CARRYOUT3"] = [nb]; c.setdefault("port_directions", {})["CARRYOUT3"] = "output"
    t["netnames"]["neg_co3"] = {"hide_name": 0, "bits": [nb], "attributes": {}}
    if mode == "loaded":
        t["ports"]["neg_co3"] = {"direction": "output", "bits": [nb]}
json.dump(j, open(sys.argv[2], "w"))
EOF
}
echo "== A: the route as built"
mkwork $T/wA
for v in orig new; do run_gate $v $T/wA $T/A_$v.log; echo " $v:"; summ $T/A_$v.log; done
echo "== B: gen.py orig vs new (GLS_WORK = a copy of routed.json / routed.sdf)"
for v in orig new; do
  rm -rf $T/B_$v; mkdir -p $T/B_$v; cp $E/routed.json $E/routed.sdf $T/B_$v/
  (cd $T/B_$v && PYTHONPATH=$T/$v/cells/gls:$T/$v/cells/gls/ps:$T/$v/cells/gls/fid GLS_WORK=$T/B_$v taskset -c 4,5 nice -n 10 python3 $T/$v/cells/gls/gen.py > $T/B_$v.out 2>&1; echo "rc $?" >> $T/B_$v.out)
done
(cd $T/B_orig && md5sum $(ls | sort)) > $T/B_orig.md5; (cd $T/B_new && md5sum $(ls | sort)) > $T/B_new.md5
echo "  files: $(wc -l < $T/B_orig.md5) / $(wc -l < $T/B_new.md5); $(cmp -s $T/B_orig.md5 $T/B_new.md5 && echo IDENTICAL || echo DIFFER)"
echo "  stdout: $(cmp -s $T/B_orig.out $T/B_new.out && echo IDENTICAL || echo DIFFER); $(grep -c . $T/B_new.out) lines; $(grep -E 'no load dropped|rc ' $T/B_new.out | cut -c1-200 | tr '\n' ' ')"
for m in loaded noload; do
  echo "== ${m}: DSP48_X0Y27 CARRYOUT3 on a new net$([ $m = loaded ] && echo ' read by a top output' || echo ' with no reader')"
  mkwork $T/w_$m $m
  run_gate new $T/w_$m $T/${m}_gate.log; summ $T/${m}_gate.log
  grep -E 'no-path.*DSP48_X0Y27' $T/${m}_gate.log | head -2 | cut -c1-200 | sed 's/^/  /'
  rm -rf $T/g_$m; mkdir -p $T/g_$m; cp $T/w_$m/routed.json $T/g_$m/; cp $E/routed.sdf $T/g_$m/
  (cd $T/g_$m && PYTHONPATH=$T/new/cells/gls:$T/new/cells/gls/ps:$T/new/cells/gls/fid GLS_WORK=$T/g_$m taskset -c 4,5 nice -n 10 python3 $T/new/cells/gls/gen.py > $T/g_${m}.out 2>&1; echo "rc $?" >> $T/g_${m}.out)
  echo "  gen.py new: $(grep -E 'gen.py: DSP48E1|rc ' $T/g_${m}.out | cut -c1-200 | tr '\n' ' ')"
done
