## STATE (final)
Done:
- keep/landing_v2_code.patch (md5 c38c4bc6): v2 (fe_exitmerge.py) + the A110 fallback, knob removed. CODE ONLY: no
  fixtures / memo rows yet. Applies (git apply --check) at 87e5741702.
- keep/landing_v1_code.patch (md5 483159cf): v1 + formal A107 Q5's two refusals (ported verbatim from v2) + the same
  fallback, knob removed. Code only. Applies at 87e5741702.
  Both: FE_EXITMERGE removed (4h always runs; =1 still accepted, any other value exit 2, as audit T265); NEG controls kept
  (FE_EXITMERGE_NEG exit / nexti, + pol in V2); bdc/test_exitmerge.py (Q5 refusals, knob refusal, A110 fallback on gv1
  [+ gy7 in V2], the latter skipped without Dynamatic). Fallback differs from v2/a110: re-run via exec with only
  FE_EXITMERGE_A110 set, and the caller's own FE_UNROLL_MEMOK_FALLBACK / FE_PRED_STORE_FALLBACK restored
  (FE_A110_ENTRY, captured at first entry), so the re-run is the no-4h compile from the start (v2/a110 inherited values
  a 4d / store-form re-run had set; never hit in the scan, but it answers ONCALL's "state left over" question).
- Frontend scan, 125 kernels x {x2,u4,p8,u8}, lanes base / V1 / V2 (keep/scan/cmp_all.tsv, lines_*.txt):
  V1 changes exactly binary_search + ns_search; V2 exactly binary_search, ns_search, prime, expint; every form's handshake
  = its x2 (8bd857b7 / 61e2ac30 / c35d32d4 / ee0d9663 = the A/B arm fixtures); changed set = "given one exit" set; 0
  fallbacks fired; all other 492 pairs identical in every comp file. threshold u8 times out in step 8 in base (1800 s);
  variants stopped there with identical step-8 input (thr_watch.txt). Base = committed fixtures except the known
  sum3 / test_memory_12 x2; u8 = research/data/unroll8/fixtures (10/10).
- Formal's kernels at FE_UNROLL_N=1 (lines_A_tail.txt): V2 gy7 falls back -> c21041fd = base; V1 gv1 falls back -> dbd7e657
  = base; V1 refuses gy7 / gx129 at L3 (= base). x2 forms: nothing rewritten.
- pytest: q5 + knob tests pass in both (6 each) and fail 4/6 on v1-unpatched + HEAD frontend.sh (negative check).
- Expected values from the C (oracle.sh / oracle_mem.sh) remake all 8 .exp in exitmerge/rtl, v2/rtl. HEAD's bdc emits
  the same Verilog (less line 1) for the 4 arm fixtures as at 2775b11804 / ccbf4c05ad, where the earlier RTL PASSes ran.
NOT done (killed): validation fixtures via vfx.sh (note: my v1 and v2 runs of one kernel collide on /tmp/bot/tmp/vfx/K_F;
  run one variant at a time), samecond over all lanes, simcheck of formal kernels, full bdc pytest, the RTL queue, the
  fixture placement + memo rows, LANDING.md.
## Next (successor)
