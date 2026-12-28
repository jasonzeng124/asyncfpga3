#!/bin/bash
# mk_fake_tc.sh -- the two fake toolchains tc_once_test*.sh build with (as run 2026-12-23): 'good' = npnr_a21's files
# (nextpnr e5015ac1c00ecc25) with a yosys stub that stops the harness after the gate; 'bad' = the same with a copy of
# the a21 binary whose REG_INIT_FF fingerprint string is corrupted (sha256 9122576bdc3ab92d): toolchain.sh must refuse it.
mkdir -p /tmp/bot/tmp/fasm_tmp/tcneg && cd /tmp/bot/tmp/fasm_tmp/tcneg && mk_fake() { D=$1; NP=$2; rm -rf $D; mkdir -p $D/openxc7/bin; for f in $SHARED/research_tc/npnr_a21/openxc7/bin/*; do ln -s "$(readlink -f $f)" $D/openxc7/bin/$(basename $f); done; rm $D/openxc7/bin/nextpnr-xilinx $D/openxc7/bin/yosys; ln -s "$NP" $D/openxc7/bin/nextpnr-xilinx; printf '#!/bin/sh\necho "STUB yosys: the harness stops here"; exit 1\n' > $D/openxc7/bin/yosys; chmod +x $D/openxc7/bin/yosys; for f in share xc7z010clg400.bin lib; do ln -s "$(readlink -f $SHARED/research_tc/npnr_a21/openxc7/$f)" $D/openxc7/$f; done; ln -s "$(readlink -f $SHARED/research_tc/npnr_a21/openxc7-src)" $D/openxc7-src; }
mk_fake good $(readlink -f $SHARED/research_tc/npnr_a21/openxc7/bin/nextpnr-xilinx)
cp $(readlink -f $SHARED/research_tc/npnr_a21/openxc7/bin/nextpnr-xilinx) bad_nextpnr && python3 - <<'PY'
p='bad_nextpnr'; b=bytearray(open(p,'rb').read()); s=b'REG_INIT_FF'; n=b.count(s); i=b.find(s)
assert n>=1, n
while i>=0: b[i+len(s)-1]=ord('X'); i=b.find(s,i+1)
open(p,'wb').write(b); print("corrupted", n, "occurrence(s) of REG_INIT_FF")
PY
chmod +x bad_nextpnr; mk_fake bad /tmp/bot/tmp/fasm_tmp/tcneg/bad_nextpnr; sha256sum bad_nextpnr | cut -c1-16
