# ro_many_fclk_top: the ring thermometer with FCLK0 counted inside the ring window

Built by helper boardtool (fork d), 2026-12-23 00:37-00:39 UTC. Rebuilt identically in a second private tree at
00:41-00:42 UTC: same sdf, fasm, routed json and bit payload.

- **RTL:** cells/hw/ro_many_fclk_top.v. These are ro_many_top's 128 rings plus one 32-bit counter clocked by FCLK0. The counter
  shares the rings' run / clear bits and synchronisers (scan address 14).
- **Build** (from cells/):
  `TC=$SHARED/research_tc/npnr_a18 BD_NO_TIGHTEN=1 BD_RLOC=none NEXTPNR_FREQ=200 NEXTPNR_SEED=1 hw/build_hw.sh ro_many_fclk_top`
  - nextpnr: npnr_a18, sha256 8eb763d9512916cd (toolchain.txt).
  - Fmax (nextpnr's model): slot counters 231.86-266.03 MHz; fclk0 207.51 MHz (needs 100).
  - fasm_audit PASS; ffmux_scan clean.
- **Measure:** `RO_DESIGN=ro_many_fclk_top python3 hw/ro_many_measure.py`. Unset RO_DESIGN gives the August route's
  behaviour, byte-identical TCL.

| file | md5 |
|---|---|
| ro_many_fclk_top.bit | 906aa521e9472e3d27617fe4aa657561 (configuration payload b18e8252cb5e171faa081035cf10c81d) |
| ro_many_fclk_top.sdf | d6136b187f0e09beedf06d10875409ca |
| ro_many_fclk_top.fasm | 8bd14a8f62855b26f06fb0bd1dfe54d3 |
| ro_many_fclk_top_routed.json | 9babd13288e8c8a9bca4a62b09b99c68 (not committed; rebuild, 2 min) |
| toolchain.txt | 41a965db4ba5c0aaad6f82442c15efbd |

The .bit file's md5 changes with every rebuild, because the header carries the date. Compare the payload, the sdf or
the fasm. This is a NEW route: its rings are not the August rings, and its periods are not comparable ring for ring with
August's. Its thermometer is its own FCLK-timed periods, from session to session. Design, checks and the item:
research/data/boardtool/d_fclk0_design.txt, d_checks.log, d_ro_many_fclk_route.txt, d_item_draft.txt.
