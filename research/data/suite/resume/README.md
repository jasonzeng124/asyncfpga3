# research/data/suite/resume: returned loop states of finished suite campaigns, archived

Owner, PROGRAM 2026-12-22 23:16 UTC item 1: scratch reached 93 % of its 1.0M-file limit, and every checkout (ours, each
helper's, each farm task's) paid for these ~8.5K files. Every campaign here had finished (status done on claude/cluster),
so each folder became one archive (tar --sort=name --mtime=@0, xz). The file count of each archive equals `git ls-files`
of its folder before archiving.

| archive | files |
| --- | --- |
| conv1.tar.xz | 160 |
| divres1.tar.xz | 113 |
| finseeds1.tar.xz | 1118 |
| norw1.tar.xz | 511 |
| norw1s.tar.xz | 907 |
| split1.tar.xz | 1129 |
| suite10b.tar.xz | 1038 |
| suite10c.tar.xz | 517 |
| suite6.tar.xz | 880 |
| suite9.tar.xz | 1694 |
| suite9r3.tar.xz | 470 |

To use one again (for example, research/data/suite/steerrunt/s6_route.sh reads resume/suite6/K_S/sizes_final.vh):
`tar -xJf research/data/suite/resume/suite6.tar.xz -C research/data/suite/resume/`. Do not commit the extracted folder.
research/tools/suite/collect_resume.sh still writes a new campaign's states into resume/REQ/; archive it the same way
once the campaign is done.
