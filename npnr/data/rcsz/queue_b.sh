#!/usr/bin/env bash
# queue_b.sh -- M1b's runs (b), one after the other (each lane under the lock): countloop s1 then horner s2 x8, with
# tc/rcsz and research's size_step.sh as patched (runs/rcsz/resb), the per-round checks on, xray.sdf kept (a link), and
# nextpnr.sdf kept for the per-round xray_delay.py re-run.
D=$HOME/dev2/proj/afpga-npnr; cd "$D" || exit 1
E=(NEXTPNR_SIZER_XRAY_CHECK=1 NEXTPNR_SIZER_XRAY_KEEP=1 NEXTPNR_SIZER_SDF=1)
scratch/rcsz/lane_sz.sh repo/npnr/data/cyc/specs/countloop_s1.spec cl_b tc/rcsz runs/rcsz/resb "${E[@]}" > runs/rcsz/cl_b.out 2>&1
scratch/rcsz/lane_sz.sh runs/rcsz/specs/horner_s2.spec hn_b tc/rcsz runs/rcsz/resb "${E[@]}" > runs/rcsz/hn_b.out 2>&1
