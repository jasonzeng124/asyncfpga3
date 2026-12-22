# rommem: a constant array as a ROM, a memory over 1024 words as banked bd_mem (2026-12-22)

The two flow gaps the owner named (PROGRAM "Owner, 2026-12-22 02:05 UTC"; research/data/validation/README.md's
refusal table): test_constant_array ("bdc's parser has no handshake.ram") and matvec ("m[100][100] ... one bd_mem is
1024"). Both closed in bdc for any kernel of the shape, not by name. No cells/rtl change. Helper rommem; the patches
are keep/bdc_rom_bank.patch (bdc), keep/kernels_rommem.patch (three test kernels), keep/suite_data.patch (the two
Dynamatic sources for the oracles, their vectors).

## What bdc does now

**ROM (bdc/hs/parse.py, bdc/emit.py rom_rewrite, bdc/compute.py emit_rom_unit).** The parser reads MLIR's generic form
`%m = "handshake.ram"() {initialValue = dense<...>} : () -> memref<NxiW>` (the one generic op Dynamatic prints in a
handshake function; it round-trips). A ram read ONLY by loads behind one mem_controller is a ROM: each load becomes a
`rom` compute unit (bd_join over the address, the `uor` anchor, the request delay, so rule A audits it like any unit),
the table in explicit LUTk primitives whose INIT bdc computes (no `case`, no array: nothing for yosys to infer as a
memory, CLAUDE.md's warning). The ram and its controller go (memStart sunk, memEnd's reader takes ctrlEnd). Refused by
name: a written ram (bd_mem has no INIT and is frozen), a ram behind an LSQ or shared, a table over ROM_MAX_WORDS =
4096, an initialiser bdc cannot decode (floats). BDC_ROM_NEG=bit|rev is the negative control.

**Banked memory (bdc/mem.py check_banked/_bank_body, bdc/emit.py).** A memref over 1024 words gets NB = ceil(depth/1024)
banks of the unchanged bd_mem gang. Every bank is clocked by the one port request (no request depends on an address
bit); bank b's write enable is m_we & (m_addr[AW-1:10] == b), payload timed by rule B with the address; the acknowledge
is a C-tree over every RAM C-joined with the selected bank's acknowledge through a replica of the read mux; read data
is muxed PER SLOT by that slot's own held address (p_rdata is one word per slot), because the port's m_addr is masked
and returns to zero while a consumer may still read. Banked: the plain, 2-slot arbitrated, host-arbitrated and tree
ports. A load+store pair that BDC_MEM_2PORT would put on the two-port RAM takes the one arbitrated banked port instead
(the two-port RAM has no banked form); BDC_MEM_BANK's parity plan declines a banked memory (the tree instead); a
predicated store pair (BDC_PSTORE) on a banked memory is refused. Bound: BANK_MAX_RAMS = 96 RAMB18 per memory
(trisolv's 1,000,000 words = 1954 RAMB18 is refused by name). BDC_BANK_NEG=fold|sel is the negative control.

**Device fit (yosys, flow synth; syn_stat.sh).** matvec as the patched frontend keeps it (x2, md5 a7a0da81):
RAMB18E1 = 24 of 120 (m: 10 banks x 2 = 20, v 2, out 2), LUT 2007, DSP48E1 6. 16384 x 32 would be 32 RAMB18; bdc banks
the DEPTH (10000 words), not the address space. Dynamatic's own build (dynamatic/data/rtl-config-verilog.json) keeps an
argument array OUTSIDE the kernel: mem_to_bram turns the controller into one BRAM port pair of ADDR_WIDTH (14 bits for
m) and the RAM is the vendor tool's to infer; its handshake.ram is ram_generator.py's Verilog array with initial
values, again left to inference -- what bdc must not rely on here (iverilog cannot see it).

**Frontend.** HEAD's frontend made both kernels' fixtures rolled only because fe_unroll_check's bdc call failed (the
parse error, the size refusal). With the patch the frontend keeps x2 for both: test_constant_array 523ef83f,
matvec a7a0da81 (cloud/fixtures still hold the rolled fallbacks; both forms are tested here).

## Evidence (all flow v30's BDC_* knobs + BDC_AUTO=1 unless said)

RTL (research/tools/suite/rtl_bench.sh, RTL_OPTIN=1; expected values from the C, oracle.sh / oracle_mem.sh with
ORACLE_RUNS=2; arrays read back after every call and compared too). ev/rtl_verdicts.txt:

| kernel (form) | result | negative control |
|---|---|---|
| test_constant_array (rolled fixture) | PASS 8/8 | |
| test_constant_array (x2) | PASS 8/8 | BDC_ROM_NEG=bit FAIL 0/8; =rev PASS 8/8 (a sum cannot see order) |
| romperm (NEW, order-sensitive ROM, 20 words) | PASS 10/10 | BDC_ROM_NEG=rev FAIL 0/10 |
| matvec (rolled fixture) | PASS 2/2 | |
| matvec (x2: m on bdc_memport_arb_host_14_32_3_b10) | PASS 2/2 | |
| bankmem (NEW, 1100 words, a word of each bank per trip) | PASS 4/4 | BDC_BANK_NEG=fold FAIL 0/4 |
| bankrw (NEW, 1100 words, load+store pair, the 2PORT fallback) | PASS 4/4 | BDC_BANK_NEG=fold FAIL 0/4 (arrays) |

Synthesised ROM against the C (rom_netlist_check.sh: yosys as cells/flow.sh, every bdc_rom_* module simulated with
yosys's cells_sim.v over every address against the array printed by the compiled C; no memory cell in it):
test_constant_array x2 and rolled words=9 bad=0, romperm words=20 bad=0; BDC_ROM_NEG=rev: bad=8, bad=20 (FAIL).
ev/romnet_tca.txt, ev/queue1.log.

Unit tests: bdc/test_rom.py (parse round trip, dense decoding, the rewrite on both forms, written-ram refusal,
exhaustive per-address iverilog sweep of 4 tables up to 1000 x 8 and 100 x 32, reversed table must fail) and
bdc/test_bank.py (old port unchanged, fit refusals, iverilog bench of a 3-bank port: every word written via one slot
read via the other and HELD after request and acknowledge fall; BDC_BANK_NEG=sel and =fold must fail; matvec's and
bankrw's emissions). Against HEAD's bdc: 16 failed, 1 skipped (ev/tests_at_head.txt). Full `pytest bdc/` was last run BEFORE test_bank.py
existed (136 passed, 1 skipped); test_bank.py alone: 7 passed; the final full run was scheduled and stopped: RERUN IT.

Emission diff over every fixture (cloud/fixtures/frontend*, research/data/validation/fixtures/frontend*, 221; plain
emit.py and the flow's auto.py + emit.py --no-top --host-mem), run BEFORE the last emit.py change (the 2PORT banked
fallback and _bank_plan's decline, both only for memories over 1024 words; the final rerun was stopped): ev/ediff_summary.txt. Every fixture HEAD emits is
byte-identical (flow: from line 2, line 1 names the input path); test_constant_array and matvec newly emit; the rest
fail at HEAD and here alike (LSQ; test_internal_array / test_unroll's ram behind an LSQ now refused by name; trisolv
by size).

Routed (local, research/tools/suite/suite_one.sh K 1 4 4 with vbuild.sh's v30 export line, nextpnr 8eb763d9512916cd,
toolchain.sh PASS): test_constant_array (x2, bdc diff bc9f5264 = this patch minus two comment edits) ONLY, then
STOPPED by the coordinator (helper cap) before the draws: auto_size it 0 CLEAN as sized in place (INPLACE sizer, 4
rounds; the ROM reads uload1/uload3 were audited by rule A and padded, -46/-44 ps at round 2, clean at round 4); the
full stack on the route (bits-decoded netlist, prjxray SDF) returned all 8 calls' C-oracle values, fasm VERDICT
EQUIVALENT, ffmux-clean, CERET_GATE ok. NO bench_gate draws (the GLS at slowmax/meas) ran: no GLS PASS is claimed.
bankmem and romperm routed flows were scheduled and never started. ev/routed_tca/.

## NOT shown

- No board run. No routed GLS of matvec: a call is ~10200 words of host fill plus 10000 MACs (RTL: 0.46 ms of bench
  time for 2 runs x2, 0.71 ms rolled, under bench_gate's 1.2 ms TBATCH; the fill is outside it), hours of timed
  simulation per draw on one core; bankmem (the same banked arb_host port shape at 1100 words) stands in for it.
- One placer seed per routed kernel (CLAUDE.md asks 4 for any number); no latency claim is made.
- Rule C audits each RAM's clock-to-out, not the bank read mux after DOADO: the replica-mux acknowledge covers it by
  construction, and only the routed GLS (bankmem) tests it.
- test_constant_array's answer is a sum: it cannot see a permuted table (BDC_ROM_NEG=rev passes it); addressing is
  shown by the per-address sweeps, the netlist check and romperm.
- The two-port (bd_mem2p) and BDC_MEM_BANK ports are not banked; a written initialised array and ROMs over 4096 words
  stay refused.
