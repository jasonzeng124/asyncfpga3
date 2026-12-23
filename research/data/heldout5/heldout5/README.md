# heldout5: the tree chain L L S with its store on RAM port B (BDC_MEM_TREE2P; helper heldout5, 2026-12-23)

PROGRAM 5 item 5 ("fix what [validation] found in the compiler"): the memory kernels' serialized port. A DRAFT for an A/B,
not landed. The per-kernel causes of the held-out table are in $SHARED/helpers/heldout5/keep/README.md.

## Why
valslow's GLS hops (research/data/validation/trace/valslow/REPORT.md, seed 1, npnr_a18 8eb763d9512916cd): on
test_memory_10 / 18 each loop trip makes three accesses on ONE arbitrated port (two loads and the store of a[i] / x[i]),
31 of 57.5 ns and 34 of 62.1 ns of a trip, ~9 ns up and ~5 ns of handover each (M1). M3 (landed with flow v32: the
token latch and the store's operand links on the tree) took the store's operand hold off the index fork, measured 0.958 /
0.932 (mt_ab), but the port still serializes L, L, S. Dynamatic's memory controller puts loads and stores on two RAM
ports. bd_mem2p (cells/rtl/optin, unchanged) already gives bdc a write-only port B (the landed BDC_MEM_2PORT pair, pstore,
bank); only the 3-accessor tree never uses it.

## The change (t2p.patch: bdc/mem.py + bdc/emit.py; no cell, no rule file)
- bdc/mem.py emit_port_2p_arb: slots 0 / 1 (the loads) through one bd_arbiter on RAMB18 port A, the bench's host slot
  (3) outside it through _host_split exactly as _emit_port_arb_host; slot 2 (the store) alone on port B, its payload
  masked by its request as emit_port_2p's; DSETUP / DCO and DSETUP_B / DCO_B per RAM; simulation checks: both grants,
  host vs the loads, host vs the store; a `tsel` for the chain-order monitor.
- bdc/emit.py: under BDC_MEM_2PORT, a controller whose accessors are exactly load, load, store AND whose tree chain M3
  latches (tree_tl set: one block chain, the store last and only, every accessor MC with no deps, no xblock, no bank)
  gets that port when BDC_MEM_TREE2P=1 (the A/B arm's define; if adopted the knob goes). Port B's sizing keys are
  emitted as for the pair; the chain-order monitor checks the store at port B's clock.
- The order given up: the one M3 already gives up at the arbiter (a later trip's load before an earlier trip's store),
  plus their OVERLAP at the RAM. Both rest on Dynamatic's no-RAW / no-WAW marks. A same-word overlap is what would
  break; RTL and GLS RAM models print "RAMB18 COLLISION". Formal question: $SHARED/helpers/heldout5/keep/formal_question.md.

## Checks so far (c100d8aad5, rule code 38b998c0e8d1)
- Emission census (keep/census*, v32_emit's environment, all 123 emitting fixtures of cloud/fixtures frontend / _u4 /
  _p8 / _u8): knob unset 123 / 123 byte-identical to HEAD; knob set exactly test_memory_10 and test_memory_18 change.
- pytest bdc: 141 passed, 4 skipped.
- Zero-delay RTL against the C (research/tools/suite/rtl_bench.sh + oracle_mem.sh; keep/rtl/results.txt), memtree's
  method: tm10 PASS 7/7 and tm18 PASS 4/4 in both arms at 0 and 500 ps per arc, 0 chain-order FAIL lines, 0 COLLISION
  lines (RTL cycles, not speed: tm10 190 -> 184, tm18 136 -> 128 at 0 ps). NEG (memtree's test_memory_5 at N = 16, a RAW
  across trips on an L L S chain): deps stripped + the store's operand links slowed 400 el. FAILS 0/4 (wrong arrays) with
  port B on, as without it; deps kept: refused (no port B instantiated), PASS 4/4.

## Files
t2p.patch (applies at c100d8aad5), t2p_ab.sh (the A/B body, sel_ab.sh's frame), tasks.txt (16), census.tsv,
PREDICTION.md (stamped before any routed result), memtree2p_ab_request.DRAFT.sh (not filed), starttest/ (task 1 local).
