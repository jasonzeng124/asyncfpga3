# fake_tree.sh (sourced): mkfake TREE FT -- a tree FT holding TREE's scripts under test and stubs for what they call, so the
# period plumbing can be checked without a route: every stub logs its arguments (and GSPLIT_PERIOD) to $FT/calls.log.
#   cells/gls/ps/bench_sta.py   prints "BENCHSTA period_ps=$STUB_BENCH_P ..." (STUB_BENCH_P=fail: exits 1)
#   cells/gls/ps/gsplit.py      writes netlist_split.v + .split.txt "interior timing (GSPLIT_PERIOD <env or 12000>)"
#   cells/gls/ps/build_ps.sh    writes WORK/{netlist_baked.v, nets.map, names.map, fid/equiv.txt}
#   research/tools/eventgraph/gensim_dump.sh  writes its 5th argument (the run log) with BENCHRES at its +FCLK_PS
#   research/tools/eventgraph/eventgraph.py   writes WORK/eventgraph/check.txt "period P = 45000"
#   cells/gls/fid/xray_delay.py, research/tools/band_inst_list.py, research/tools/compile_slot.sh (exec), iverilog / vvp
#   (PATH; vvp prints BENCHRES at its +FCLK_PS)
mkfake() {
  local T=$1 FT=$2 f
  rm -rf "$FT"; mkdir -p "$FT"/{cells/gls/ps,cells/gls/fid,research/tools/corner,research/tools/eventgraph,research/tools/gsplit,research/tools/itercost,bin}
  for f in research/tools/corner/fullstack_bands.sh research/tools/corner/p_corner.sh research/tools/corner/whole_rejudge.sh \
           research/tools/eventgraph/fullstack_dump.sh research/tools/eventgraph/bench_gate.sh research/tools/gsplit/run_env.sh \
           research/tools/itercost/lengthen.sh; do cp "$T/$f" "$FT/$f"; done
  : > "$FT/calls.log"
  cat > "$FT/cells/gls/ps/bench_sta.py" <<'S'
import os, sys
open(os.path.join(os.environ["FT"], "calls.log"), "a").write("bench_sta %s\n" % " ".join(sys.argv[1:]))
p = os.environ.get("STUB_BENCH_P", "12000")
if p == "fail": sys.exit("bench_sta: stub failure")
print("SUMMARY stub\nBENCHSTA period_ps=%s req_ps=%d worst_setup_ps=0 setup_fail=0 hold_fail=0 worst_hold_ps=100" % (p, int(p) * 10 // 11))
S
  cat > "$FT/cells/gls/ps/gsplit.py" <<'S'
import os, sys
P = os.environ.get("GSPLIT_PERIOD", "12000")
open(os.path.join(os.environ["FT"], "calls.log"), "a").write("gsplit GSPLIT_PERIOD=%s %s\n" % (P, " ".join(sys.argv[1:])))
w = sys.argv[1]; out = sys.argv[3]
open(os.path.join(w, out), "w").write("// split stub\n")
open(os.path.join(w, out + ".split.txt"), "w").write("interior timing (GSPLIT_PERIOD %s): 0 flop pin(s) fail\n" % P)
S
  cat > "$FT/cells/gls/ps/build_ps.sh" <<'S'
#!/bin/bash
echo "build_ps $*" >> "$FT/calls.log"; W=$2; mkdir -p "$W/fid"
echo "  ICBUF #(.D(1)) ic_0 (.I(n1), .O(w1));" > "$W/netlist_baked.v"; echo "n9 bridge_i.mem_busy" > "$W/nets.map"; : > "$W/names.map"
echo "VERDICT: EQUIVALENT" > "$W/fid/equiv.txt"
S
  cat > "$FT/research/tools/eventgraph/gensim_dump.sh" <<'S'
#!/bin/bash
echo "gensim_dump $*" >> "$FT/calls.log"; cd "$1"; f=$(printf '%s\n' "$@" | sed -n 's/^+FCLK_PS=//p' | head -1)
echo "BENCHRES batch=0 fclk_ps=$f mode=1 op0=00000001 op1=00000000 n=2 completed=2 cycles=30 latmin=10 latmax=10 sig=1 odata=00000002 mism_st=2 t=1 DONE" > "$5"
: > dump.vcd
S
  cat > "$FT/research/tools/eventgraph/eventgraph.py" <<'S'
import os, sys
open(os.path.join(os.environ["FT"], "calls.log"), "a").write("eventgraph %s\n" % " ".join(sys.argv[1:]))
os.makedirs(os.path.join(sys.argv[1], "eventgraph"), exist_ok=True)
open(os.path.join(sys.argv[1], "eventgraph", "check.txt"), "w").write("period P = 45000 ps\n")
S
  cat > "$FT/cells/gls/fid/xray_delay.py" <<'S'
import sys
a = sys.argv; open(a[a.index("--out") + 1], "w").write("(DELAYFILE)\n")
S
  printf 'import sys\nopen(sys.argv[4], "w").write("# 0 cells\\n")\n' > "$FT/research/tools/band_inst_list.py"
  printf '#!/bin/bash\nexec "$@"\n' > "$FT/research/tools/compile_slot.sh"
  printf '#!/bin/bash\necho "iverilog $*" >> "$FT/calls.log"\nwhile [ $# -gt 0 ]; do [ "$1" = -o ] && : > "$2"; shift; done\n' > "$FT/bin/iverilog"
  printf '#!/bin/bash\necho "vvp $*" >> "$FT/calls.log"\nf=$(printf "%%s\\n" "$@" | sed -n "s/^+FCLK_PS=//p" | head -1)\necho "BENCHRES batch=0 fclk_ps=$f mode=1 op0=00000001 op1=00000000 n=2 completed=2 cycles=30 latmin=10 latmax=10 sig=1 odata=00000002 mism_st=2 t=1 DONE"\n' > "$FT/bin/vvp"
  chmod +x "$FT"/bin/* "$FT"/research/tools/*.sh "$FT"/research/tools/*/*.sh "$FT"/cells/gls/ps/*.sh
}
