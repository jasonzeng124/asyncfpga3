`timescale 1ps/1ps
module tb_pulse;
    top dut ();
    wire [127:0] go = {dut.n7141, dut.n9767, dut.n4351, dut.n1947, dut.n2111, dut.n6489, dut.n8580, dut.n7149, dut.n10471, dut.n10664, dut.n4790, dut.n2905, dut.n2109, dut.n4832, dut.n7129, dut.n7121, dut.n786, dut.n10643, dut.n5792, dut.n3698, dut.n4709, dut.n7113, dut.n7105, dut.n795, dut.n938, dut.n9756, dut.n5812, dut.n3709, dut.n7092, dut.n7090, dut.n9768, dut.n1830, dut.n4763, dut.n9295, dut.n2197, dut.n7082, dut.n7080, dut.n3325, dut.n1223, dut.n4859, dut.n2844, dut.n9703, dut.n7070, dut.n7063, dut.n9294, dut.n2828, dut.n1912, dut.n5868, dut.n4741, dut.n7051, dut.n7043, dut.n9298, dut.n10637, dut.n2117, dut.n2805, dut.n4425, dut.n7033, dut.n7029, dut.n1932, dut.n9305, dut.n9727, dut.n4725, dut.n1855, dut.n5851, dut.n6992, dut.n9719, dut.n4927, dut.n2455, dut.n2925, dut.n4921, dut.n7204, dut.n7003, dut.n2921, dut.n775, dut.n4971, dut.n2854, dut.n2958, dut.n4934, dut.n6968, dut.n6959, dut.n3599, dut.n768, dut.n4984, dut.n3660, dut.n2803, dut.n6946, dut.n6938, dut.n549, dut.n1964, dut.n1547, dut.n5763, dut.n3318, dut.n6919, dut.n6915, dut.n6937, dut.n8196, dut.n2194, dut.n8558, dut.n4686, dut.n6907, dut.n6903, dut.n3813, dut.n954, dut.n3690, dut.n3640, dut.n7066, dut.n6895, dut.n6891, dut.n6958, dut.n3737, dut.n1889, dut.n3323, dut.n4077, dut.n6880, dut.n7133, dut.n8468, dut.n7272, dut.n3728, dut.n947, dut.n4782, dut.n7022, dut.n6923, dut.n1968, dut.n7183, dut.n7872, dut.n5732, dut.n2926, dut.n4789};
    wire [127:0] du = {dut.n7141, dut.n8459, dut.n4414, dut.n2880, dut.n4964, dut.n6158, dut.n8580, dut.n7149, dut.n9560, dut.n854, dut.n4753, dut.n2881, dut.n4962, dut.n4832, dut.n7129, dut.n7121, dut.n6809, dut.n10445, dut.n5795, dut.n2884, dut.n4709, dut.n7113, dut.n7105, dut.n4677, dut.n5877, dut.n10447, dut.n5808, dut.n3709, dut.n7092, dut.n7090, dut.n6424, dut.n6873, dut.n5073, dut.n5794, dut.n2197, dut.n7082, dut.n7080, dut.n6745, dut.n2180, dut.n4828, dut.n5059, dut.n9703, dut.n7070, dut.n7063, dut.n1823, dut.n2100, dut.n2945, dut.n5858, dut.n4741, dut.n7051, dut.n7043, dut.n3587, dut.n3308, dut.n5739, dut.n2948, dut.n4806, dut.n7033, dut.n7029, dut.n5714, dut.n6084, dut.n5825, dut.n4959, dut.n2951, dut.n5851, dut.n6992, dut.n10425, dut.n5978, dut.n5817, dut.n3743, dut.n5722, dut.n7204, dut.n7003, dut.n2448, dut.n2519, dut.n6445, dut.n2853, dut.n2959, dut.n4934, dut.n6968, dut.n6959, dut.n5047, dut.n4073, dut.n4977, dut.n5811, dut.n2803, dut.n6946, dut.n6938, dut.n2775, dut.n4975, dut.n5789, dut.n5753, dut.n3318, dut.n6919, dut.n6915, dut.n1213, dut.n5451, dut.n5779, dut.n6013, dut.n4686, dut.n6907, dut.n6903, dut.n4065, dut.n2036, dut.n5843, dut.n3641, dut.n7066, dut.n6895, dut.n6891, dut.n4337, dut.n3801, dut.n3614, dut.n5462, dut.n4077, dut.n6880, dut.n7133, dut.n5387, dut.n5131, dut.n4942, dut.n2927, dut.n5461, dut.n7022, dut.n6923, dut.n3234, dut.n6148, dut.n5064, dut.n4948, dut.n3609, dut.n4789};
    wire [127:0] tq = {dut.n6336, dut.n780, dut.n5799, dut.n2879, dut.n5916, dut.n6160, dut.n6474, dut.n7349, dut.n4827, dut.n785, dut.n6459, dut.n2883, dut.n5919, dut.n6163, dut.n7347, dut.n6237, dut.n5867, dut.n783, dut.n6012, dut.n3686, dut.n5912, dut.n7346, dut.n6167, dut.n6482, dut.n5879, dut.n10440, dut.n6457, dut.n3694, dut.n7342, dut.n6156, dut.n6477, dut.n6485, dut.n5768, dut.n6006, dut.n6002, dut.n7340, dut.n6060, dut.n5738, dut.n3618, dut.n6169, dut.n5770, dut.n6451, dut.n7338, dut.n6019, dut.n4770, dut.n5741, dut.n2944, dut.n5860, dut.n5058, dut.n7360, dut.n6009, dut.n6466, dut.n5823, dut.n4953, dut.n2947, dut.n6165, dut.n7344, dut.n6004, dut.n6447, dut.n6024, dut.n5828, dut.n4957, dut.n2950, dut.n6479, dut.n5996, dut.n5784, dut.n5989, dut.n5819, dut.n5071, dut.n5910, dut.n6440, dut.n7364, dut.n5055, dut.n5787, dut.n5991, dut.n5815, dut.n5778, dut.n5905, dut.n7362, dut.n5986, dut.n5766, dut.n6449, dut.n5758, dut.n5810, dut.n5775, dut.n7358, dut.n5922, dut.n5464, dut.n4974, dut.n6017, dut.n4989, dut.n5830, dut.n7356, dut.n5907, dut.n6438, dut.n5839, dut.n5782, dut.n6015, dut.n6444, dut.n7355, dut.n5895, dut.n4951, dut.n2930, dut.n5459, dut.n4744, dut.n6008, dut.n7353, dut.n5894, dut.n5069, dut.n4946, dut.n2938, dut.n5846, dut.n4083, dut.n7351, dut.n6284, dut.n6462, dut.n5066, dut.n4944, dut.n2798, dut.n5842, dut.n7350, dut.n5914, dut.n5994, dut.n6021, dut.n5773, dut.n5734, dut.n2932, dut.n5837};
    wire [127:0] rt = {dut.n562, dut.n9779, dut.n5832, dut.n1950, dut.n2816, dut.n4843, dut.n8570, dut.n558, dut.n9786, dut.n10657, dut.n4776, dut.n2898, dut.n2120, dut.n4822, dut.n7318, dut.n7142, dut.n10459, dut.n9751, dut.n4757, dut.n2890, dut.n4726, dut.n7125, dut.n7316, dut.n794, dut.n10660, dut.n9758, dut.n4772, dut.n3707, dut.n8563, dut.n7118, dut.n8575, dut.n1833, dut.n4756, dut.n9291, dut.n2851, dut.n7305, dut.n8202, dut.n3671, dut.n1880, dut.n4836, dut.n2847, dut.n9706, dut.n7086, dut.n8562, dut.n9733, dut.n3637, dut.n1909, dut.n5848, dut.n3642, dut.n9717, dut.n9711, dut.n9746, dut.n10638, dut.n2979, dut.n1875, dut.n4427, dut.n7288, dut.n528, dut.n1930, dut.n9306, dut.n9283, dut.n2977, dut.n1865, dut.n4812, dut.n7274, dut.n9724, dut.n4941, dut.n2861, dut.n1849, dut.n5728, dut.n6951, dut.n7290, dut.n2793, dut.n773, dut.n5745, dut.n3654, dut.n3620, dut.n3734, dut.n7209, dut.n7261, dut.n1969, dut.n771, dut.n4972, dut.n3250, dut.n1856, dut.n6929, dut.n6930, dut.n4904, dut.n2916, dut.n764, dut.n4986, dut.n2866, dut.n6922, dut.n8471, dut.n6936, dut.n534, dut.n1904, dut.n8552, dut.n3723, dut.n4861, dut.n7173, dut.n3811, dut.n1844, dut.n3680, dut.n1899, dut.n7061, dut.n6899, dut.n6897, dut.n4867, dut.n4698, dut.n1895, dut.n3335, dut.n4738, dut.n7162, dut.n942, dut.n7372, dut.n7268, dut.n3732, dut.n950, dut.n3319, dut.n524, dut.n7157, dut.n2786, dut.n7378, dut.n7039, dut.n4705, dut.n958, dut.n4800};
    reg [12:0] hv; reg lv;
    wire hb5 = hv[5];
    initial force dut.n9692 = hb5;
    wire hb6 = hv[6];
    initial force dut.n10161 = hb6;
    wire hb7 = hv[7];
    initial force dut.n10163 = hb7;
    wire hb8 = hv[8];
    initial force dut.n9657 = hb8;
    wire hb9 = hv[9];
    initial force dut.n9684 = hb9;
    wire hb10 = hv[10];
    initial force dut.n9691 = hb10;
    wire hb11 = hv[11];
    initial force dut.n9639 = hb11;
    wire hb12 = hv[12];
    initial force dut.n10605 = hb12;
    initial force dut.n1420 = lv;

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
