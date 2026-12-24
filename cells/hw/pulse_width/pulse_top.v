// ---------------------------------------------------------------------------
// pulse_top.v -- which pulses does the fabric pass?  The narrowest pulse that
// gets through a routed interconnect path, a LUT chain and a CARRY4 chain, as
// a function of path delay, with every pulse width measured on the board.
//
// WHY.  research/data/speed/vvp/README.md ("Candidates", "What follows" 3):
// the flow's GLS models every routed wire as a TRANSPORT delay (prims.v ICBUF
// under -DGLS_TRANSPORT_IC) and every LUT / CARRY4 pin as a transport arc
// (GLS_FID), so any pulse, however narrow, passes; the only pulse filter in
// the model is the slice flop's assumed clock minimum pulse width (TMPW 70 ps
// +- 20, fid SLICE_FFX, an ASSUMPTION).  On the x8 add chains this makes ~30 ps
// pulse trains that are > 98 % of the simulation time.  The INERTIAL wire
// (ICBUF as a specify path: a pulse shorter than the wire's delay is dropped)
// is 15-60x faster but moves a Dynamatic edge.  Silicon is between the two.
// This design measures where.
//
// INSTRUMENT.  hw/ro_many_top.v's JTAG harness (BSCANE2 USER1, 48-bit DR, TAG
// 0xA5, constants at 8/9/10, slot sampler 12, echo 13, control word [3:0]
// addr, [4] run, [5] clear, [9:6] group; 8 slots = BUFG + 32-bit counter),
// with three control bits added above the group: [11:10] mode, [12] enable.
// Nothing oscillates until the host sets [12] (power-up: hold = 0, every
// ring parked, the launch ring stopped).
//
// ONE CELL (g, b), 16 groups x 8 slots = 128 cells; only the selected group
// is ever live (en = hold[12] & group == g):
//
//   M  = LUT4  en & (mode[1] ? L : ret)           the fork node
//   arm A: M -> kA LUT1 buffers -> G.I0           (a)
//   arm B: M -> kB LUT1 buffers -> G.I1           (b)
//   G  = LUT4  mode 0 RA: ~a    mode 1 RB: ~b     (ring through one arm)
//              mode 2 PULSE: a ^ b               (one pulse per launch edge)
//              mode 3 NEG:   0                   (no pulse; arms still toggle)
//   G.O -> 6 LUT1 buffers -> ret                  (ring return, mode 0 / 1)
//   G.O -> DUT -> T-FF clock                      (the path under test)
//   T-FF: FDRE, D = ~Q.  Each pulse that arrives toggles it.
//
// PULSE WIDTH IS MEASURED, NOT MODELLED.  In mode RA the cell is a ring
// M -> arm A -> G(I0) -> return -> M; in RB the same ring through arm B and
// G(I1).  Everything outside the arms (M, the return chain, the slot tap) is
// common, so  (P_RB - P_RA) / 2 = [d(arm B) + d(G I1->O)] - [d(arm A) +
// d(G I0->O)], the mean over rise and fall of exactly the skew that sets the
// pulse G emits in mode PULSE: on each launch edge a arrives, then b, and
// G = a ^ b is high between.  The same pins, the same PIPs, the same arcs.
// XOR gives one pulse on the launch's rising edge and one on its falling
// edge; their mean width is the ring's number (a rise / fall asymmetry
// shows as a fraction of 0.5: one of the two pulses passing).
//
// DUT KINDS, KIND[(g + b) % 8] (each kind once per group and once per slot):
//   0 W    G.O -> T-FF.C directly             the floor: G + one wire + flop
//   1 L1   G.O -> 1 LUT1 -> T-FF.C
//   2 L2   G.O -> 2 LUT1 -> T-FF.C
//   3 L8   G.O -> 8 LUT1 -> T-FF.C
//   4 C4   G.O -> LUT1 -> CARRY4 S0 -> CO3 -> 3 x (CIN -> CO3) -> T-FF.C
//   5 C16  the same with 16 CARRY4 (uaddi16's chain is 4 per 16 bits; the
//          x8 body fuses 64)
//   6 RM   G pinned at SLICE_X2, T-FF pinned at SLICE_X22 (same row): a long
//          routed path with no logic on it
//   7 RF   G pinned at SLICE_X2, T-FF pinned at SLICE_X42, 50 rows away
// WIDTH CLASSES by group: (kA, kB) = ARMS[g]; (1,1) (2,2) (3,3) give a skew
// of a few tens of ps either way (routing alone), (1,2) (2,3) one LUT hop,
// (1,3) two, (1,5) four, (1,9) eight (the LONG control: ~3-4 ns, must pass
// everywhere).  No cell has kA = kB = 0: a = b would be one net on two pins
// (and invite yosys to merge them).
//
// COUNTING.  A second ring (16 LUT1 + NAND, ~15 ns, runs while hold[12]) is
// the launch clock lck through a BUFG.  In lck: ldiv (32 bits) counts while
// run; L = ldiv[6] (one launch edge every 64 lck cycles, ~1 us); each slot b
// samples the selected group's T-FF b through two flops and counts its
// toggles in pcnt[b].  Pulses launched = ldiv >> 6; fraction arrived =
// pcnt / (ldiv >> 6).  ldiv is also the timebase of every ring window (the
// launch ring runs in every mode; M ignores L in RA / RB), so a ring's period
// is P_launch * ldiv / count with no dependence on the host's wall clock.
// Readback: addr 0-7 = slot ring counts in mode RA / RB, pcnt in PULSE / NEG;
// 11 = ldiv; 14 = sampled T-FF nodes; poisoned (FFFFFFFF) while run, as
// ro_many.
// ---------------------------------------------------------------------------

`default_nettype none

module pulse_top (output wire led_red, output wire led_green);

    localparam integer B   = 8;
    localparam integer G   = 16;
    localparam integer K   = G * B;
    localparam integer W   = 48;
    localparam integer RET = 6;          // return-chain LUT1 buffers
    localparam integer LRO = 16;         // launch ring LUT1 buffers
    localparam integer DIVB = 6;         // L = ldiv[DIVB]
    localparam [7:0]   TAG = 8'hA5;

    function integer kind(input integer g, input integer b);
        kind = (g + b) % 8;
    endfunction
    function integer arm_a(input integer g);
        case (g)
            1, 4, 10: arm_a = 2;   7: arm_a = 3;   11: arm_a = 2;
            default:  arm_a = 1;
        endcase
    endfunction
    function integer arm_b(input integer g);
        case (g)
            0, 3, 6, 9, 12: arm_b = 1;
            1, 4, 10:       arm_b = 2;
            2, 5:           arm_b = 2;
            7, 11:          arm_b = 3;
            8, 13:          arm_b = 3;
            14:             arm_b = 5;
            default:        arm_b = 9;     // 15: LONG
        endcase
    endfunction

    // ---- BSCANE2 (USER1) -- as ro_many_top ---------------------------------
    wire bs_capture, bs_shift, bs_update, bs_sel;
    wire bs_tck_raw, bs_tdi;
    wire sr_tdo;

    (* keep *) BSCANE2 #(.JTAG_CHAIN(1)) bscan_i (
        .CAPTURE (bs_capture), .DRCK (), .RESET (), .RUNTEST (),
        .SEL (bs_sel), .SHIFT (bs_shift), .TCK (bs_tck_raw), .TDI (bs_tdi),
        .TMS (), .UPDATE (bs_update), .TDO (sr_tdo));

    wire tck;
    BUFG bufg_tck (.I(bs_tck_raw), .O(tck));

    reg  [12:0] hold = 13'b0;
    wire [3:0] hold_addr  = hold[3:0];
    wire       hold_run   = hold[4];
    wire       hold_clr   = hold[5];
    wire [3:0] hold_group = hold[9:6];
    wire [1:0] hold_mode  = hold[11:10];
    wire       hold_en    = hold[12];

    // ---- the launch ring and its domain ------------------------------------
    wire lz, lfb;
    (* keep *) LUT2 #(.INIT(4'h7)) l_inv (.I0(lz), .I1(hold_en), .O(lfb));
    (* keep *) wire [LRO:0] ls;
    assign ls[0] = lfb;
    genvar g, b, i;
    generate for (i = 0; i < LRO; i = i + 1) begin : lk
        (* keep *) LUT1 #(.INIT(2'h2)) u (.I0(ls[i]), .O(ls[i+1]));
    end endgenerate
    assign lz = ls[LRO];
    wire lck;
    BUFG bufg_l (.I(lfb), .O(lck));

    reg [1:0]  lrun = 2'b00;
    reg [1:0]  lclr = 2'b00;
    reg [31:0] ldiv = 32'h0;
    always @(posedge lck) begin
        lrun <= {lrun[0], hold_run};
        lclr <= {lclr[0], hold_clr};
        if (lclr[1])      ldiv <= 32'h0;
        else if (lrun[1]) ldiv <= ldiv + 32'h1;
    end
    wire launch = ldiv[DIVB];

    // ---- the cells -----------------------------------------------------------
    wire [K-1:0] cell_ret;
    wire [K-1:0] cell_tq;
    wire [G-1:0] grp_en;

    generate for (g = 0; g < G; g = g + 1) begin : grp
        assign grp_en[g] = hold_en & (hold_group == g[3:0]);
        wire en = grp_en[g];

        for (b = 0; b < B; b = b + 1) begin : c
            localparam integer KD = kind(g, b);
            localparam integer KA = arm_a(g);
            localparam integer KB = arm_b(g);
            wire m_o, g_o, ret, dut_o, tq, tq_n;

            // fork node: INIT index {mode1, en, ret, L}
            (* keep *) LUT4 #(.INIT(16'hA0C0)) um (
                .I0(launch), .I1(ret), .I2(en), .I3(hold_mode[1]), .O(m_o));

            (* keep *) wire [KA:0] sa;
            (* keep *) wire [KB:0] sb;
            assign sa[0] = m_o;
            assign sb[0] = m_o;
            for (i = 0; i < KA; i = i + 1) begin : aa
                (* keep *) LUT1 #(.INIT(2'h2)) u (.I0(sa[i]), .O(sa[i+1]));
            end
            for (i = 0; i < KB; i = i + 1) begin : ab
                (* keep *) LUT1 #(.INIT(2'h2)) u (.I0(sb[i]), .O(sb[i+1]));
            end

            // generator: INIT index {mode1, mode0, b, a}
            //   mode 0 ~a = 5, mode 1 ~b = 3, mode 2 a^b = 6, mode 3 0 = 0
            if (KD == 6) begin : pg
                case (g)
                    0: begin : p0 (* keep, BEL = "SLICE_X2Y3/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    1: begin : p1 (* keep, BEL = "SLICE_X2Y9/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    2: begin : p2 (* keep, BEL = "SLICE_X2Y15/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    3: begin : p3 (* keep, BEL = "SLICE_X2Y21/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    4: begin : p4 (* keep, BEL = "SLICE_X2Y27/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    5: begin : p5 (* keep, BEL = "SLICE_X2Y33/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    6: begin : p6 (* keep, BEL = "SLICE_X2Y39/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    7: begin : p7 (* keep, BEL = "SLICE_X2Y45/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    8: begin : p8 (* keep, BEL = "SLICE_X2Y51/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    9: begin : p9 (* keep, BEL = "SLICE_X2Y57/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    10: begin : p10 (* keep, BEL = "SLICE_X2Y63/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    11: begin : p11 (* keep, BEL = "SLICE_X2Y69/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    12: begin : p12 (* keep, BEL = "SLICE_X2Y75/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    13: begin : p13 (* keep, BEL = "SLICE_X2Y81/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    14: begin : p14 (* keep, BEL = "SLICE_X2Y87/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    15: begin : p15 (* keep, BEL = "SLICE_X2Y93/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                endcase
            end else if (KD == 7) begin : pg
                case (g)
                    0: begin : p0 (* keep, BEL = "SLICE_X2Y5/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    1: begin : p1 (* keep, BEL = "SLICE_X2Y11/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    2: begin : p2 (* keep, BEL = "SLICE_X2Y17/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    3: begin : p3 (* keep, BEL = "SLICE_X2Y23/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    4: begin : p4 (* keep, BEL = "SLICE_X2Y29/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    5: begin : p5 (* keep, BEL = "SLICE_X2Y35/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    6: begin : p6 (* keep, BEL = "SLICE_X2Y41/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    7: begin : p7 (* keep, BEL = "SLICE_X2Y47/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    8: begin : p8 (* keep, BEL = "SLICE_X2Y53/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    9: begin : p9 (* keep, BEL = "SLICE_X2Y59/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    10: begin : p10 (* keep, BEL = "SLICE_X2Y65/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    11: begin : p11 (* keep, BEL = "SLICE_X2Y71/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    12: begin : p12 (* keep, BEL = "SLICE_X2Y77/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    13: begin : p13 (* keep, BEL = "SLICE_X2Y83/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    14: begin : p14 (* keep, BEL = "SLICE_X2Y89/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                    15: begin : p15 (* keep, BEL = "SLICE_X2Y95/A6LUT" *) LUT4 #(.INIT(16'h0635)) ug (.I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o)); end
                endcase
            end else begin : pg
                (* keep *) LUT4 #(.INIT(16'h0635)) ug (
                    .I0(sa[KA]), .I1(sb[KB]), .I2(hold_mode[0]), .I3(hold_mode[1]), .O(g_o));
            end

            // ring return
            (* keep *) wire [RET:0] rs;
            assign rs[0] = g_o;
            for (i = 0; i < RET; i = i + 1) begin : rr
                (* keep *) LUT1 #(.INIT(2'h2)) u (.I0(rs[i]), .O(rs[i+1]));
            end
            assign ret = rs[RET];
            assign cell_ret[g * B + b] = ret;

            // the path under test
            if (KD == 0 || KD == 6 || KD == 7) begin : dw
                assign dut_o = g_o;
            end
            if (KD >= 1 && KD <= 3) begin : dl
                localparam integer N = (KD == 1) ? 1 : (KD == 2) ? 2 : 8;
                (* keep *) wire [N:0] ds;
                assign ds[0] = g_o;
                for (i = 0; i < N; i = i + 1) begin : lk
                    (* keep *) LUT1 #(.INIT(2'h2)) u (.I0(ds[i]), .O(ds[i+1]));
                end
                assign dut_o = ds[N];
            end
            if (KD == 4 || KD == 5) begin : dc
                localparam integer N = (KD == 4) ? 4 : 16;
                wire s_in;
                (* keep *) LUT1 #(.INIT(2'h2)) us_in (.I0(g_o), .O(s_in));
                (* keep *) wire [N:0] cy;
                for (i = 0; i < N; i = i + 1) begin : c4
                    wire s0, s1, s2, s3;
                    if (i == 0) begin : first
                        assign s0 = s_in;
                    end else begin : rest
                        (* keep *) LUT1 #(.INIT(2'h2)) us0 (.I0(en), .O(s0));
                    end
                    (* keep *) LUT1 #(.INIT(2'h2)) us1 (.I0(en), .O(s1));
                    (* keep *) LUT1 #(.INIT(2'h2)) us2 (.I0(en), .O(s2));
                    (* keep *) LUT1 #(.INIT(2'h2)) us3 (.I0(en), .O(s3));
                    wire [3:0] co, o;
                    (* keep *) CARRY4 cc (
                        .CI     (i == 0 ? 1'b0 : cy[i]),
                        .CYINIT (i == 0 ? 1'b1 : 1'b0),
                        .DI     (4'b0000),
                        .S      ({s3, s2, s1, s0}),
                        .CO     (co),
                        .O      (o));
                    assign cy[i+1] = co[3];
                end
                assign cy[0] = 1'b0;
                assign dut_o = cy[N];
            end

            // detector: a toggle flop clocked by whatever arrives
            (* keep *) LUT1 #(.INIT(2'h1)) tinv (.I0(tq), .O(tq_n));
            if (KD == 6) begin : tf
                case (g)
                    0: begin : p0 (* keep, BEL = "SLICE_X22Y3/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    1: begin : p1 (* keep, BEL = "SLICE_X22Y9/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    2: begin : p2 (* keep, BEL = "SLICE_X22Y15/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    3: begin : p3 (* keep, BEL = "SLICE_X22Y21/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    4: begin : p4 (* keep, BEL = "SLICE_X22Y27/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    5: begin : p5 (* keep, BEL = "SLICE_X22Y33/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    6: begin : p6 (* keep, BEL = "SLICE_X22Y39/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    7: begin : p7 (* keep, BEL = "SLICE_X22Y45/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    8: begin : p8 (* keep, BEL = "SLICE_X22Y51/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    9: begin : p9 (* keep, BEL = "SLICE_X22Y57/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    10: begin : p10 (* keep, BEL = "SLICE_X22Y63/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    11: begin : p11 (* keep, BEL = "SLICE_X22Y69/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    12: begin : p12 (* keep, BEL = "SLICE_X22Y75/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    13: begin : p13 (* keep, BEL = "SLICE_X22Y81/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    14: begin : p14 (* keep, BEL = "SLICE_X22Y87/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    15: begin : p15 (* keep, BEL = "SLICE_X22Y93/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                endcase
            end else if (KD == 7) begin : tf
                case (g)
                    0: begin : p0 (* keep, BEL = "SLICE_X42Y55/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    1: begin : p1 (* keep, BEL = "SLICE_X42Y61/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    2: begin : p2 (* keep, BEL = "SLICE_X42Y67/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    3: begin : p3 (* keep, BEL = "SLICE_X42Y73/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    4: begin : p4 (* keep, BEL = "SLICE_X42Y79/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    5: begin : p5 (* keep, BEL = "SLICE_X42Y85/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    6: begin : p6 (* keep, BEL = "SLICE_X42Y91/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    7: begin : p7 (* keep, BEL = "SLICE_X42Y97/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    8: begin : p8 (* keep, BEL = "SLICE_X42Y3/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    9: begin : p9 (* keep, BEL = "SLICE_X42Y9/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    10: begin : p10 (* keep, BEL = "SLICE_X42Y15/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    11: begin : p11 (* keep, BEL = "SLICE_X42Y21/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    12: begin : p12 (* keep, BEL = "SLICE_X42Y27/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    13: begin : p13 (* keep, BEL = "SLICE_X42Y33/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    14: begin : p14 (* keep, BEL = "SLICE_X42Y39/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                    15: begin : p15 (* keep, BEL = "SLICE_X42Y45/AFF" *) FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq)); end
                endcase
            end else begin : tf
                (* keep *)
                FDRE #(.INIT(1'b0)) tff (.C(dut_o), .CE(1'b1), .R(1'b0), .D(tq_n), .Q(tq));
            end
            assign cell_tq[g * B + b] = tq;
        end
    end endgenerate

    // ---- the eight ring slots -- as ro_many_top (mode RA / RB) ---------------
    wire [B*32-1:0] cnt_flat;
    wire [B-1:0]    ovf;
    wire [B-1:0]    slot_node;

    generate for (b = 0; b < B; b = b + 1) begin : slot
        wire [G-1:0] cand;
        for (g = 0; g < G; g = g + 1) begin : leg
            assign cand[g] = cell_ret[g * B + b];
        end
        wire ck_raw = cand[hold_group];
        wire ck;
        BUFG bg (.I(ck_raw), .O(ck));

        reg [1:0]  srun = 2'b00;
        reg [1:0]  sclr = 2'b00;
        reg [31:0] c    = 32'h0;
        reg        o    = 1'b0;
        always @(posedge ck) begin
            srun <= {srun[0], hold_run};
            sclr <= {sclr[0], hold_clr};
            if (sclr[1]) begin
                c <= 32'h0;
                o <= 1'b0;
            end else if (srun[1]) begin
                c <= c + 32'h1;
                if (&c) o <= 1'b1;
            end
        end
        assign cnt_flat[b*32 +: 32] = c;
        assign ovf[b] = o;
        assign slot_node[b] = ck_raw;
    end endgenerate

    // ---- the eight pulse counters (lck domain, mode PULSE / NEG) -------------
    wire [B*32-1:0] pcnt_flat;
    wire [B-1:0]    tsamp;
    generate for (b = 0; b < B; b = b + 1) begin : pc
        wire [G-1:0] cand;
        for (g = 0; g < G; g = g + 1) begin : leg
            assign cand[g] = cell_tq[g * B + b];
        end
        wire t_raw = cand[hold_group];
        reg t1 = 1'b0, t2 = 1'b0, t3 = 1'b0;
        reg [31:0] p = 32'h0;
        always @(posedge lck) begin
            t1 <= t_raw; t2 <= t1; t3 <= t2;
            if (lclr[1])      p <= 32'h0;
            else if (lrun[1]) p <= p + {31'h0, t2 ^ t3};
        end
        assign pcnt_flat[b*32 +: 32] = p;
        assign tsamp[b] = t3;
    end endgenerate

    reg [B-1:0] rs0 = {B{1'b0}};
    reg [B-1:0] rs1 = {B{1'b0}};
    reg [B-1:0] ts0 = {B{1'b0}};
    reg [B-1:0] ts1 = {B{1'b0}};
    always @(posedge tck) begin
        rs0 <= slot_node; rs1 <= rs0;
        ts0 <= tsamp;     ts1 <= ts0;
    end

    wire pmode = hold_mode[1];
    reg [31:0] mux_d;
    reg        mux_o;
    always @* begin
        mux_d = 32'h0000_0000;
        mux_o = 1'b0;
        if (hold_addr <= 4'd7) begin
            mux_d = pmode ? pcnt_flat[hold_addr[2:0]*32 +: 32] : cnt_flat[hold_addr[2:0]*32 +: 32];
            mux_o = pmode ? 1'b0 : ovf[hold_addr[2:0]];
        end else begin
            case (hold_addr)
                4'd8:  mux_d = 32'hDEAD_BEEF;
                4'd9:  mux_d = 32'h5A5A_1234;
                4'd10: mux_d = 32'h0000_0000;
                4'd11: mux_d = ldiv;
                4'd12: mux_d = {24'h0, rs1};
                4'd13: mux_d = {25'h0, hold[12:6]};
                4'd14: mux_d = {24'h0, ts1};
                default: mux_d = 32'h0000_0000;
            endcase
        end
    end

    wire is_cnt = (hold_addr <= 4'd7) || (hold_addr == 4'd11);
    wire [31:0] cap_data = (is_cnt && hold_run) ? 32'hFFFF_FFFF : mux_d;
    wire [W-1:0] cap_word = {TAG, 2'b00, mux_o, hold_run, hold_addr, cap_data};

    reg [W-1:0] sr = {W{1'b0}};
    always @(posedge tck) begin
        if (bs_sel && bs_capture)     sr <= cap_word;
        else if (bs_sel && bs_shift)  sr <= {bs_tdi, sr[W-1:1]};
    end
    always @(posedge tck) begin
        if (bs_sel && bs_update) hold <= sr[12:0];
    end
    assign sr_tdo = sr[0];

    assign led_red   = hold_run;
    assign led_green = ldiv[24];

endmodule

`default_nettype wire
