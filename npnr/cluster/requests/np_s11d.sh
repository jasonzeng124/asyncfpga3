#!/bin/bash
#CLUSTER array=1-16 cores=4 mem=64G time=600
# synth11/PREDICTION.md:75-76, selection frozen at 14f40924bda. Only the 11 close forms, seeds 5-8,
# both base and abc9. Predict ~0.98x overall again: the five fixed forms include the largest gains and loss.
# One four-task group per seed. Two rows at a time, ~2 cores each, as in np_s11c. Prior peaks (MiB):
# horner 51840 + gather 5630, two countloop 49050, two digitdiv 27486. Keep the two horner arms apart.
# The lighter rows follow countloop and digitdiv. 22994 s longest prior row; allow 600 minutes as in c.
# Same checked tree as c plus the missing 37 v34 task entries (seven seed-5 entries already exist).
# Score: python3 npnr/data/s11ab/collect_s11.py --extend-s11c results/np_np_s11d
source npnr/cluster/requests/np_s11c.sh || exit 1
S11_PACK=npnr/data/s11ab/pack_s11d.tsv
main np_s11d seed58.patch:a81ef7bc732313dde04ff6937f2f6944
