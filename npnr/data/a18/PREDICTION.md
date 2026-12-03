# np_build_a18 proofs on the desktop (tc/x34, from repo/ = claude/npnr), 19:24 UTC
P1 v14_1b binary_search, sizer off: NOT 49bac850 any more (the knobs are defaults now); predicted sdf 27c6fabb (D4 in wt/res17).
P2 the fixed edit and P3 the re-place loop: new values, deterministic; whatever they are becomes the farm's expectation.
19:28 UTC: P1 27c6fabb held (bench 91.02). P3 met 83 at once (no re-place); its sdf 9f876e40 differs from P1 only in IOPATH line order (fasm b909906e both): cosmetic. P3b = TARGET_MHZ=100: attempts until one meets 100 or the 8th refuses; deterministic.
