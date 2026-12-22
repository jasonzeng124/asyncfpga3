#!/usr/bin/env bash
# dyn_cmp.sh B OUT PERIOD_PS... -- Dynamatic's side: research/tools/dyn38/sweep38.sh under vvp and under OSS CVC on the
# same sources, judged by judge38.py, compared. B: a COPY of a build38 / gls38 image's inputs (nwords tcall.hex vec.hex
# vec.exp est.txt memgeo mem/ host/dynsil_ps7.v gls/netlist_baked.v gls/dyn38_mem.v). Both arms are compiled here from
# this checkout's cells/gls (the image's own run_baked.vvp came from another tree):
#   vvp: gls38.sh's iverilog line, verbatim (-gspecify -DGLS_TRANSPORT_IC -DGLS_FID -DDYN38_TOP=tb_ps.dut);
#   CVC: cvc_prep.py's sources + the host with `task automatic` made static (load / rd: one caller, one initial block).
# The sweep: sweep38.sh itself for vvp; for CVC a copy of it with its vvp line (and run_baked.vvp check) pointed at
# ./cvcsim, nothing else changed. DYN38_META_SEED / DYN38_J as for sweep38.sh. Prints, per period, IDENTICAL or
# DIFFERENT over: the judge output (every line), every DYNRES / DYNSUMMARY line, and the array dumps (passing runs).
set -uo pipefail
S=$(cd "$(dirname "$0")" && pwd); R=${R:-/tmp/bot/repo}; G=$R/cells/gls; T=$R/research/tools/dyn38
B=$(cd "$1" && pwd); mkdir -p "$2"; O=$(cd "$2" && pwd); shift 2
CVC=${CVC:-${SHARED:?}/research_tc/cvc_940440a4/cvc64}; MS=${DYN38_META_SEED:-0}   # CVC: cvc_check.sh it first
mk_img() {   # mk_img DIR: the inputs as links, gls/ a real dir
  mkdir -p "$1/gls"
  for f in nwords tcall.hex vec.hex vec.exp est.txt memgeo mem host; do ln -sfn "$B/$f" "$1/$f"; done
  cp "$B/gls/netlist_baked.v" "$B/gls/dyn38_mem.v" "$1/gls/"
}
I=$O/img_vvp; C=$O/img_cvc
if [ ! -s "$I/gls/run_baked.vvp" ]; then
  mk_img "$I"
  ( cd "$I/gls" && /usr/bin/time -v -o compile.time iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -DDYN38_TOP=tb_ps.dut -I"$G" -I. \
      -o run_baked.vvp "$G/ps/tb_ps.v" netlist_baked.v "$G/prims.v" "$B/host/dynsil_ps7.v" dyn38_mem.v > compile.log 2>&1 )
  [ -s "$I/gls/run_baked.vvp" ] || { echo "vvp compile FAILED ($I/gls/compile.log)"; exit 1; }
fi
if [ ! -x "$C/gls/cvcsim" ]; then
  mk_img "$C"
  python3 -I "$S/cvc_prep.py" "$G" "$B/gls/netlist_baked.v" "$C/gls" > "$C/gls/prep.log"
  sed 's/^    task automatic /    task /' "$B/host/dynsil_ps7.v" > "$C/gls/dynsil_ps7.v"
  # dyn38_mem.v (memmap38.py): CVC 7.00b leaks the last word $writememh wrote (its hex digits) into the NEXT $sformat's
  # output ("xxxxx/tmp/.../out_0_a_1.hex": cannot open; keep/: dyntest s3.v). A throw-away $sformat after every
  # $readmemh / $writememh absorbs it (s6.v); the file names and contents are then vvp's.
  python3 -I - "$C/gls/dyn38_mem.v" <<'PY'
import re, sys
p = sys.argv[1]; s = open(p).read()
n = len(re.findall(r"\$(?:read|write)memh\(fn, [^;]*\);", s))
assert n == 0 or "reg [8*1024-1:0] dir, dout, fn;" in s, "dyn38_mem.v: unexpected form"
s = re.sub(r"(\$(?:read|write)memh\(fn, [^;]*\);)", r'\1 $sformat(fn, "%0d", 0);', s)
open(p, "w").write(s); print("dyn38_mem.v: %d memh calls guarded" % n)
PY
  ( cd "$C/gls" && /usr/bin/time -v -o compile.time "$CVC" +large +suppress_warns+531+ +define+GLS_TRANSPORT_IC +define+GLS_FID \
      +define+CVC_NO_SDF +define+DYN38_TOP=tb_ps.dut +incdir+"$C/gls"+ -o cvcsim tb_ps.v netlist_baked.v prims.v \
      dynsil_ps7.v dyn38_mem.v > compile.log 2>&1 )
  { ! grep -q ERROR "$C/gls/compile.log" && [ -x "$C/gls/cvcsim" ]; } || { echo "CVC compile FAILED ($C/gls/compile.log)"; exit 1; }
fi
# sweep38.sh, and its copy for CVC (only the simulator line and the image check differ: diff printed)
sed -e 's|vvp -n run_baked.vvp |./cvcsim |' -e 's|\$B/gls/run_baked.vvp|$B/gls/cvcsim|g' "$T/sweep38.sh" > "$O/sweep38_cvc.sh"
diff "$T/sweep38.sh" "$O/sweep38_cvc.sh" > "$O/sweep38_cvc.diff"
[ "$(grep -c '^[<>]' "$O/sweep38_cvc.diff")" = 4 ] || { echo "sweep38_cvc.sh: unexpected diff"; cat "$O/sweep38_cvc.diff"; exit 1; }
cp "$T/judge38.py" "$O/judge38.py"   # sweep38_cvc.sh runs judge38.py from its own dir
mkdir -p "$O/sw_vvp" "$O/sw_cvc"
need=""; for p in "$@"; do [ -s "$O/sw_vvp/p${p}_m$MS.judge" ] || need="$need $p"; done
if [ -n "${DYN_CMP_CMP_ONLY:-}" ] || { [ -n "${DYN_CMP_REUSE_VVP:-}" ] && [ -z "$need" ]; }; then echo "vvp: reusing $O/sw_vvp (DYN_CMP_REUSE_VVP)"; else
/usr/bin/time -v -o "$O/sw_vvp_m$MS.time" bash "$T/sweep38.sh" "$I" "$O/sw_vvp" "$@" > "$O/sw_vvp_m$MS.out" 2>&1
fi
[ -n "${DYN_CMP_CMP_ONLY:-}" ] ||   # compare the outputs already there (no simulation)
/usr/bin/time -v -o "$O/sw_cvc_m$MS.time" bash "$O/sweep38_cvc.sh" "$C" "$O/sw_cvc" "$@" > "$O/sw_cvc_m$MS.out" 2>&1
for p in "$@"; do
  a=$O/sw_vvp/p${p}_m$MS; b=$O/sw_cvc/p${p}_m$MS; bad=""
  cmp -s "$a.judge" "$b.judge" || bad="$bad judge"
  cmp -s <(grep -E '^DYN(RES|SUMMARY)' "$a.log") <(grep -E '^DYN(RES|SUMMARY)' "$b.log") || bad="$bad dynres"
  if [ -d "$O/sw_vvp/mem_p${p}_m$MS" ] || [ -d "$O/sw_cvc/mem_p${p}_m$MS" ]; then
    # $writememh: vvp writes an address comment "// 0x..." every 16 words, CVC none; the words are compared
    for f in $( (ls "$O/sw_vvp/mem_p${p}_m$MS" "$O/sw_cvc/mem_p${p}_m$MS" 2>/dev/null) | grep -v ':$' | sort -u); do
      cmp -s <(grep -v '^//' "$O/sw_vvp/mem_p${p}_m$MS/$f" 2>/dev/null) <(grep -v '^//' "$O/sw_cvc/mem_p${p}_m$MS/$f" 2>/dev/null) || { bad="$bad arrays"; break; }
    done
  fi
  echo "p=$p meta=$MS $( [ -z "$bad" ] && echo IDENTICAL || echo "DIFFERENT:$bad") | vvp: $(head -1 "$a.judge") | lines $(grep -cE '^DYN(RES|SUMMARY)' "$a.log")"
done
