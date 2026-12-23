# racemc_sd0: a race whose margin has sd = 0 passed the race check (research, 2026-12-23; found from npnr M6's question)

**HELD, not landed.** race_mc.py is in the rule code (research/tools/static/rule_code.sh RULE_PATHS). It lands with
research/data/signoff/ixrow/ixrow.patch, which waits for formal Q-IX1, so that the re-judge stamps move once.

## The bug
- research/tools/race_mc.py prints `(mean / sd inf)` whenever sd = 0, whatever the mean's sign.
- Its normal-tail text then divides by sd, raising ZeroDivisionError after the distribution line has been printed.
- race_find.py catches the exception and keeps the printed line; race_pad.py reads `inf` as z = 1e9, so the race passes.
- Under race_mc's model every arc draws its own factor, so sd = 0 means every arc of both sides has zero delay. The
  margin is then exactly 0 at every model point, and a race with zero margin passed.
- No committed race output shows sd = 0 (git grep over research/data). npnr's C++ port (M6) writes an R! row in this
  case: "a check that did not evaluate is not a pass".

## The fix (racemc_sd0.patch, race_mc.py only)
- With sd = 0, z's text is `inf` only if the mean is positive (which cannot happen under this model). Otherwise it is
  `degenerate`, which race_pad.py does not parse: an R! gating row ("unfixable"), never a pass.
- The normal-tail text is skipped when sd = 0, so there is no crash.
- With sd > 0 every byte of race_mc's output is unchanged.

## Test (test_racemc_sd0.py TREE [CONTROL_SHA]; RESULTS.txt)
- A fake route with two zero-delay arcs goes through TREE's race_mc.run, then race_find's line format, then TREE's
  race_pad.py.
  - HEAD: race_mc raises, the line reads `(mean / sd inf)`, no row: **FAIL**.
  - Patched: `(mean / sd degenerate)`, an R! row: **PASS**.
- Control: a race with real delays (F 1000..2000 ps, S 100..200 ps) passes with no row in both trees, and race_mc's
  stdout sha256[:16] is 0c80c78a35f820d4 in both.
- HEAD's failure is the negative control: the patched tree with race_mc.py reverted is HEAD.

## What it does NOT show
- That zero-delay arcs ever reach a race spec on a real route.
- The fix was not run on a sizer round. With no sd = 0 race in the corpus, rounds should be byte-identical (npnr's
  harness build is byte-identical on all 93 rounds).
