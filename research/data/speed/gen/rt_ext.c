// rt_ext.c -- included by rt.c after the core cells: prims.v's RAMB18E1_RAMB18E1 (port A, GLS_TRANSPORT_IC) and
// cells/gls/ps/gen_runt_mon.py's runt_mon.v.  Each always block of the Verilog is one thread here: woken (appended
// to ACTIVE) when the vector it waits on changes, back at its wait when its body ends.
typedef struct { uint32_t a, b; } wv;          // aval / bval, as w4 (0=(0,0) 1=(1,0) z=(0,1) x=(1,1))
static inline wv v4w(v4 v) { wv r = { v == V1 || v == VX, v == VX || v == VZ }; return r; }
static inline v4 wbit(wv w, int i) { int a = (w.a >> i) & 1, b = (w.b >> i) & 1; return b ? (a ? VX : VZ) : (a ? V1 : V0); }
static inline int weq(wv x, wv y) { return x.a == y.a && x.b == y.b; }
static inline wv WV(uint32_t a, uint32_t b) { wv r = {a, b}; return r; }

// ------------------------------------------------------------------------------------------- RAMB18E1 (port A)
enum { RC_CLK, RC_ADDR, RC_DIN, RC_WE, RC_EN, RC_RST, RC_N };
static const int rc_off[RC_N + 1] = {0, 1, 15, 33, 37, 38, 39};
typedef struct {
    uint32_t ma[1024], mb[1024];               // mem, 18-bit words
    wv cv[RC_N];                               // clk / addr / din / we / en / rst as their functors hold them
    uint8_t w[RC_N];                           // the six always blocks: waiting at their @(...)
    wv q, qs[2]; uint8_t qw[2];                // q; the two @(q[15:0]) / @(q[17:16]) anyedges' old values and threads
    uint64_t t_addr, t_di, t_we, t_en, t_rst, t_ck;
    wv a_now, a_old, e_a;
    uint8_t e_valid, e_wr, e_en, e_we;
    v4 ckp, ckdef;
} ram_s;
static ram_s *RAM;
#define RD(r, k) (DLY[DB_RAM + (r) * 12 + (k)])  // TCLK_DO TCLK_DOP TSU_ADDR THD_ADDR TSU_DI THD_DI TSU_WE THD_WE TSU_EN THD_EN TSU_RST THD_RST
static wv ram_cls(uint32_t r, int c) {
    wv x = {0, 0};
    for (int i = rc_off[c]; i < rc_off[c + 1]; i++) {
        uint32_t s = ram_pin[r * 39 + i];
        wv b = (s == 0xffffffffu) ? WV(0, 1) : v4w(val[s]);
        x.a |= b.a << (i - rc_off[c]); x.b |= b.b << (i - rc_off[c]);
    }
    int inv = c == RC_CLK ? (ram_inv[r] & 1) : c == RC_EN ? (ram_inv[r] >> 1 & 1) : c == RC_RST ? (ram_inv[r] >> 2 & 1) : -1;
    if (inv >= 0) x = x.b ? WV(1, 1) : WV(x.a ^ (uint32_t)inv, 0);   // PIN ^ IS_..._INVERTED
    return x;
}
static void ram_in(uint32_t r, int c) {
    wv x = ram_cls(r, c);
    ram_s *m = &RAM[r];
    if (weq(x, m->cv[c])) return;
    m->cv[c] = x;
    if (m->w[c]) { m->w[c] = 0; push_act(K_RAMT, r * 8 + c, 0); }
}
static void ram_setq(uint32_t r, wv q) {
    ram_s *m = &RAM[r];
    m->q = q;
    wv p0 = WV(q.a & 0xffff, q.b & 0xffff), p1 = WV(q.a >> 16 & 3, q.b >> 16 & 3);
    if (!weq(p0, m->qs[0])) { m->qs[0] = p0; if (m->qw[0]) { m->qw[0] = 0; push_act(K_RAMQ, r * 2, 0); } }
    if (!weq(p1, m->qs[1])) { m->qs[1] = p1; if (m->qw[1]) { m->qw[1] = 0; push_act(K_RAMQ, r * 2 + 1, 0); } }
}
static void ram_poison(ram_s *m, wv a) {
    if ((a.b >> 4) & 0x3ff) { for (int i = 0; i < 1024; i++) { m->ma[i] = 0x3ffff; m->mb[i] = 0x3ffff; } }
    else { uint32_t i = (a.a >> 4) & 0x3ff; m->ma[i] = 0x3ffff; m->mb[i] = 0x3ffff; }
}
static void ram_viol(uint32_t r, const char *cls, uint64_t moved, int need, int hold) {
    printf("RAMB18 %s VIOLATION tb_ps.dut.%s.viol %s at %llu (input moved %d ps %s the edge, needs %d ps)\n", hold ? "HOLD" : "SETUP",
           RAM_NAME[r], cls, (unsigned long long)now, (int32_t)moved, hold ? "after" : "before", need);
}
static const wv QX = {0x3ffff, 0x3ffff};
static inline int ne0(wv x) { return !(x.a == 0 && x.b == 0); }          // !== 0
static inline int eqc(wv x, uint32_t v) { return x.a == v && x.b == 0; }  // === v (defined)
static void ram_clk(uint32_t r) {
    ram_s *m = &RAM[r];
    v4 clk = wbit(m->cv[RC_CLK], 0);
    wv addr = m->cv[RC_ADDR], din = m->cv[RC_DIN], we = m->cv[RC_WE], en = m->cv[RC_EN], rst = m->cv[RC_RST];
    int clean = (m->ckp == V0 && clk == V1);
    if (clean || (m->ckp == V0 && clk != V0) || (m->ckdef == V1 && m->ckp != V0 && m->ckp != V1 && clk == V1)) {
        m->t_ck = now;
        int va = RD(r, 2) > 0 && m->t_addr > 0 && now - m->t_addr < (uint64_t)RD(r, 2);
        int vd = RD(r, 4) > 0 && m->t_di > 0 && now - m->t_di < (uint64_t)RD(r, 4) && ne0(we);
        int vw = RD(r, 6) > 0 && m->t_we > 0 && now - m->t_we < (uint64_t)RD(r, 6);
        int ve = RD(r, 8) > 0 && m->t_en > 0 && now - m->t_en < (uint64_t)RD(r, 8);
        int vr = RD(r, 10) > 0 && m->t_rst > 0 && now - m->t_rst < (uint64_t)RD(r, 10);
        if (va) ram_viol(r, "ADDR", now - m->t_addr, RD(r, 2), 0);
        if (vd) ram_viol(r, "DI", now - m->t_di, RD(r, 4), 0);
        if (vw) ram_viol(r, "WE", now - m->t_we, RD(r, 6), 0);
        if (ve) ram_viol(r, "EN", now - m->t_en, RD(r, 8), 0);
        if (vr) ram_viol(r, "RST", now - m->t_rst, RD(r, 10), 0);
        if (!clean) printf("RAMB18 CLOCK tb_ps.dut.%s went %c -> %c at %llu: treated as a possible edge\n", RAM_NAME[r],
                           "01xz"[m->ckp], "01xz"[clk], (unsigned long long)now);
        int may_wr = ne0(we) && !eqc(en, 0);
        m->e_valid = 1; m->e_wr = may_wr; m->e_en = !eqc(en, 0); m->e_we = ne0(we); m->e_a = addr;
        if (eqc(en, 0) && !ve && clean) {
            ;
        } else if (!clean || va || vd || vw || ve || vr || !eqc(en, 1) || (ne0(we) && !eqc(we, 15)) || ((addr.b >> 4) & 0x3ff)) {
            if (may_wr) { ram_poison(m, addr); if (va) ram_poison(m, m->a_old); }
            ram_setq(r, QX);
        } else {
            uint32_t i = (addr.a >> 4) & 0x3ff;
            wv d;
            if (eqc(we, 15)) { m->ma[i] = din.a; m->mb[i] = din.b; d = din; }
            else d = WV(m->ma[i], m->mb[i]);
            ram_setq(r, eqc(rst, 1) ? WV(ram_srval[r], 0) : eqc(rst, 0) ? d : QX);
        }
    }
    m->ckp = clk;
    if (clk == V0 || clk == V1) m->ckdef = clk;
}
static void ram_thread(uint32_t r, int c) {
    ram_s *m = &RAM[r];
    uint64_t dt = now - m->t_ck;
    switch (c) {
    case RC_CLK: ram_clk(r); break;
    case RC_ADDR: {
        wv addr = m->cv[RC_ADDR];
        if (m->e_valid && RD(r, 3) > 0 && dt < (uint64_t)RD(r, 3)) {
            ram_viol(r, "ADDR", dt, RD(r, 3), 1);
            if (m->e_en) ram_setq(r, QX);
            if (m->e_wr) { ram_poison(m, m->e_a); ram_poison(m, addr); }
        }
        m->a_old = m->a_now; m->a_now = addr;
        if (now > 0) m->t_addr = now;
        break; }
    case RC_DIN:
        if (m->e_valid && m->e_wr && RD(r, 5) > 0 && dt < (uint64_t)RD(r, 5)) { ram_viol(r, "DI", dt, RD(r, 5), 1); ram_poison(m, m->e_a); ram_setq(r, QX); }
        if (now > 0) m->t_di = now;
        break;
    case RC_WE:
        if (m->e_valid && m->e_en && RD(r, 7) > 0 && dt < (uint64_t)RD(r, 7)) { ram_viol(r, "WE", dt, RD(r, 7), 1); ram_poison(m, m->e_a); ram_setq(r, QX); }
        if (now > 0) m->t_we = now;
        break;
    case RC_EN:
        if (m->e_valid && RD(r, 9) > 0 && dt < (uint64_t)RD(r, 9)) { ram_viol(r, "EN", dt, RD(r, 9), 1); ram_setq(r, QX); if (m->e_we) ram_poison(m, m->e_a); }
        if (now > 0) m->t_en = now;
        break;
    case RC_RST:
        if (m->e_valid && m->e_en && RD(r, 11) > 0 && dt < (uint64_t)RD(r, 11)) { ram_viol(r, "RST", dt, RD(r, 11), 1); ram_setq(r, QX); }
        if (now > 0) m->t_rst = now;
        break;
    }
    m->w[c] = 1;
}
static void ram_qthread(uint32_t r, int p) {      // always @(q[..]) dq[..] <= #(TCLK_DO / TCLK_DOP) q[..];
    ram_s *m = &RAM[r];
    wv x = p ? WV(m->q.a >> 16 & 3, m->q.b >> 16 & 3) : WV(m->q.a & 0xffff, m->q.b & 0xffff);
    nba((uint64_t)RD(r, p), K_RAMDQ, r * 2 + p, x.a | x.b << 16);
    m->qw[p] = 1;
}
static void ram_dq(uint32_t a, uint32_t packed) {   // the NBA onto dq: the output nets follow (assign {DOP.., DO..} = dq)
    uint32_t r = a >> 1, p = a & 1, n = p ? 2 : 16, b0 = p ? 16 : 0;
    wv x = WV(packed & 0xffff, packed >> 16);
    for (uint32_t i = 0; i < n; i++) { uint32_t s = ram_outs[r * 18 + b0 + i]; if (s != 0xffffffffu) set_sig(s, wbit(x, (int)i)); }
}
static void ram_init(void) {
    RAM = calloc(N_RAM ? N_RAM : 1, sizeof(ram_s));
    for (uint32_t r = 0; r < N_RAM; r++) {
        ram_s *m = &RAM[r];
        for (int c = 0; c < RC_N; c++) { m->cv[c] = ram_cls(r, c); m->w[c] = 1; }
        m->q = WV(ram_initv[r], 0); m->qs[0] = WV(m->q.a & 0xffff, 0); m->qs[1] = WV(m->q.a >> 16 & 3, 0); m->qw[0] = m->qw[1] = 1;
        m->a_now = m->a_old = m->e_a = WV(0x3fff, 0x3fff);
        m->ckp = m->ckdef = VX;
    }
}
static void ram_init_outputs(void) {   // initial dq = INIT_A: the output nets at time 0
    for (uint32_t r = 0; r < N_RAM; r++)
        for (uint32_t i = 0; i < 18; i++) { uint32_t s = ram_outs[r * 18 + i]; if (s != 0xffffffffu) set_sig(s, (ram_initv[r] >> i) & 1); }
}

// ------------------------------------------------------------------------------------------- runt monitor (runt_mon.v)
#if RM_N > 0
#define RMN RM_N
#else
#define RMN 1
#endif
static const uint64_t RM_BIG = 1ULL << 60;
static int rm_t1, rm_t2, rm_t3, rm_maxl, rm_nl, rm_batch;
static uint64_t rm_tl[RMN], rm_tf[RMN], rm_mn[RMN], rm_ts[RMN];
static uint8_t rm_pv[RMN], rm_cv[RMN], rm_w[RMN], rb_w = 1; static v4 rb_q = V0;
static int32_t rm_c1[RMN], rm_c2[RMN], rm_c3[RMN], rm_ch[RMN], rm_cl[RMN], rm_cx[RMN];
static inline uint8_t rm_enc(v4 v) { return v == V0 ? 0 : v == V1 ? 1 : 2; }
static void rm_edge(uint32_t k, uint8_t nv, uint64_t te) {
    if (nv == rm_cv[k]) return;
    if (rm_pv[k] != 2 && nv == rm_pv[k]) {
        uint64_t w = te - rm_tl[k];
        if (rm_cv[k] != 2 && w < rm_mn[k]) rm_mn[k] = w;
        if (w < (uint64_t)(int64_t)rm_t3) {
            if (rm_cv[k] == 2) rm_cx[k]++;
            else {
                rm_c3[k]++;
                if (w < (uint64_t)(int64_t)rm_t2) rm_c2[k]++;
                if (w < (uint64_t)(int64_t)rm_t1) rm_c1[k]++;
                if (rm_cv[k] == 1) rm_ch[k]++; else rm_cl[k]++;
            }
            if (rm_tf[k] == 0) rm_tf[k] = rm_tl[k];
            if (rm_nl < rm_maxl) {
                rm_nl++;
                printf("RUNT t=%llu k=%u w=%llu lvl=%s %s\n", (unsigned long long)rm_tl[k], k, (unsigned long long)w,
                       rm_cv[k] == 1 ? "1" : rm_cv[k] == 0 ? "0" : "x", rm_nm[k]);
            }
        }
    }
    rm_pv[k] = rm_cv[k]; rm_cv[k] = nv; rm_tl[k] = te;
}
static void rm_report(int b) {
#if RM_N > 0
    int32_t a1 = 0, a2 = 0, a3 = 0, ax = 0, hit = 0; uint64_t ma = RM_BIG;
    char bs[16]; if (b < 0) strcpy(bs, "end"); else snprintf(bs, sizeof bs, "%d", b);
    for (uint32_t k = 0; k < RM_N; k++) {
        a1 += rm_c1[k]; a2 += rm_c2[k]; a3 += rm_c3[k]; ax += rm_cx[k];
        if (rm_mn[k] < ma) ma = rm_mn[k];
        if (rm_c3[k] + rm_cx[k] > 0) {
            hit++;
            printf("RUNTMON batch=%s k=%u n1=%d n2=%d n3=%d hi=%d lo=%d x=%d min=%llu first=%llu %s\n", bs, k, rm_c1[k], rm_c2[k],
                   rm_c3[k], rm_ch[k], rm_cl[k], rm_cx[k], (unsigned long long)(rm_mn[k] == RM_BIG ? 0 : rm_mn[k]),
                   (unsigned long long)rm_tf[k], rm_nm[k]);
        }
    }
    for (uint32_t c = 0; c < RM_NC; c++) {
        int32_t cnn = 0, chit = 0, cn3 = 0; uint64_t cmin = RM_BIG;
        for (uint32_t k = 0; k < RM_N; k++) if (rm_ck[k] == c) {
            cnn++; cn3 += rm_c3[k] + rm_cx[k]; if (rm_c3[k] + rm_cx[k] > 0) chit++;
            if (rm_mn[k] < cmin) cmin = rm_mn[k];
        }
        int32_t im = (cmin == RM_BIG) ? -1 : (int32_t)cmin;
        printf("RUNTCLS batch=%s cls=%s nets=%d hit=%d n3=%d minall=%d\n", bs, rm_cn[c], cnn, chit, cn3, im);
    }
    int32_t im = (ma == RM_BIG) ? -1 : (int32_t)ma;
    printf("RUNTSUM batch=%s nets=%u t1=%d t2=%d t3=%d n1=%d n2=%d n3=%d x=%d hit=%d minall=%d tloopmax=%d\n", bs, RM_N, rm_t1,
           rm_t2, rm_t3, a1, a2, a3, ax, hit, im, DLY[DB_RMON]);
#else
    (void)b;
#endif
}
static void rm_init(void) {
#if RM_N > 0
    rm_t1 = 150; rm_t2 = 500; rm_t3 = 1000; rm_maxl = 100; rm_nl = 0; rm_batch = 0;
    pa_int("RUNT_T1", &rm_t1); pa_int("RUNT_T2", &rm_t2); pa_int("RUNT_T3", &rm_t3);
    int win = 150; pa_int("META_WIN", &win);
    if (rm_t3 == 0) rm_t3 = DLY[DB_RMON] + win / 2 + 3 * (win / 4);
    pa_int("RUNT_MAXLINES", &rm_maxl);
    for (uint32_t k = 0; k < RM_N; k++) { rm_tl[k] = 0; rm_tf[k] = 0; rm_mn[k] = RM_BIG; rm_pv[k] = 2; rm_cv[k] = 2; rm_w[k] = 1; }
    printf("RUNTMON setup nets=%u t1=%d t2=%d t3=%d tloopmax=%d (cells/gls/ps/gen_runt_mon.py)\n", RM_N, rm_t1, rm_t2, rm_t3, DLY[DB_RMON]);
    int tend = 0;
    if (pa_int("TEND", &tend) && tend > 0) sched((uint64_t)tend * 1000 - 1, QA, K_RMEND, 0, 0);
#endif
}

// ------------------------------------------------------------------------------------------- DSP48E1 (prims.v, g_comb/g_mult)
// The combinational multiply P = Z + A*B, functor for functor as vvp 12 compiles prims.v's continuous assigns:
// concat / BUFZ / extend/s / arith (mult, sum) propagate at once, every `.part` (vvp_fun_part_sa) defers its output
// to an ACTIVE event and coalesces (sends its latest value when it runs), every output BIT has its own modpath
// functor (delay.cc: delay = min over the sources with the latest wake time, from that wake time, never cancelled,
// the event sends the modpath's latest value).  Fanout orders are vvp's link orders for prims.v (postponed links in
// file order, then the parse-time ones reversed): a_used -> [ACOUT parts, ma part]; b_used -> [mult, BCOUT parts];
// mult -> [m[42] part, sum]; p -> [PCOUT parts 0..47, P parts 0..47]; m[42] -> sext bits 47..43; pcin -> [pcin[47:17]
// part, pcin[47] part]; pcin[47] -> z bits 47..31.  ZMUX 0/1/5, ACASC 0/1 only (ext.dsp_cells refuses the rest).
#define DSP_NIN 233
#define DSP_NOUT 144
enum { DG_A, DG_ACIN, DG_B, DG_C, DG_PCIN, DG_OPMODE, DG_ALUMODE, DG_CARRYINSEL, DG_CARRYIN, DG_CLK, DG_D, DG_BCIN };
static const uint8_t dsp_gw[12] = {30, 30, 18, 48, 48, 7, 4, 3, 1, 1, 25, 18};
enum { DP_MA = 144, DP_M42 = 145, DP_PCLO = 146, DP_PCHI = 147 };
typedef struct { uint64_t v, x; } w64;   // per bit: v = code & 1, x = code >> 1 (V0 (0,0) V1 (1,0) VX (0,1) VZ (1,1))
static inline v4 w64b(w64 w, int i) { return (v4)(((w.v >> i) & 1) | ((w.x >> i) & 1) << 1); }
static inline void w64s(w64 *w, int i, v4 c) { uint64_t m = 1ULL << i; w->v = (w->v & ~m) | ((uint64_t)(c & 1) << i); w->x = (w->x & ~m) | ((uint64_t)(c >> 1) << i); }
#define M64(n) ((n) == 64 ? ~0ULL : ((1ULL << (n)) - 1))
typedef struct {
    uint64_t wake[12];
    w64 ain, acin, b, pcin;        // the input concats
    w64 ma; uint8_t ma_p;          // .part a_used[24:0]
    w64 mula, mulb;                // the mult's operands before extend/s (25 / 18 bits)
    w64 m;                         // the mult's last output, as held by concat {sext, m}
    uint8_t m42, m42_p;            // .part m[42]
    uint8_t sx[5];                 // the {5{m[42]}} concat (sx[j] = p bit 43+j)
    w64 z;                         // the sum's port 0
    w64 pclo; uint8_t pclo_p, pchi, pchi_p;   // ZMUX=5: .part pcin[47:17], .part pcin[47]
    uint8_t ov[DSP_NOUT], op[DSP_NOUT], cur[DSP_NOUT];   // output bit parts (value, pending), modpath cur
} dsp_s;
static dsp_s *DSPS;
static uint8_t dsp_pg[DSP_NIN], dsp_pb[DSP_NIN];   // pin -> group, bit
static uint64_t n_dsp_ev, n_dsp_mp, n_dsp_kind[5], n_dsp_clip, n_dsp_multi, n_dsp_wg[12];   // GENSIM_STATS
static inline int32_t DD(uint32_t k, int g, int og) { return DLY[DB_DSP + k * 48 + g * 4 + og]; }
static void dsp_opart(uint32_t k, int o, v4 c) {
    dsp_s *d = &DSPS[k];
    if (dsp_outs[k * DSP_NOUT + o] == 0xffffffffu) return;     // unconnected: its part / modpath events are no-ops
    if (d->ov[o] == c) return;
    d->ov[o] = c;
    if (!d->op[o]) { d->op[o] = 1; push_act(K_DSPP, k * 256 + o, 0); }
}
static void dsp_modpath(uint32_t k, int o, v4 c) {    // vvp_fun_modpath::recv_vec4 for one output bit
    dsp_s *d = &DSPS[k];
    if (d->cur[o] == c) return;
    int og = o < 48 ? 0 : o < 96 ? 1 : o < 126 ? 2 : 3;
    uint64_t W = 0;
    for (int g = 0; g < 12; g++) if (d->wake[g] > W) W = d->wake[g];
    int64_t dm = -1;
    for (int g = 0; g < 12; g++) if (d->wake[g] == W) { int32_t x = DD(k, g, og); if (dm < 0 || x < dm) dm = x; }
    uint64_t t = W + (uint64_t)dm, dl = t > now ? t - now : 0;
    d->cur[o] = c; n_dsp_mp++;
    { int nc = 0; for (int g = 0; g < 12; g++) if (d->wake[g] == W) { nc++; n_dsp_wg[g]++; } if (nc > 1) n_dsp_multi++; if (!dl) n_dsp_clip++; }
    sched(now + dl, QA, K_DSPO, k * 256 + o, 0);
}
static void dsp_sum(uint32_t k) {      // vvp_arith_sum, then p -> [PCOUT parts, P parts]
    dsp_s *d = &DSPS[k];
    w64 ob = d->m;
    for (int j = 0; j < 5; j++) w64s(&ob, 43 + j, d->sx[j]);
    w64 p;
    if ((d->z.x & M64(48)) || (ob.x & M64(48))) { p.v = 0; p.x = M64(48); }
    else { p.v = (d->z.v + ob.v) & M64(48); p.x = 0; }
    for (int j = 0; j < 48; j++) dsp_opart(k, 48 + j, w64b(p, j));
    for (int j = 0; j < 48; j++) dsp_opart(k, j, w64b(p, j));
}
static void dsp_mult(uint32_t k) {     // extend/s 43 both operands, vvp_arith_mult, then m -> [m[42] part, concat -> sum]
    dsp_s *d = &DSPS[k];
    w64 m;
    if ((d->mula.x & M64(25)) || (d->mulb.x & M64(18))) { m.v = 0; m.x = M64(43); }
    else {
        int64_t a = (int64_t)(d->mula.v << 39) >> 39, b = (int64_t)(d->mulb.v << 46) >> 46;
        m.v = (uint64_t)(a * b) & M64(43); m.x = 0;
    }
    v4 c42 = w64b(m, 42);
    if (c42 != d->m42) { d->m42 = c42; if (!d->m42_p) { d->m42_p = 1; push_act(K_DSPP, k * 256 + DP_M42, 0); } }
    d->m = m;
    dsp_sum(k);
}
static void dsp_aused(uint32_t k) {    // a_used -> [ACOUT parts, ma part]
    dsp_s *d = &DSPS[k];
    w64 au = (dsp_cfg[k] >> 4) ? d->acin : d->ain;
    for (int j = 0; j < 30; j++) dsp_opart(k, 96 + j, w64b(au, j));
    w64 ma = {au.v & M64(25), au.x & M64(25)};
    if (ma.v != d->ma.v || ma.x != d->ma.x) { d->ma = ma; if (!d->ma_p) { d->ma_p = 1; push_act(K_DSPP, k * 256 + DP_MA, 0); } }
}
static void dsp_in(uint32_t k, uint32_t i, v4 v) {   // an input pin's var changed (srcs first: every output path is deferred)
    dsp_s *d = &DSPS[k];
    int g = dsp_pg[i], bit = dsp_pb[i];
    d->wake[g] = now;
    int zm = dsp_cfg[k] & 15, ac = dsp_cfg[k] >> 4;
    switch (g) {
    case DG_A: w64s(&d->ain, bit, v); if (!ac) dsp_aused(k); break;
    case DG_ACIN: w64s(&d->acin, bit, v); if (ac) dsp_aused(k); break;
    case DG_B:
        w64s(&d->b, bit, v);
        d->mulb = d->b; dsp_mult(k);
        for (int j = 0; j < 18; j++) dsp_opart(k, 126 + j, w64b(d->b, j));
        break;
    case DG_PCIN:
        w64s(&d->pcin, bit, v);
        if (zm == 1) { d->z = d->pcin; dsp_sum(k); }
        else if (zm == 5) {
            w64 lo = {(d->pcin.v >> 17) & M64(31), (d->pcin.x >> 17) & M64(31)};
            if (lo.v != d->pclo.v || lo.x != d->pclo.x) { d->pclo = lo; if (!d->pclo_p) { d->pclo_p = 1; push_act(K_DSPP, k * 256 + DP_PCLO, 0); } }
            v4 hi = w64b(d->pcin, 47);
            if (hi != d->pchi) { d->pchi = hi; if (!d->pchi_p) { d->pchi_p = 1; push_act(K_DSPP, k * 256 + DP_PCHI, 0); } }
        }
        break;
    default: break;     // C, OPMODE, ALUMODE, CARRYINSEL, CARRYIN, CLK, D, BCIN: path sources only in this configuration
    }
}
static void dsp_part_run(uint32_t k, uint32_t id) {
    dsp_s *d = &DSPS[k]; n_dsp_ev++; n_dsp_kind[id < DSP_NOUT ? 0 : id - DP_MA + 1]++;
    if (id < DSP_NOUT) { d->op[id] = 0; dsp_modpath(k, id, d->ov[id]); return; }
    switch (id) {
    case DP_MA: d->ma_p = 0; d->mula = d->ma; dsp_mult(k); break;
    case DP_M42: d->m42_p = 0; for (int j = 4; j >= 0; j--) { d->sx[j] = d->m42; dsp_sum(k); } break;
    case DP_PCLO: d->pclo_p = 0; d->z.v = (d->z.v & ~M64(31)) | d->pclo.v; d->z.x = (d->z.x & ~M64(31)) | d->pclo.x; dsp_sum(k); break;
    case DP_PCHI: d->pchi_p = 0; for (int b = 47; b >= 31; b--) { w64s(&d->z, b, d->pchi); dsp_sum(k); } break;
    }
}
static void dsp_init(void) {   // every input x (the ICBUF vars' `o = 1'bx`); the constant pins arrive as set_sig at time 0
    if (!N_DSP) return;
    DSPS = calloc(N_DSP, sizeof(dsp_s));
    for (int g = 0, i = 0; g < 12; g++) for (int b = 0; b < dsp_gw[g]; b++, i++) { dsp_pg[i] = g; dsp_pb[i] = b; }
    for (uint32_t k = 0; k < N_DSP; k++) {
        dsp_s *d = &DSPS[k];
        w64 X = {0, ~0ULL};
        d->ain = d->acin = d->b = d->pcin = d->ma = d->mula = d->mulb = d->m = d->pclo = X;
        d->m42 = d->pchi = VX; memset(d->sx, VX, 5);
        if ((dsp_cfg[k] & 15) == 0) { d->z.v = 0; d->z.x = 0; } else d->z = X;
        memset(d->ov, VX, DSP_NOUT); memset(d->cur, VX, DSP_NOUT);
    }
}
