# The sizing algorithm (corner_audit.main) -- constraints -> sensitivities -> proposal -> verify -> outputs

Code: research/tools/corner_audit.py (CA) main (CA:1256-1790), worker (CA:223-397), chain_geometry (CA:1020-1080),
HEAD e1a3615e58. Flow config (CONVENTIONS.md): CA_SIZERULE=1 (so --band given, --shrink-selects implied: no select
protection), CA_SIZERULE_MLO / CA_SIZERULE_FLOOR unset, CA_TRIM unset in the sizer's rounds (TRIM branches given
below for the trim phase / knife-edge rule), CA_JOINAWARE=1, CA_PAD_STALL_PS=10, CA_PAD_SLOPE unset, --slack 0,
--floor 1, --max-iter 30, --a-frac 0.03, --a-min 50, --guard-lo 0.90, --guard-hi 1.10, no --all-lines, no --no-size.

## S.1 One "run" = the audits on the corner SDF with some line arcs scaled (worker, CA:223-397)

> TARGET (60.2 c, 60.3): J rows below 0 gate (fix "unfixable", not sized); arcs take MIN / MAX by side per corner instead of one band weight.
run(scale, entry=None) := tighten.main, skew.main (VERBOSE), arb_fork.main, then A' and A'j (40/41), on the corner SDF
`soak.sdf` (05_round.md: corner_sdf) where, at parse time (CA:279-290), for every chain base b in `scale` with
factor f: for every pin src of an element of b that has out-arcs (link_srcs: the parse's key order), every arc
(dst, w) of src with link_base(inst(dst)) == b (the element's own LUT arc or the hop into the next element) becomes
  w' = int(round(w * f))      (double product; round() = round-half-to-even; int() of an integral double)
All other arcs are unchanged. link_base(i) = RE_LINK ^(?P<base>.+)\.chain\.g\[(?P<i>\d+)\]\.u$ group base, else none.
Guards in every run: tighten.req_guard = g(t) = max(int(0.03 t), 50) (40_ruleA.md); skew / arb_fork GUARD_LO 0.90,
GUARD_HI 1.10. Rule J's log in forked runs is the base run's (it reads the unscaled corner SDF only) (CA:350-352).
entry (TRIM verify only): {base: [k, e]} re-cuts false arcs as if the line's entry moved from g[e] to g[k] (CA:240-262).
The run returns constraints = parse_logs(...) (40_ruleA.md A.1 for the "A" rows; 20/30 for the others) plus the A' /
A'm / A'j rows: {key: {rule, margin (int), text, knob}} in insertion order (tighten rows in log order, F rows, E rows,
J rows, then A' rows (with tighten's A row re-labelled rule "a"), then A'j rows). A duplicate key gets " #2", " #3".
SIZED_RULES = {A, E, F, H, I, K, L, B, C} (D is a screen, J has no line, a / j / A'... "a" rows are reported only).

## S.2 Base run and line geometry
base = run({}) with chains = chain_geometry (CA:1020-1080): per chain base b of find_chains(parse of soak.sdf):
  lut[inst][pin] = min arc weight from an input pin of a link element to an output pin of the same element;
  entry[b] = max i with element g[i] of b having INIT "1100" and X_ORIG_TYPE "LUT2" in the routed JSON (0 if none):
  a trimmed line starts at its entry; links = elements[entry:];
  rise-path delay: arr_0 = min over (p, la) in lut[g0], (s, w) in back(p), s not an element of b and not const, of la;
  arr_i = min over (p, la) in lut[g_i], (s, w) in back(p) with inst(s) == g_{i-1} of arr_{i-1} + w + la;
  step_i = min of (w + la) over the same pairs (i >= 1). Missing -> D None, steps [].
  geo[b] = {n = len(links), D = arr_last (int), steps (ints), luts = sorted all LUT arcs of the links}.
  (TRIM: geo[b]["trim"] = _trim_entries(...) when |trim.D[e] - D| <= 1: {N, e, a[k], D[k]}, CA:1095-1160.)
cons = base constraints. sizes, order = the `define NAME VALUE` lines of the route's sizes.vh (regex
`define\s+(\S+)\s+(\d+)), in file order.
last_stage[p] = max k over routed cells named ^(.*?)\.many\.stage\[(\d+)\]\.u\. ; knob_of_base(b) (CA:1199-1226:
  _uport. folding, .udly_s -> _short, .udly, .uack (incl. pipe stages), many.stage[k].u.rdly -> the pipe if k is its
  last stage else pipe + ".sdelay", (.one.u).rdly) ; macro(path) = "BD_SZ_" + upper(path with every
  [^A-Za-z0-9] -> "_"). lines[macro(knob_of_base(b))] += [b] FOR b IN geo ORDER, knob_path[mac] = that knob.
ORDER HAZARD (reaches PROPOSALS): geo's order is find_chains' base order = first appearance of each base while
iterating a Python SET of pin names (T.find_chains, T:1078-1088). `lines` inherits it; so do sized_lines, the greedy
shrink's order among lines of EQUAL d_of, pad_target's and verify's max() ties, and lines.tsv's row order among equal
D. PYTHONHASHSEED=1 pins it (auto_size.sh says so). A byte-exact port must reproduce CPython 3.12's set iteration
order for that set (siphash13 keyed from seed 1, the set's open addressing, probing and resize history, given the
insertion order: set(edges keys) then each arc list's dsts) -- or the reference is changed to a sorted order first
(a flow change: A/B).
MEASURED (controls.txt): PYTHONHASHSEED=2 vs 1 on usqrt_s1_x2_r1 and fibcall_r1, both bands: OUTCOME SAME. The same
sizes, negatives and margins; only lines.tsv row order and one A'j row's printed tie path differ. Two rounds only.
Per-link costs: c_lo = min of all steps of all chains (None if none); lut_lo = min of all luts (0 if none);
means[b] = sum(steps)/len(steps) (double) for chains with steps.
d_of(mac) = max over b in lines[mac] of (D or 0).
d_new(b, m) (n, D = geo[b], D None -> 0): m == n -> D; TRIM with geo[b].trim and m >= 1 -> k = max(0, N - m),
  tr.a[k] + tr.D[k] - tr.a[tr.e] (may be < 0); m > n -> D + (m - n) * c_lo; m == 0 -> 0; else (SIZERULE)
  c_own = means.get(b, D / n if n else D); max(0, D - (n - m) * c_own)  (a DOUBLE from here on).
delta(mac, m) = max over b of (D_b - d_new(b, m)) if m <= sizes[mac] else min over b.

## S.3 Which lines, and their sensitivities (CA:1395-1438)
sized_lines = [mac in lines order : mac in sizes, sizes[mac] > 0, mac startswith MPFX = macro(--prefix) =
  "BD_SZ_BRIDGE_I_UDUT_", (TRIM: every chain of mac has a trim)].
measured_lines = [mac in lines : mac in sizes and sizes[mac] > 0]; sens_macs = sorted(measured_lines).
For mac in sens_macs: r = run(scale = {b: 0.0 for b in lines[mac]}); sens[mac] = {k: inf if k not in r's
constraints, else c.margin - r.margin when that difference is > 2, for k in cons order}.
COST: one full run per measured line (232 on horner x8, 151 on lfsrfind x8). ca_fast makes each a fork that
recomputes only what reads the zeroed line's pins. A port: per line, update only the cones its pins reach.
slope(mac, k) = max(nominal(rule_k), sens/D if D and sens != inf else 0), nominal = 0.90 (guard_lo) for rule E else 1.0.
drop(mac, k, m) = 0 if delta <= 0; TRIM: slope * delta; else min(slope * delta, sens[mac][k]).

## S.4 The proposal (CA:1440-1560)
kernel_con(k) := k.split()[1] startswith "bridge_i.udut." ; sized = [k in cons order : rule in SIZED_RULES, kernel_con].
prop = copy(sizes); why = {}.
pad_target(k, p): cand = [mac in sized_lines : k in sens[mac], not (TRIM and p[mac] >= trim_cap[mac]), mac not in
  stalled_on[k]]; if cons[k].knob: the FIRST cand with knob_path == knob or endswith "." + knob; else
  max(cand, key=(slope(mac, k), sens[mac][k])) (first max wins; None if empty).
credit(k, mac, n0, m) = gk * (m - n0) * c_lo (TRIM: gk * min over b of (d_new(b, m) - d_new(b, n0))),
  gk = nominal(rule_k) if sens == inf else (min(nominal, sens / d_of(mac)) if d_of(mac) else 0).
fix_negative(p, cur): gain = Counter(); for k in sorted(cur, key=cur[k]) (stable: ties in cur's order):
  need = slack - (cur[k] + gain[k]); need <= 0 -> next; mac = pad_target(k, p); None -> why["_unfixable"] += [k];
  m = n0 = p[mac]; while credit(k, mac, n0, m) < need and m < (trim_cap if TRIM else n0 + 200): m += 1;
  if m > n0: last_pad[k] = (mac, n0, cur[k]); p[mac] = m; padded[mac] = True; raised_from.setdefault(mac, n0);
    for k2 in sens[mac] (sens order): gain[k2] += credit(k2, mac, n0, m); why[mac] = (why[mac] + "; " if it starts
    with "PAD" / "verify" else "") + "PAD %d->%d for %s (%+d ps)" % (n0, m, k, -need)   [%+d of a double: int()
    truncation toward 0]; changed = True.  -> (changed, gain)
Step 1: _, gained = fix_negative(prop, {k: cons[k].margin for k in sized if margin < 0}).
Step 2 (greedy shrink): budget = {k: margin_k - 0 + gained[k] for k in sized}; for mac in sorted(sized_lines,
  key=-d_of(mac)) (STABLE: ties keep lines order -- the hazard above): skip padded; on = [k in sens[mac] order with k
  in budget]; empty on: if "A'j " + knob_path[mac] in cons with rule "A" and prop[mac] > 1 -> prop[mac] = 1, why "A'j:
  on no measured constraint ... floor 1"; else why "on no measured constraint: kept"; next.
  best = n = prop[mac]; for m = n-1 down to 1: if all(drop(mac, k, m) <= budget[k] for k in on): best = m else break;
  for k in on: budget[k] -= drop(mac, k, best); prop[mac] = best; bind = min(on, key=budget) (first min);
  why = "floor 1" if best == 1 else "bound by %s (%d ps left)" % (bind, budget[bind])  [%d: truncation].
Step 3 (verify, CA:1615-1650): for it in 0..29: (bad, ver) = verify(prop); stop if bad empty.
  verify(p): scale[b] = d_new(b, p[mac]) / D_b (1.0 if D_b == 0) for every b of every mac in sized_lines with
  p[mac] != sizes[mac] (TRIM: entry[b] = [max(0, N - p[mac]), e] instead); ver = run(scale, entry);
  bad = {k: margin in ver's constraint order : rule in SIZED_RULES, kernel_con, margin < 0}.
  PAD_STALL (10): for k in bad with k in last_pad and bad[k] < last_pad[k].margin + 10: (mac, n_before, m_before) =
    last_pad.pop(k); stalled_on[k] += {mac}; why[mac] += "; STALL: %d->%d bought %+d ps on %s, undone"; prop[mac] =
    n_before; changed.
  for k in bad (order): kk = k if k in cons else None; shr = [mac in sized_lines : prop[mac] < sizes[mac], kk and kk in
    sens[mac]]; if shr: mac = max(shr, key=drop(m, kk, prop[m])) (first max); raised_from.setdefault(mac, prop[mac]);
    prop[mac] += 1; why += "; verify: +1 for k"; elif kk: pad_need[kk] = margin; else why["_new"] += [k].
  if pad_need: changed |= fix_negative(prop, pad_need).changed. Stop if not changed.
Step 4 (trim what was raised, only if bad is empty): for mac in sorted(raised_from, key=-(prop[mac] -
  raised_from[mac])) (stable; raised_from in insertion order): lo, hi = raised_from[mac], prop[mac]; while hi - lo > 1:
  mid = (lo + hi) // 2; trial = prop with mac = mid; (b2, v2) = verify(trial); b2 non-empty -> lo = mid else (hi, ver)
  = (mid, v2). If hi != prop[mac]: why += "; trimmed %d->%d by verify"; prop[mac] = hi.
  Then (bad, ver) = verify(prop) once more. nver counts every verify call.
COST: verify = one full run with every changed line scaled (~6x a sensitivity run); 2 per call typically (the last is
a repeat of the one before when nothing was raised: 120 of 193 local verify.txt files say "iterations 2").

## S.5 Outputs (CA:1655-1790), all in OUT = --out

> TARGET (60.2): negative_sized.tsv also carries J rows below 0, audit-did-not-run rows, race and gap rows (formats OPEN).
- tighten.log, skew.log, arb_fork.log: the BASE run's logs verbatim.
- verify.txt: header line ("verify: corner SDF, every changed line's chain arcs scaled to its predicted delay"), then
  "iterations %d, sized constraints below slack %d after the last" % (nver, len(bad)), blank, then one row per
  constraint of the LAST verify run sorted by margin (stable: ver order): "%-8s %-70s %+6d" % (rule, key[:70], margin),
  blank, then that run's tighten log + "\n" + skew log.
- negative_sized.tsv: "rule\tmargin\tkey\tfix" then, for k in cons sorted by margin (stable), sized-rule kernel
  constraints with margin < 0: "%s\t%d\t%s\t%s" % (rule, margin, key, "unfixable" if k in why["_unfixable"] else "line").
- report.txt: header lines (corner_audit ROUTE, the corner_sdf log, nextpnr stamp, guards, rule A const line, audits
  exit codes, per-link costs "c_lo %s ps ... lut_lo %d ps; chain mean steps %s-%s ps" with int(min/max means), the
  sizing-rule / knob lines, warnings), "NEGATIVE at this corner (%d; ...)" + rows "  %-5s %+6d  %s", "every constraint,
  worst first ..." + per constraint "  %-2s %+6d  %s" and "depends on: " + ", ".join("%s(-%s)" % (mac minus "BD_SZ_",
  "all" if inf else sens)) over sorted(sens) -- sens values are ints (margin differences) --, then "gaps the audits
  report" (base tighten log lines containing "not audited", skew log lines with "not checked" / "no knob").
- lines.tsv: "macro\tsize\tproposed\tD_ps\tD_new_ps\tc_rm_ps\tconstraints\twhy", rows for mac in sorted(lines,
  key = -d_of(mac) if mac in sizes else 0) (stable) with mac in sizes: "%s\t%d\t%d\t%d\t%d\t%d\t%d\t%s" % (mac,
  sizes, prop, d_of, max over b of d_new(b, prop) if sizes else 0 [%d: truncation of the double], c_rm = max over b of
  max(steps) (0), len(sens[mac]), why (or "harness line: measured, kept" for unsized lines, "" when size 0)).
- sizes.vh: header "// corner_audit.py %s: per-line proposal at corner %s, guards lo %.3f hi %.3f, rule-A guard
  max(%.3f*t, %d), slack %d, floor %d; c_lo %s ps. ONE route: ..." + "// CA_SIZERULE=1 (...): c_mlo %s ps, floor file
  none", then for mac in sizes.vh order: "`define %s %d" + ("   // was %d" if changed).
- stdout: report header lines, "negative at this corner: %d" + rows (text[:150]) + "depends on:", "proposal: %d
  line(s) changed, kernel links %d -> %d; verify: %d sized constraint(s) below slack", per changed line "  %-40s %3d
  -> %3d   %s", "STILL SHORT" rows, "wrote OUT/{...}".
The round then merges the two bands (05_round.md: merge_rules.py, per line the LARGEST proposal).
