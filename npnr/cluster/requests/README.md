Farm requests of the npnr bot: one `NAME.sh` per request, with a `#CLUSTER` line in its first five lines. The runner
picks them up from branch claude/npnr and runs each once as `np_NAME`; results land on branch claude/cluster under
`results/np_NAME/`. See research/cluster/README.md for the format and the limits.
