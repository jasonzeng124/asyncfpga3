# Audit Lean project with Mathlib (cluster, persistent under $HOME/audit-mathlib)

- mathlib4 cloned at formal's lake-manifest rev 56a005855e (2026-10-13; lean-toolchain v4.35.0; its manifest's
  dependency revs equal formal's). Project: $HOME/audit-mathlib/proj (lakefile.toml requires mathlib by path).
- PROVENANCE CAVEAT: `lake update` ran mathlib's post-update hook, which unpacked 9030 prebuilt Mathlib oleans from the
  shared ~/.cache/mathlib (Mathlib's own CI cache, fetched there by another session on 2026-11-15). Formal's own modules
  are compiled here from formal's sources; Mathlib's are not rebuilt (yet). Mitigation per result: #print axioms
  (standard three only) and, where feasible, a leanchecker replay. A from-source Mathlib rebuild is a to-do.
- Formal sources are copied in from a formal worktree / `git show origin/claude/formal:...` at audit time (md5 recorded).
