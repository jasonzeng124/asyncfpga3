# synth11 keep/: open work 11(a), the synthesis A/B handed over as a spec (re-scoped 19:5xZ 12-23)

The harness refused REPORT.md, so this file stands in for it (as the brief says).

What was done (varshift only, as re-scoped; CPUs 55,119; npnr_a21 e5015ac1c00ecc25 after toolchain.sh rc 0):
- Step 1. Tools: yosys 0.62 (7326bb7d6, sha256/16 32e66414282b0264), yosys-abc ABC 1.01 (646e5c6d041a8c3b). The kernel flow's
  synthesis is cells/hw/build_bench.sh:340-352 (a hand-spliced map_luts without xilinx_dffopt), not cells/flow.sh:285.
  build_bench.sh is not a memo key and not in rule_code, but it IS in v34's flow_code. abc9 works with -flatten,
  -nosrl/-nolutram/-nobram/-noclkbuf and bdc's keep_hierarchy regions: all 9 fused regions kept, and 3316 keep'd LUTs
  identical in name, type and INIT.
- Step 2. Three arms, each built through the same build_bench.sh: base, A1 `synth_xilinx -abc9` (abc9 -W 300), and A2 the
  default ABC LUT script + one `if -g` SOP-balancing pass. They go in through a define-style knob, BD_SYNTH_ARM
  (synth_arm.patch). All routes are unsized (emit.py estimates); seeds 1-4 for every arm.
  - Kernel LUTs, delay lines apart: base 4537, A1 4255 (0.938), A2 4873 (1.074).
  - SLOW_MAX region data peaks, mean of 4 seeds, A1 / base: geomean 0.941 over 10 regions (sum 0.944). ucmpi1 0.84 and
    ucmpi2 0.86 are faster; uxori7, the shifter, is 1.002 (no effect; seed 1 alone said 0.856). A2 / base: 1.072 (the shifter
    1.12, no overlap).
  - Knob unset = byte-identical JSON / SDF. BD_SYNTH_ARM=bogus exits 2. Numbers: HANDOFF.md section 2, probe_results.txt.
- FINDINGS (judge bugs, for npnr; HANDOFF section 3):
  1. cells/gls/fid/xray_delay.py:984 and fasm2net.py:1568 un-escape SDF names with replace("\\",""). Every cell whose
     nextpnr name contains a backslash keeps nextpnr's nominal delays (xray.sdf) or gets no IOPATH and 0-ps inputs (fasm.sdf).
     A1 on varshift: 709 LUT sites, 66 in the kernel, 592 arcs refused by the annotation gate. Base and A2: 40 harness LUT
     sites + 12 CARRY4 only. A census of 40 cached shipped routes: no kernel cell affected today. sdf_unescape.patch fixes
     both files: 1932 -> 0 zero-delay arcs, 592 -> 0 refused.
  2. cells/gls/ps/gen_kwin_mon.py finds the kernel start through yosys's `$0\req_core` net name, which abc9 drops, so
     kwin = NA on A1 routes.
  No bitstream bug was found (fasm_audit PASS, ffmux clean, fasm_equiv EQUIVALENT, GLS SLOW_MAX PASS 10/10 on every arm).
- Step 3. PREDICTION.md, stamped 2026-12-23T20:03:01Z, before any farm result.

To land: nothing lands under an in-flight v34 refresh. sdf_unescape.patch changes rule_code, flow_code and the cells/gls memo
keys: it is a judge fix for the next rule version. synth_arm.patch changes v34's flow_code only. Both apply at 8cca605118.
Files: MANIFEST.txt.
