#!/usr/bin/env python3
"""mk_hits.py HITS_BASE OUT -- the hit table (keep/ack_hits.tsv).  HITS_BASE: kernel seed commit dir P chain_ps
chain_el size_shipped D_ps binding_row (from the farm: cyc_0.txt, lines_0_*.txt).  Cut sizes: MEAS = this helper's rule
reruns (evidence/), others cited or estimated, as the source column says."""
import sys
M = {  # (kernel, seed): (cut_all, cut_divack_only, next_row, launch_src, source)
 ("prime","1"): ("55", "n/m (formal A105 on its patched r2: 424, A'j)", "E ucond_br12 from ulink_n36__1 (sel 13135 ps)",
                 "forced cut fires at n46 only (r1)", "MEAS 0.31 only, round 1 of the shipped build (not the shipped round); formal A105 patched r2: 50"),
 ("prime","2"): ("52", "434 (A'j ucmpi4)", "E ucond_br15 from ulink_n36__1 (sel 13428 ps)",
                 "forced cut fires at n46 only", "MEAS shipped route rebuilt (sdf cf3777d2 = spec), merged 0.20/0.31: cut 48/52, div 381/434"),
 ("prime","3"): ("49", "433 (A'j ucmpi4)", "E ucond_br12 from ulink_n36__1 (sel 12994 ps; ctl: from ulink_n46, sel 110926 ps)",
                 "forced cut fires at n46 only", "MEAS shipped route rebuilt (sdf 23c64706 = spec), merged 0.20/0.31: cut 44/49, div 381/433"),
 ("prime","4"): ("~50 (est.)", "~410 (est.; s2/s3 div keep 84 % of the line)", "E from ulink_n36__1 (est.)", "inferred (netlist at 2282b7de9: same (M) site)", "not measured"),
 ("if_loop_3","1"): ("n/m", "6 (divack's patched flow, re-routed, rounds 2-3)", "A'm umux3 via the ~2 ns path",
                     "divack poscheck: cut at n30 -> udivsi0.uhold$LUT5", "divack README section 5; formal A103 path 1900 ps"),
 ("if_loop_3","2"): ("~5 (est.)", "~5 (est.)", "A'm umux3 (est.)", "inferred (same netlist as s1/s3)", "not measured; formal A103 path 1966 ps"),
 ("if_loop_3","3"): ("5", "5", "A'm umux3 from ulink_n30 with the ack cut: data 2130 ps at 0.31 (ctl 118248), 26 ps left",
                     "forced cut fires at n30 only", "MEAS shipped route rebuilt (sdf e3332f1c = spec), both corners 5/5, both arms"),
 ("if_loop_3","4"): ("~5 (est.)", "~5 (est.)", "A'm umux3 (est.)", "inferred (netlist at 2282b7de9: same (M) site)", "not measured; formal A103 path 2222 ps"),
}
hdr = ["kernel","seed","build_commit","line","binding_row_shipped(0.31)","launch","launch_evidence","crossed_unit",
       "same_cell_as_divack_uhold","size_shipped_el","D_ps","size_if_cut_all_walks_el(divack+aj_cut)",
       "size_if_cut_divack_only_el(E/A'/A'm)","next_binding_row_after_cut","cut_source","on_critical_cycle",
       "line_chain_on_cycle_ps","P_ps","share_of_P","P_if_only_this_line_cut_ps(shipped cycle only; another cycle may bind)"]
out = ["\t".join(hdr)]
for l in open(sys.argv[1]):
    k, s, c, d, P, ch, el, sz, D, row = l.rstrip("\n").split("\t")
    a, dv, nxt, ls, src = M[(k, s)]
    P, ch, el = int(P), int(ch), int(el)
    pr = k == "prime"
    n = int(a.lstrip("~").split()[0]) if a[0] in "~0123456789" else int(dv.split()[0])
    edges = 1 if pr else 2
    pnew = P - ch + n * edges * ch / el
    out.append("\t".join([k, s, c, "BD_SZ_BRIDGE_I_UDUT_" + ("UCMPI4" if pr else "UMUX3"), row,
        "ulink_n46" if pr else "ulink_n30", ls,
        ("udivui0" if pr else "udivsi0") + ".uhold (LUT2 joined|z_ack, the divider's enable-chain hold)", "yes",
        sz, D, a, dv, nxt, src, "y" if pr else "y (both edges, %d el)" % el, str(ch), str(P), "%.3f" % (ch / P), "%d" % pnew]))
open(sys.argv[2], "w").write("\n".join(out) + "\n")
