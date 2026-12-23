#!/usr/bin/env python3
# pinedit.py PIN38_SH DYN38 GEN -- gen_annot_repin.patch's edit of research/tools/dyn38c/pin38.sh: the pin moves to the
# tree with gen_annot.patch (gls38.sh's annotation gate = annot_gate.py, added to the generator's files)
import sys
p, dyn, gen = sys.argv[1:4]
s = open(p).read()
old = "# rows of one pin only (OUT/sweep/sim.txt names the commit), so no search resumes across a re-pin.\n"
new = old + ("# Re-pinned 2026-12-22 (helper gen_annot, gen_annot_repin.patch) to the annotation gate on the generator\n"
             "# (gen_annot.patch): gls38.sh's SDF annotation gate is research/data/speed/gen/annot_gate.py, no iverilog / vvp\n"
             "# left in the bodies' path; annot_gate.py joins PIN38_FILES. research/tools/dyn38 2744ccba93 -> %s, generator\n"
             "# c30c6bdca5ebe829 -> %s (it also takes gen_vcd.patch's gen_sim.py / rt.c, held before it); cells/gls unchanged.\n"
             % (dyn[:10], gen))
assert s.count(old) == 1; s = s.replace(old, new)
old = "PIN38_DYN38=2744ccba9308f639b55294c627a6ec4d2a76839a   # research/tools/dyn38 (gensim_switch.patch: gls38 / sweep38 / edge38 / run38)"
new = "PIN38_DYN38=%s   # research/tools/dyn38 (gensim_switch.patch + gen_annot.patch's gls38.sh)" % dyn
assert s.count(old) == 1; s = s.replace(old, new)
old = "PIN38_GEN=c30c6bdca5ebe829                             # pin38_gen: the generator's 7 files + gensim.sh (gcc -O1)"
new = "PIN38_GEN=%s                             # pin38_gen: the generator's 7 files + gensim.sh (gcc -O1) + annot_gate.py" % gen
assert s.count(old) == 1; s = s.replace(old, new)
old = 'research/tools/eventgraph/gensim.sh"\n'
new = 'research/tools/eventgraph/gensim.sh research/data/speed/gen/annot_gate.py"\n'
assert s.count(old) == 1; s = s.replace(old, new)
open(p + ".tmp", "w").write(s)
