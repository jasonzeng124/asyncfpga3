#!/usr/bin/env python3
"""assemble_readme.py OUT -- helper benchfall: README.md from the hand-written parts (/tmp/bot/tmp/bf/README.*.md) and the
generated tables (an/*.md); @@KEY@@ placeholders from README.subst (KEY<TAB>text lines; text may use \\n)."""
import subprocess, sys
B = "/tmp/bot/tmp/bf/"
sub = {}
for l in open(B + "README.subst"):
    if "\t" in l and not l.startswith("#"):
        k, v = l.rstrip("\n").split("\t", 1)
        sub[k] = v.replace("\\n", "\n")
sub["PERINPUT"] = open(B + "an/perinput.md").read().strip()
parts = [open(B + "README.head.md").read(), "\n## Results\n\n" + open(B + "an/tables.md").read(),
         "\n### Provenance of every route (rebuilt = the farm's route; base GLS = the farm's kwin)\n\n" + open(B + "an/provenance.md").read(),
         "\n" + open(B + "README.mid.md").read(),
         "\n" + open(B + "an/headline.md").read(),
         "\n" + open(B + "README.tool.md").read(), "\n" + open(B + "README.notshown.md").read(), "\n" + open(B + "README.files.md").read()]
s = "".join(parts)
for k, v in sub.items():
    s = s.replace("@@%s@@" % k, v)
left = sorted(set(x for x in s.split("@@")[1::2] if x.isupper() and len(x) < 20))
if left:
    sys.stderr.write("unfilled: %s\n" % left)
open(sys.argv[1], "w").write(s)
print("wrote %s (%d lines)" % (sys.argv[1], s.count("\n")))
