# Proved-rewrite memo for the validation fixtures (2026-12-21)

`cache_val.tsv` = `research/data/autorw/cache_v11.tsv` byte for byte (129 lines), then one row per validation fixture
(`research/data/validation/fixtures/frontend/K/comp/handshake_transformed.mlir`, 17 kernels), made as cache_v11's rows
were: (a) formal's census passes (claude/formal 5b4c68912, `auto_rewrites.sh` = plain_pass then eq2_pass), then, where (a)
proved nothing, (b) formal A34's translation-validated plain move (claude/formal cf2aca89f, `ring_dec_route.py` up to 4
edits + `tv_gate.sh`). Use: `AUTO_PROVED_RW=cache AUTO_PROVED_RW_CACHE=research/data/validation/autorw/cache_val.tsv`.

**Result: no pass proved on any of the 17; every row is `none`** (no output MLIR, so no RTL check was due). (a) matched
nothing on any kernel; (b) edited 8 and proved none (cfront cannot read their C: array parameters, 64-bit / 16-bit
types); the other 9 had no test its side conditions accept. No counterexample anywhere: "not proved" means not checked.
Only the default (x2) fixtures are here: no rows for x4 / p8 / x8 forms of these kernels.

## Setup

- Worktrees of this repository: `/tmp/bot/formal_a` (claude/formal 5b4c68912), `/tmp/bot/formal_b` (cf2aca89f). The
  two cannot be one checkout without a check: auto_rewrites.sh / plain_pass.py / eq2_pass.py / dfimport and every
  Lean file of 5b4c68912 are unchanged at cf2aca89f (only new files), but `fuse_check.py` differs, so each tool ran
  from its own commit.
- Lean v4.35.0 (~/.elan). Formal's farm lake cache `$SHARED/lake/a65e684bd52b.tar` (key = md5(lean-toolchain +
  lake-manifest.json)[:12], the same at both commits) untarred into each `formal/lean` (as formal's requests do:
  `tar -C formal/lean -xf`), then in formal_a `lake build Formal.Rewrite.PlainPass Formal.Rewrite.Steps.ScriptSound
  Formal.Rewrite.Rename` (2 min 43 s, 27 jobs). tv_gate's `lake env lean` needed nothing more in formal_b.
- **bdc: the rows' own, not HEAD's.** (a) imports with research bdc at **fc64d03dcb** (the census commit,
  `git archive fc64d03dcb bdc`); (b) with research checkout **eb22cf39e** (A34's, worktree `/tmp/bot/formal_rs34`),
  through a research tree `rs_tv/` that has eb22cf39e's `bdc`, HEAD's `kernels/` and `research/data/suite/dynsrc/`
  (the C of the 12 public kernels and of test_memory_10 / 12 / 18, matrix), and if_loop_3's C from
  `dynamatic/integration-test/if_loop_3/` (whole folders linked, as ringfuse_autoproof.sh links its own).
  Reason: **HEAD's bdc cannot be imported by formal's dfimport.** Under BDC_AUTO=1 (with BDC_RING_FUSE=0 too)
  `mlir2lean.py` stops with `KeyError: 'b'` (op_expr, a binary op with no second port in bdc's fusion plan) since
  **c42537904d** (flow v29: trip fusion as code); bisected over the 54 bdc commits since fc64d03dcb (6ae9ecda73 imports,
  c42537904d does not).

## Reproduction check (before any validation fixture was run)

- (a) on every census fixture (research 4fc96e310b `cloud/fixtures/frontend`) whose md5 is a `cache.tsv` row: 56 of
  cache.tsv's 62 rows (the other 6 fixtures are not at that commit). **With bdc fc64d03dcb: 56 / 56 the same**,
  including the 8 PROVED rows with outputs byte-identical to `research/data/autorw/*.mlir` (countloop d562c024,
  collatz 98a5a519, ... ). **With HEAD's bdc (f522725ef8): 52 / 56**; collatz and collatz64 (eq2_pass) and twoloops
  and varshift (plain_pass) are refused (the KeyError above). So `suite_one.sh AUTO_PROVED_RW=1` with today's bdc
  would drop 4 of the 8 proved rewrites; the cache mode (what the flow runs) is not affected.
- (b) brhash (cbb11a70) and nested (8e2b03ff): ring_dec_route 1 edit each, **tv_gate PROVED under flag set s1**
  (AP_INEQ AP_OPSX CF_MULTIDECL CF_IFTEST, as A34's census), outputs 91c9e8a5 / 83c7b033 byte-identical to
  `research/data/autorw/brhash.mlir` / `nested.mlir`; brhash the same through `rs_tv/`. With HEAD as the research
  checkout, brhash is "not proved" (autoproof: `KeyError: 'b'` on all three flag sets).
- Three validation fixtures are the very fixtures A34's census ran (same input md5): test_memory_10, test_memory_18,
  if_loop_3. Here (b) makes the same edits, output md5s equal to A34's (01a17b74, f5cd7ad1, 7bf53886). A34 had no
  C for them ("no C source"); here cfront has the C and refuses it (array parameters).

## Per kernel (input md5 = the row's key)

(a) is the same on both bdcs for all 17: `plain_pass: no match, OUT = IN`, `eq2_pass: no match (OUT = IN)`.

| kernel | input md5 | (b) ring_dec_route | (b) tv_gate (its message; the reason from its s0/s1/s2 logs) | row |
|---|---|---|---|---|
| fibcall | fb3f3b53 | no edit: refused cmpi0: fork input is not an addi of the test width | - | none |
| prime | a15a9076 | no edit: refused cmpi1: fork input is not an addi of the test width | - | none |
| usqrt | 59285ebe | no edit: cmpi0 / cmpi1: test lhs is not a 2-way fork; cmpi2: step is not a constant 1 | - | none |
| bit_count | 1a83cfe7 | no edit: no candidate test | - | none |
| modul64 | a899d552 | 1 edit (cmpi1, ult i8, bound 65 -> 64) -> 4fc81fd0 | not proved under any flag set; cfront: `in_int_t is uint64`: only 32-bit int/unsigned (s2: unsupported) | none |
| xbingcd | c8ae4398 | no edit: no candidate test | - | none |
| crcu8 | 387dc0bc | no edit: refused cmpi2: step is not a constant 1 | - | none |
| expint | e5a8c3bd | 1 edit (cmpi7, ult i8, bound 101 -> 100) -> c388dafd | not proved; cfront: unsupported parameter type 'long' (s0, s1); line 51: expected ;, got 'e6' (s2, CF_W64) | none |
| crc32buf | 90c8d41a | no edit: no candidate test | - | none |
| edn_fir | 9dc336b9 | 1 edit (cmpi1, ult i7, bound 50 -> 49) -> 81e94c00 | not proved; cfront: `in_int_t is short`: only 32-bit int/unsigned | none |
| ns_search | c8f42261 | 4 edits (cmpi1-4, ult i4, bound 5 -> 4) -> 3c122f71 | not proved; cfront: cannot lex at `[5][5][5][5], int answer[5][5]` (array parameters) | none |
| countnegative | 1a022382 | 2 edits (cmpi1, cmpi2, ult i6, bound 20 -> 19) -> ce4b671b | not proved; cfront: cannot lex at `[ MAXSIZE ][ MAXSIZE ], int re` (array parameters) | none |
| test_memory_10 | 6f98d4ce | 1 edit (cmpi1, slt i32, bound class of 8 channels) -> 01a17b74 | not proved; cfront: cannot lex at `[N], in_int_t n` (array parameter) | none |
| test_memory_12 | fe687f15 | no edit: refused cmpi0: step is not a constant 1 | - | none |
| test_memory_18 | 2d097457 | 1 edit (cmpi0, ult i3, bound -4 -> 3) -> f5cd7ad1 | not proved; cfront: cannot lex at `[N], in_int_t y[N]` (array parameters) | none |
| matrix | 16c8a5fa | no edit: refused cmpi0: step is not a constant 1 | - | none |
| if_loop_3 | 798c9b3a | 1 edit (cmpi2, slt i32, bound class of 13 channels) -> 7bf53886 | not proved; cfront: cannot lex at `[N], in_int_t b[N], in_int_t n` (array parameters) | none |

matrix's fixture md5 (16c8a5fa, the unrolled form) already has a cache_v11 row (`matrix none - - unrollmem`, added
without running the passes); its new row says the same, and suite_one.sh takes the first match, so its builds read
`rw=none(memo@unrollmem)`.

## Commands (scripts and logs in /tmp/bot/formal_work, not committed)

```
# (a), per fixture FX (bin/run_a.sh): as suite_one.sh AUTO_PROVED_RW=1, with the census bdc
PATH=$HOME/.elan/bin:$PATH BDC_AUTO=1 BDC_RING_FUSE=0 \
  bash /tmp/bot/formal_a/formal/tools-A/rewrite/auto_rewrites.sh FX OUT.mlir --bdc <research fc64d03dcb>/bdc
# PROVED <=> a line '^(plain_pass|eq2_pass): PROVED' and OUT differs from FX (suite_one.sh's test)
# (b), per fixture (bin/run_b.sh): plainroute_census.sh's loop body at cf2aca89f, unchanged
export BDC_AUTO=1; cur=FX
for p in 1 2 3 4; do python3 /tmp/bot/formal_b/formal/tools-A/rewrite/ring_dec_route.py $cur K.p$p.mlir || break; cur=K.p$p.mlir; done
timeout 3600 /tmp/bot/formal_b/formal/tools-A/rewrite/tv_gate.sh <rs_tv> K $cur <ABSOLUTE outdir>   # if >= 1 edit
```

tv_gate.sh needs an absolute OUTDIR (it `cd`s into formal/lean before `lake env lean`; with a relative one every
flag set fails as "not proved"). All runs pinned to 4 CPUs (taskset). Wall time: 07:54 - 08:09 UTC (lake untar 2 min x 2, build 3 min; the census reproduction 3 min; the 17 kernels: (a) 15 s on both bdcs, (b) 5 s).

## Other forms (added by the research session after the helper)

The x4 / p8 / x8 fixtures of research/data/validation/fixtures/frontend_{u4,p8,u8} get rows asserted `none` (labels
`unroll4_val`, `pred8_val`, `unroll8_val`), as the headline's x4 / p8 / x8 rows were (`unroll4`, `pred8`, `unroll8`): 7 x4 /
p8 rows and 3 x8 rows (edn_fir, test_memory_12 and matrix x8 are byte-identical to their x4: one row each).
