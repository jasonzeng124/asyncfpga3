## Q-IX1 (helper ixrow, 2026-12-23): is row Ix's forward-request walk a lower bound? (for research/ONCALL/formal.md)

Row Ix (research/tools/corner_audit.py rule_i_cross; research/data/signoff/README.md item 6) times rule I at a link
w whose latch data comes combinationally from upstream link latches (controller u), while u's request reaches w only
through C-elements (a fused cell's join, a steer's join, a fork's acknowledge C) and delay lines:

    close(w)  >=  rise(u+ -> w+)  +  ack(w+ -> u-)  +  fall(u- -> w-)  +  w's enable arc,     data <= longest walk u -> u's latch -> w's D

Each leg is a shortest walk through storage nodes, each node firing at its FIRST reached input (a C-element's output
can only be later). As shipped, every leg uses every arc after the first storage node (early_any) and may cross any
node. On sqrtsub s1 (fofall_a1 task 106's flow, a real route, band 0.31; walks dumped in the helper's
keep/data/r4_n73_dump_0.31.txt) the rise leg u+ -> w+ (u = ulink_n10, w = ulink_n73_folink) then:
  - reaches w through the GATE TAP of the fused cell's bd_delay_gated line (g[i] = g[i-1] AND gate, gate = the join's
    output) into its last element: the whole 37-element matched delay is skipped (2162 ps instead of 12572 ps);
  - with polarity-consistent tables alone (no FASTFALL taps on a rise), it still leaves the handshake (6201 ps): u's
    uack (a FASTRISE tap into the upstream link's INVERTING c_next) -> other links' controllers -> a fork's ack C ->
    ulink_n77_folink's controller -> its LATCH -> w's controller through a steer's select.
  The same gate-tap skip is behind every Ix row of the helper's sample (sqrtsub, usqrt, ipow fused cells; digitsum's
  divider udivui0: 389-element gated line, rise 3941 ps instead of 113258 ps).
The proposed patch (keep/ixrow.patch) takes the rise leg over Timing.early (every arc but the FASTFALL side taps) and
the fall leg over Timing.early_fall (every arc but the FASTRISE taps) at every node, and crosses no other link
controller (a controller that enables a latch) and no latch; where no such walk reaches w it falls back to the
polarity tables through every node (never to a skipped stage). The acknowledge leg is unchanged (every arc, every node).
Every Ix margin can only grow under the patch (each change removes arcs or nodes from a min).

The argument the patch rests on:
 (a) every element on the FORWARD request path between two link controllers is non-inverting and monotone in the
     request: C-element joins (all inputs), steer C-elements (request AND select-valid), merges (OR / arbiter grant),
     forks (wires), LUT1 buffers, delay lines. So the events that make w rise after u rose are all rises, and the
     events that make w fall after u fell are all falls.
 (b) a FASTFALL tap cannot carry a rise: its element is prev AND tap, and prev is low when the next rise starts
     (bd_delay_gated: the gate's own low forces every element low during return-to-zero; a bd_delay FASTFALL line:
     rule F checks the flush). Symmetrically a FASTRISE tap (a Muller link's uack) cannot carry a fall.
 (c) the chain u+ -> w+ -> u- -> w- is ordered by the protocol: u's fall waits for w's rise (u's c_next is the fork's
     acknowledge C over every fork output, w's among them); w's fall waits for u's fall (the join C-element falls only
     when every input has fallen).
 (d) when u's latch feeds w's latch D with no latch between them, no other link stage is on the request between u and
     w: bdc's channels carry request and data together through one link per stage, so a stage between them would
     latch the data. A latch output is data, never a request. So the binding chain of (a) avoids every node the walk
     skips, and a min over any set of walks that contains it is a lower bound (spurious walks only lower the min).
The ack leg keeps every arc because it ends on the inverting input of u's C-element (c_next) and, in other structures,
could cross one before it arrives.

QUESTION: are (a)-(d) enough for the patched rise and fall legs to be lower bounds in EVERY structure bdc emits
between two link controllers with combinational data between their latches? In particular:
 1. Can any bdc cell put an inverting element on a forward request path (so that w rises because something FELL), e.g.
    a bd_link_dc stage's b / a nodes, an arbiter, a decoupled controller, an exit / merge cell?
 2. (d): can bdc emit a link controller that enables a latch ON the request between two stages whose data bypasses its
    latch (a stage that latches other bits only, a multi-stage "many" link whose middle stage the data skips, a token /
    oplink of the memory flow)? If so, and a longer walk around it exists, the patched leg overestimates: unsound there.
    (Where no walk around it exists the patch falls back to every node: safe.)
 3. A merge on the request path: w can rise on ANOTHER branch's token. Rule I then compares u's data with a close that
    did not wait for u. Is that a hole in rule I itself (shipped and patched alike), or does the data mux exclude u's
    data in that handshake by construction?
 4. Is "every node fires at its first input" still the right lower bound when the walk crosses the SAME C-element twice
    (a loop through the join)? (Shipped and patched alike.)
