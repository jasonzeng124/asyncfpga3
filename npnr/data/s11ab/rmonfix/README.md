# rmonfix: the abc9 arm's TIMEOUT rows, the runt monitor's labels force the slow simulator (np_s11a)

- **What the farm shows:** 11 abc9 rows TIMEOUT (xorshift x4, countloop x3, fold64 x2, lfsrfind x2). Their base and
  depth rows pass well inside the limit.
  - In abc9 xorshift s3, gls-sim is 2272 s of the 3600 s limit; in base it is 135 s. On s4 it is 2849 s against base's
    105 s.
- **Cause, reproduced on the desktop** (smoke.sh row 340, abc9 xorshift u8 s3, tc/m14):
  - Every GLS draw's gensim build ends with "GENSIM-REFUSED generate: runt_mon.v: an escape in a name string: not
    covered", then runs under vvp (iverilog), about 20x slower.
  - The monitor's nm[] labels quote yosys names, and abc9's carry backslashes (role=$abc$95882$lut\uj0.b).
    research/data/speed/gen/ext.py refuses any backslash in a name string.
- **Fix: rmon_noesc.patch** (cells/gls/ps/gen_runt_mon.py, md5 8e67e7d7d8d80db102a7a5a76e268034) writes each label without its backslashes.
  - iverilog 12 prints an unknown escape (\u) as its letter (tested), so the printed RUNTMON text is what vvp printed
    before. The parsers of role= (research/tools/rtz/run2.py, ouredge/item65_read.py) see the same lines.
  - A real escape (\n, \t, a trailing backslash) no longer prints a control character or breaks the literal.
- **Test: PASS.** The same route, abc9 xorshift u8 s3 (row 340, tc/m14), ran on the desktop twice under smoke.sh.
  - **xs340, unpatched:** vvp on every draw (GENSIM-REFUSED). Draw sims took 3716 s / 3081 s; g_flip took 3916 s. The
    row hit its 12000 s limit inside the g_all1 control: TIMEOUT, as on the farm.
  - **xs340f, rmon_noesc + dsp_noload_arc** (np_s11b's body): gensim on every draw (sim=gensim@5384c269/faithful).
    Draw sims took 304 s / 255 s; the controls stopped at their first failing batch.
    - The row passed in 3878 s on 2 cores: status=PASS, clean=CLEAN, so_slow / so_fast CLEAN, verdict_smax and
      verdict_meas PASS_19/19, kwin ok.
  - **Outputs equal wherever both simulators ran.** Every RUNTMON / RUNTCLS / RUNTSUM / BENCHRES line agrees.
    - g_flip: 61 lines, through batch 5's failure, odata=77b0567e mism_st=2 under both.
    - g_all1: 102 lines, through batch 0's hang (completed=0 of 2 under both).
    - gensim stops a control at its first failing batch (+STOPEXP); the vvp fallback ran on.
  - **The labels:** 3 of the monitor's 546 labels carried a backslash (umux10's sel[0..2], role=\$abc\$95882\$lut\uj0.b ...).
    - vvp printed them in batches 2-4 as role=\$abc\$95882\$lutuj0.b ...
    - All 3 printed texts equal the fixed monitor's nm[] strings exactly. The fix prints what vvp printed.
