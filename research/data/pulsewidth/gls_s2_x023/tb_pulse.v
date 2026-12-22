`timescale 1ps/1ps
module tb_pulse;
    top dut ();
    wire [127:0] go = {dut.n7678, dut.n3250, dut.n3238, dut.n6105, dut.n7000, dut.n9599, dut.n6953, dut.n7682, dut.n7826, dut.n4304, dut.n2138, dut.n6874, dut.n7426, dut.n10638, dut.n7663, dut.n7655, dut.n10653, dut.n5336, dut.n3237, dut.n6990, dut.n6878, dut.n7645, dut.n7641, dut.n8618, dut.n9627, dut.n5330, dut.n3224, dut.n5477, dut.n7631, dut.n7623, dut.n2153, dut.n10625, dut.n5243, dut.n4820, dut.n9554, dut.n7609, dut.n7601, dut.n10632, dut.n7005, dut.n7475, dut.n3178, dut.n4237, dut.n7588, dut.n7584, dut.n3219, dut.n10631, dut.n6899, dut.n7452, dut.n2034, dut.n7577, dut.n7573, dut.n10608, dut.n5305, dut.n9608, dut.n6326, dut.n6936, dut.n7561, dut.n7557, dut.n8609, dut.n1309, dut.n5315, dut.n2118, dut.n6395, dut.n6937, dut.n7540, dut.n9577, dut.n3216, dut.n5379, dut.n6100, dut.n8565, dut.n3132, dut.n7544, dut.n8064, dut.n3169, dut.n4254, dut.n6847, dut.n5186, dut.n8636, dut.n7530, dut.n7526, dut.n7570, dut.n2054, dut.n2777, dut.n6838, dut.n6104, dut.n7516, dut.n7512, dut.n7750, dut.n7586, dut.n3174, dut.n4260, dut.n6270, dut.n7500, dut.n7496, dut.n2004, dut.n7550, dut.n1551, dut.n3141, dut.n7873, dut.n7489, dut.n7486, dut.n2098, dut.n3151, dut.n6504, dut.n3188, dut.n4214, dut.n7483, dut.n7481, dut.n3275, dut.n1720, dut.n3535, dut.n7435, dut.n4250, dut.n7477, dut.n7667, dut.n3124, dut.n2177, dut.n1297, dut.n3163, dut.n6923, dut.n7552, dut.n7504, dut.n7868, dut.n2002, dut.n2185, dut.n2110, dut.n3162, dut.n6495};
    wire [127:0] du = {dut.n7678, dut.n3101, dut.n3867, dut.n6282, dut.n6984, dut.n9194, dut.n6953, dut.n7682, dut.n5143, dut.n2841, dut.n4890, dut.n6272, dut.n7417, dut.n10638, dut.n7663, dut.n7655, dut.n3932, dut.n5344, dut.n3232, dut.n6986, dut.n6878, dut.n7645, dut.n7641, dut.n10446, dut.n6092, dut.n5322, dut.n3226, dut.n5477, dut.n7631, dut.n7623, dut.n6827, dut.n7403, dut.n6128, dut.n6117, dut.n9554, dut.n7609, dut.n7601, dut.n1981, dut.n7066, dut.n6946, dut.n5200, dut.n4237, dut.n7588, dut.n7584, dut.n7339, dut.n6563, dut.n4605, dut.n6915, dut.n2034, dut.n7577, dut.n7573, dut.n6013, dut.n6083, dut.n5288, dut.n4609, dut.n6489, dut.n7561, dut.n7557, dut.n5756, dut.n4881, dut.n6159, dut.n3874, dut.n4603, dut.n6937, dut.n7540, dut.n9445, dut.n4795, dut.n6277, dut.n6118, dut.n1527, dut.n3132, dut.n7544, dut.n3803, dut.n4667, dut.n5237, dut.n6281, dut.n5187, dut.n8636, dut.n7530, dut.n7526, dut.n4731, dut.n5195, dut.n5228, dut.n6840, dut.n6104, dut.n7516, dut.n7512, dut.n1195, dut.n5190, dut.n3545, dut.n4816, dut.n6270, dut.n7500, dut.n7496, dut.n4565, dut.n2760, dut.n4590, dut.n5189, dut.n7873, dut.n7489, dut.n7486, dut.n4188, dut.n6387, dut.n7084, dut.n4592, dut.n4214, dut.n7483, dut.n7481, dut.n2435, dut.n6463, dut.n4597, dut.n6908, dut.n4250, dut.n7477, dut.n7667, dut.n2696, dut.n6261, dut.n5267, dut.n4582, dut.n6920, dut.n7552, dut.n7504, dut.n3527, dut.n5442, dut.n5163, dut.n4262, dut.n3167, dut.n6495};
    wire [127:0] tq = {dut.n6723, dut.n5319, dut.n4893, dut.n6858, dut.n6973, dut.n6156, dut.n6948, dut.n7842, dut.n5333, dut.n5326, dut.n5295, dut.n6854, dut.n6975, dut.n6158, dut.n7841, dut.n6624, dut.n6091, dut.n6188, dut.n5311, dut.n6284, dut.n7415, dut.n7839, dut.n6539, dut.n6172, dut.n6190, dut.n5321, dut.n5298, dut.n6288, dut.n7835, dut.n6492, dut.n6163, dut.n6165, dut.n5496, dut.n5487, dut.n6130, dut.n7833, dut.n6481, dut.n5273, dut.n5219, dut.n6912, dut.n4584, dut.n5197, dut.n7832, dut.n6423, dut.n5263, dut.n6147, dut.n5217, dut.n6914, dut.n4589, dut.n7853, dut.n6363, dut.n6294, dut.n6142, dut.n5287, dut.n4608, dut.n6488, dut.n7837, dut.n6318, dut.n6125, dut.n5482, dut.n6145, dut.n5284, dut.n4602, dut.n6919, dut.n6299, dut.n4587, dut.n5221, dut.n6276, dut.n5500, dut.n5230, dut.n5170, dut.n7857, dut.n4575, dut.n5494, dut.n5223, dut.n6280, dut.n5502, dut.n5236, dut.n7855, dut.n6286, dut.n4578, dut.n5194, dut.n5225, dut.n6856, dut.n5498, dut.n7852, dut.n6253, dut.n6152, dut.n5192, dut.n4580, dut.n6135, dut.n6983, dut.n7850, dut.n6193, dut.n5157, dut.n6149, dut.n5205, dut.n4573, dut.n4596, dut.n7848, dut.n6192, dut.n4814, dut.n4594, dut.n6483, dut.n5208, dut.n5484, dut.n7847, dut.n6191, dut.n6097, dut.n5280, dut.n5210, dut.n6907, dut.n5203, dut.n7846, dut.n6671, dut.n5453, dut.n6274, dut.n5271, dut.n6120, dut.n6486, dut.n7844, dut.n6202, dut.n5505, dut.n6860, dut.n6099, dut.n5277, dut.n4600, dut.n6910};
    wire [127:0] rt = {dut.n7693, dut.n3245, dut.n2146, dut.n6112, dut.n6322, dut.n9192, dut.n6023, dut.n7686, dut.n8624, dut.n4306, dut.n2132, dut.n6301, dut.n6311, dut.n10661, dut.n7680, dut.n7815, dut.n9615, dut.n4295, dut.n2124, dut.n6987, dut.n6877, dut.n389, dut.n7659, dut.n391, dut.n9623, dut.n4294, dut.n2123, dut.n6113, dut.n5363, dut.n7652, dut.n1202, dut.n8613, dut.n4248, dut.n5290, dut.n8603, dut.n7798, dut.n387, dut.n9589, dut.n6478, dut.n7468, dut.n2086, dut.n4242, dut.n7619, dut.n7791, dut.n4281, dut.n10624, dut.n6893, dut.n7459, dut.n2089, dut.n7774, dut.n7786, dut.n9566, dut.n5299, dut.n10644, dut.n6404, dut.n6934, dut.n7605, dut.n7780, dut.n8232, dut.n9602, dut.n5309, dut.n1728, dut.n6400, dut.n6929, dut.n7539, dut.n10611, dut.n3214, dut.n4312, dut.n6102, dut.n5350, dut.n4206, dut.n50, dut.n7590, dut.n1362, dut.n3203, dut.n5154, dut.n5180, dut.n8631, dut.n7533, dut.n40, dut.n5356, dut.n2084, dut.n2770, dut.n4315, dut.n5177, dut.n7720, dut.n7514, dut.n46, dut.n7771, dut.n2019, dut.n3209, dut.n6977, dut.n30, dut.n7705, dut.n2005, dut.n7744, dut.n2091, dut.n2009, dut.n8561, dut.n7711, dut.n3270, dut.n2103, dut.n1351, dut.n7086, dut.n2097, dut.n4209, dut.n7520, dut.n3114, dut.n2179, dut.n1718, dut.n3159, dut.n7437, dut.n3202, dut.n7699, dut.n1204, dut.n1326, dut.n2173, dut.n1306, dut.n3540, dut.n6497, dut.n33, dut.n3111, dut.n7869, dut.n1321, dut.n2183, dut.n1713, dut.n2442, dut.n7439};
    reg [12:0] hv; reg lv;
    wire hb5 = hv[5];
    initial force dut.n10567 = hb5;
    wire hb6 = hv[6];
    initial force dut.n10569 = hb6;
    wire hb7 = hv[7];
    initial force dut.n10571 = hb7;
    wire hb8 = hv[8];
    initial force dut.n9847 = hb8;
    wire hb9 = hv[9];
    initial force dut.n9843 = hb9;
    wire hb10 = hv[10];
    initial force dut.n10568 = hb10;
    wire hb11 = hv[11];
    initial force dut.n9505 = hb11;
    wire hb12 = hv[12];
    initial force dut.n9871 = hb12;
    initial force dut.n822 = lv;

    integer grp, nl, tl, tring, k, b, e, model;
    reg pol;                    // polarity of the last launch edge (1 = rising)
    reg counting, ringing;
    integer n_go_r [0:127]; integer s_go_r [0:127]; integer n_go_f [0:127]; integer s_go_f [0:127];
    integer n_du [0:127]; integer du_min [0:127]; integer du_max [0:127]; integer n_tq [0:127];
    integer n_rt [0:127]; time t0 [0:127]; time t1 [0:127];
    time tr_go [0:127]; time tr_du [0:127];
    reg [8*8-1:0] mname;

    task clear_stats; begin
        for (k = 0; k < 128; k = k + 1) begin
            n_go_r[k] = 0; s_go_r[k] = 0; n_go_f[k] = 0; s_go_f[k] = 0; n_du[k] = 0;
            du_min[k] = 1000000; du_max[k] = 0; n_tq[k] = 0; n_rt[k] = 0; t0[k] = 0; t1[k] = 0;
        end
    end endtask

    task park; begin
        counting = 0; ringing = 0;
        hv = {1'b0, hv[11:10], grp[3:0], 6'b0};
        #60000;
    end endtask

    task setmode(input [1:0] m); begin
        hv = {1'b0, m, grp[3:0], 6'b0};
        #20000;
        hv = {1'b1, m, grp[3:0], 6'b0};
    end endtask

    task report(input [8*8-1:0] phase); begin
        for (b = 0; b < 8; b = b + 1) begin
            k = grp * 8 + b;
            $display("ROW %0s %0d %0d %0s %0d %0d %0d %0d %0d %0d %0d %0d %0d %0d %0d", mname, grp, b, phase,
                (n_rt[k] > 1) ? (t1[k] - t0[k]) / (n_rt[k] - 1) : -1, n_rt[k], nl,
                n_go_r[k], (n_go_r[k] > 0) ? s_go_r[k] / n_go_r[k] : -1,
                n_go_f[k], (n_go_f[k] > 0) ? s_go_f[k] / n_go_f[k] : -1,
                n_du[k], (n_du[k] > 0) ? du_min[k] : -1, (n_du[k] > 0) ? du_max[k] : -1, n_tq[k]);
        end
    end endtask

    initial begin
        grp = 0; nl = 20; tl = 150000; tring = 800;
        if ($value$plusargs("GRP=%d", grp)) ;
        if ($value$plusargs("NL=%d", nl)) ;
        if ($value$plusargs("TL=%d", tl)) ;
        if ($value$plusargs("TRING=%d", tring)) ;
`ifdef GLS_TRANSPORT_IC
        mname = "transp";
`else
        mname = "inertl";
`endif
        lv = 0; pol = 0; counting = 0; ringing = 0;
        hv = {1'b0, 2'b00, grp[3:0], 6'b0};
        clear_stats;
        #100000;
        // RA, RB: ring through one arm; period of the return node after 150 ns
        clear_stats; setmode(2'b00); #150000; ringing = 1; #(tring * 1000); report("RA"); park;
        clear_stats; setmode(2'b01); #150000; ringing = 1; #(tring * 1000); report("RB"); park;
        // PULSE: nl launch edges
        setmode(2'b10); #100000; clear_stats; counting = 1;
        for (e = 0; e < nl; e = e + 1) begin lv = ~lv; pol = lv; #(tl); end
        report("PULSE");
        // NEG: the same edges, the generator's function is 0
        counting = 0; hv = {1'b1, 2'b11, grp[3:0], 6'b0}; #100000; clear_stats; counting = 1;
        for (e = 0; e < nl; e = e + 1) begin lv = ~lv; pol = lv; #(tl); end
        report("NEG");
        $finish;
    end

    genvar gk;
    generate for (gk = 0; gk < 128; gk = gk + 1) begin : mon
        always @(posedge go[gk]) tr_go[gk] = $time;
        always @(negedge go[gk]) if (counting && tr_go[gk] > 0) begin
            if (pol) begin n_go_r[gk] = n_go_r[gk] + 1; s_go_r[gk] = s_go_r[gk] + ($time - tr_go[gk]); end
            else     begin n_go_f[gk] = n_go_f[gk] + 1; s_go_f[gk] = s_go_f[gk] + ($time - tr_go[gk]); end
        end
        always @(posedge du[gk]) tr_du[gk] = $time;
        always @(negedge du[gk]) if (counting && tr_du[gk] > 0) begin
            n_du[gk] = n_du[gk] + 1;
            if ($time - tr_du[gk] < du_min[gk]) du_min[gk] = $time - tr_du[gk];
            if ($time - tr_du[gk] > du_max[gk]) du_max[gk] = $time - tr_du[gk];
        end
        always @(tq[gk]) if (counting && (tq[gk] === 1'b0 || tq[gk] === 1'b1)) n_tq[gk] = n_tq[gk] + 1;
        always @(posedge rt[gk]) if (ringing) begin
            if (n_rt[gk] == 0) t0[gk] = $time;
            t1[gk] = $time;
            n_rt[gk] = n_rt[gk] + 1;
        end
    end endgenerate
endmodule
