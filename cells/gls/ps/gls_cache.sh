#!/usr/bin/env bash
# gls_cache.sh -- what is the same for every draw of one route, made once per route (2026-12-03; research/JOURNAL.md
# "where the time goes": a collatz draw re-ran the prjxray delay calculation, the bitstream decode and its equivalence
# check on the same route and bits, ~45 s of 535).  Sourced by bench_gate.sh and build_ps.sh.  Each result is filed
# under the md5 of its inputs AND of the tool that made it, in the route's own directory ($HW/gls_cache), and copied
# into the caller's work directory, so a later draw of the same route gets the same bytes the first one made; a changed
# route, SDF, bitstream or tool gives a new key.  Writes go through a temporary name and mv, so two draws of one route
# running at once each compute and the cache holds one complete copy.
gls_key() { { cat "$@"; printf '%s|' "${XRAY_DB-}" "${XRAY_PART-}" "${XRAY_NEGCTL_WRONG_PIP-}"; } | md5sum | cut -c1-16; }   # + the tool's environment
# gls_xray_sdf HW D OUT LOG: OUT = xray_delay.py --routed HW/D_routed.json --sdf HW/D.sdf (G and PX set by the caller)
gls_xray_sdf() {
    local hw=$1 d=$2 out=$3 log=$4 c k
    c=$hw/gls_cache; mkdir -p "$c"
    k=$(gls_key "$hw/${d}_routed.json" "$hw/$d.sdf" "$G/fid/xray_delay.py")
    if [ -s "$c/xray_$k.sdf" ] && [ -s "$c/xray_$k.log" ]; then
        cp "$c/xray_$k.sdf" "$out"; cp "$c/xray_$k.log" "$log"; return 0
    fi
    PYTHONPATH=$PX python3 "$G/fid/xray_delay.py" --routed "$hw/${d}_routed.json" --sdf "$hw/$d.sdf" --out "$out" > "$log" 2>&1 || return 1
    cp "$out" "$c/.x$$.sdf" && cp "$log" "$c/.x$$.log" && mv "$c/.x$$.log" "$c/xray_$k.log" && mv "$c/.x$$.sdf" "$c/xray_$k.sdf"
}
