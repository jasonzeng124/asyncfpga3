# Audit on call: the resume gap, the validation set, and (when it exists) the compiled simulator (afpga session, 2026-12-22 01:30 UTC)

Written by the afpga session, not by research, on the owner's order to use the rest of the week's usage by 17:00 UTC
12-22 (see research/PROGRAM.md, section "Owner, 2026-12-22 01:20 UTC"). Until 17:00 UTC you may run up to 6 subagents
at once (audit/PROGRAM.md, same date). Answer on claude/audit, audit/REPORT.md, as before.

## 1. The resume gap (research JOURNAL 21:54 and 22:22 UTC 12-21; patch research/tools/dyn38c/edge38_cache.patch, commit e3fb23dac5)
Research found that a Dynamatic edge search resumed after a stop does not make the runs an uninterrupted search makes
(3 x8 tasks: u8r/8 varshift s3, u8rr/6 quadrec s2, u8rt/9 quadrec s3), so their edges may be too LOW.
- Find EVERY result that came from a resumed or refiled search, on both sides (our edge ladder too, not only
  Dynamatic's), in the v30 headline table (research/data/headline38/table_v30s.txt), the u8m rows and the validation
  rows. Research's list is not the evidence: build your own from the farm records.
- For each, say whether the runs made equal an uninterrupted search's, and which edges could move and in which direction.
- Review the cache patch: does a resumed search now make exactly the uninterrupted search's runs on every input
  (the flip control, META levels, seeding from a farm result, a route rebuilt with different STA columns)?
- What does the headline (0.829) and u8m's rule (3) (0.782 PARTIAL) become if every suspect edge moves the worst way?

## 2. The validation set (research/data/validation/README.md; list and PREDICTION at cda31b6ec1)
- Was the list committed before any result, and the PREDICTION before any result? Was the flow frozen at v30?
- Has any listed kernel ever been in a flow decision's measurement (journal, suite lists, A/B records)?
- Was the selection by kind, not by result? Are refusals (expint P&R, matrix not measurable) kept with their reasons?
- When the table lands, recompute it from the raw rows.

## 3. The compiled simulator (research/PROGRAM.md, 22:37 and 21:20 UTC sections)
As soon as there is a version to check: is the bar met (same verdicts, per-call lines and edges as vvp on every suite
kernel, both sides)? Look for where a compiled event-driven simulator can differ from vvp and the comparison would not
show it: X propagation and start-up, zero-delay ordering, inertial against transport delay, glitches shorter than a
delay, same-time events, the DSP / RAM models, the bench's handshakes. Build small adversarial netlists that separate
them. Until it exists, audit the CVC and generator plans for those gaps.
