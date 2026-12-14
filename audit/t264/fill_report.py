#!/usr/bin/env python3
# fill /tmp/bot/t264_section.md's placeholders from /tmp/bot/t264_fill.json and replace the T264 section in REPORT.md
import json, re
s = open('/tmp/bot/t264_section.md').read()
fill = json.load(open('/tmp/bot/t264_fill.json'))
for k, v in fill.items():
    s = s.replace("[" + k + "]", v)
left = sorted(set(re.findall(r"\[[A-Z_0-9]{4,}\]", s)))
assert not left, left
p = '/tmp/bot/repo/audit/REPORT.md'; r = open(p).read()
a = r.index("## ON CALL 2026-12-13 (2)"); b = r.index("## ON CALL 2026-12-13, follow-up")
open(p, 'w').write(r[:a] + s.rstrip() + "\n\n" + r[b:])
print("ok", len(s.splitlines()))
