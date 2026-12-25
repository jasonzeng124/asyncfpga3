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
- **Test (in progress):** the same row with the patch, gensim instead of vvp. Every RUNTMON / BENCHRES line and the
  verdicts are compared with the vvp row (xs340).
