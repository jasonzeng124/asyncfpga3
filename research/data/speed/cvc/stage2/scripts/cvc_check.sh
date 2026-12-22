#!/bin/sh
# cvc_check.sh DIR -- check an OSS CVC install (install_cvc.sh: DIR = .../cvc_<first 8 of sha256(bin/cvc64)>/) before any
# run that uses it; exit 0 and one "CVC_CHECK OK ..." line, or exit 1 and "CVC_CHECK FAILED: why". Nothing simulated by a
# CVC that fails this is a result.
#   1. the binary: sha256(DIR/bin/cvc64) = DIR/FINGERPRINT's sha256= AND its first 8 = DIR's name suffix; the wrapper
#      DIR/cvc64's sha256 = FINGERPRINT's wrapper=. Any other binary (another build, another flag set) fails here.
#   2. what cvc64 needs at run time on this machine: gcc and as on PATH (it writes x86-64 assembly, runs `as`, links the
#      simulator with `gcc -std=gnu99 -no-pie ... -lm -ldl -lpthread -lz -lc`; libz.a comes from DIR/lib).
#   3. behaviour, against iverilog's vvp on the same file (an independent implementation of the standard's C, not a typed
#      number): $dist_normal / $random / $dist_uniform sequences equal, and the $dist_normal values not all one value. An
#      -O2 build without -fwrapv returns 238 for every $dist_normal (its LCG's signed overflow): it fails here even if
#      someone re-fingerprints it. (The fid flop model's metastability draws are $dist_normal: cells/gls/fid_core.vh.)
set -u
D=$(cd "$1" 2>/dev/null && pwd) || { echo "CVC_CHECK FAILED: no dir $1"; exit 1; }
F=$D/FINGERPRINT; B=$D/bin/cvc64; W=$D/cvc64
fail() { echo "CVC_CHECK FAILED: $*"; exit 1; }
[ -f "$F" ] && [ -x "$B" ] && [ -x "$W" ] || fail "$D lacks FINGERPRINT / bin/cvc64 / cvc64"
want=$(sed -n 's/.*sha256=\([0-9a-f]*\).*/\1/p' "$F" | head -1); wantw=$(sed -n 's/.*wrapper=\([0-9a-f]*\).*/\1/p' "$F" | head -1)
got=$(sha256sum "$B" | cut -c1-64); gotw=$(sha256sum "$W" | cut -c1-64)
[ -n "$want" ] && [ "$got" = "$want" ] || fail "bin/cvc64 sha256 $got, FINGERPRINT says ${want:-nothing}"
[ "${D##*/cvc_}" = "$(echo "$got" | cut -c1-8)" ] || fail "dir name ${D##*/} does not carry the binary's sha256 $(echo "$got" | cut -c1-8)"
[ "$gotw" = "$wantw" ] || fail "wrapper cvc64 sha256 $gotw, FINGERPRINT says ${wantw:-nothing}"
command -v gcc > /dev/null || fail "no gcc on PATH (cvc64 links every simulator with gcc)"
command -v as > /dev/null || fail "no as (binutils) on PATH (cvc64 assembles its output with as)"
command -v iverilog > /dev/null && command -v vvp > /dev/null || fail "no iverilog / vvp for the behaviour check"
T=$(mktemp -d "${TMPDIR:-/tmp}/cvc_check.XXXXXX") || fail "mktemp"
trap 'rm -rf "$T"' EXIT
cat > "$T/dn.v" <<'EOF'
module tb;
    integer seed, i, v, s2, r;
    initial begin
        seed = 12953 * 7919 + 17;
        for (i = 0; i < 8; i = i + 1) begin v = $dist_normal(seed, 0, 37); $display("dn %0d v=%0d seed=%0d", i, v, seed); end
        s2 = 42;
        for (i = 0; i < 4; i = i + 1) begin r = $random(s2); $display("rnd %0d r=%0d seed=%0d", i, r, s2); end
        s2 = 42;
        for (i = 0; i < 4; i = i + 1) begin r = $dist_uniform(s2, 0, 100); $display("uni %0d r=%0d seed=%0d", i, r, s2); end
    end
endmodule
EOF
( cd "$T" && iverilog -o dn.vvp dn.v && vvp -n dn.vvp ) > "$T/i.log" 2>&1 || fail "iverilog / vvp on the check file ($(tail -1 "$T/i.log"))"
( cd "$T" && "$W" +usedir="$T" -o dnsim dn.v && ./dnsim ) > "$T/c.log" 2>&1 || fail "cvc64 could not compile / link / run the check file: $(grep -iE 'error|not found|cannot' "$T/c.log" | head -2 | tr '\n' ' ')"
grep -E '^(dn|rnd|uni) ' "$T/i.log" > "$T/i.txt"; grep -E '^(dn|rnd|uni) ' "$T/c.log" > "$T/c.txt"
[ "$(grep -c . "$T/i.txt")" = 16 ] || fail "vvp printed $(grep -c . "$T/i.txt") of 16 check lines"
cmp -s "$T/i.txt" "$T/c.txt" || fail "random-number functions differ from vvp: $(diff "$T/i.txt" "$T/c.txt" | grep '^>' | head -2 | tr '\n' ' ')"
[ "$(grep '^dn ' "$T/c.txt" | sed 's/.* v=\([-0-9]*\).*/\1/' | sort -u | grep -c .)" -gt 1 ] || fail "\$dist_normal returns one value"
echo "CVC_CHECK OK ${D##*/} sha256 $got | gcc $(gcc -dumpfullversion 2>/dev/null || gcc -dumpversion) | as $(as --version | head -1 | sed 's/.* //') | dist_normal/random/dist_uniform = vvp"
