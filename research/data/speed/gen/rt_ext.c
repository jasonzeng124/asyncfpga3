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
    uint8_t xp[RC_N];                          // clk / en / rst: the PIN ^ IS_..._INVERTED functor's evaluation is pending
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
static void ramb_clk_wake(uint32_t r);
static void ram_in_now(uint32_t r, int c);
// clk / en / rst reach their always blocks through `PIN ^ IS_..._INVERTED`, a vvp boolean .functor: vvp does not
// evaluate it when its input changes but schedules the evaluation as an ACTIVE event (logic.cc vvp_fun_boolean_::
// recv_vec4 -> schedule_functor, coalesced while pending), so @(clk) wakes after an @(addr) / @(din) / @(we) woken by a
// change of the same step (their concatenations propagate at once).  The generator woke @(clk) at once.
static void ram_in(uint32_t r, int c) {
    ram_s *m = &RAM[r];
    if (c == RC_CLK || c == RC_EN || c == RC_RST) {
        if (!m->xp[c]) { m->xp[c] = 1; push_act(K_RAMX, r * 8 + c, 0); }
        return;
    }
    ram_in_now(r, c);
}
static void ram_in_now(uint32_t r, int c) {
    wv x = ram_cls(r, c);
    ram_s *m = &RAM[r];
    if (weq(x, m->cv[c])) return;
    m->cv[c] = x;
    if (c == RC_CLK && ramb_idx[r] != 255) { ramb_clk_wake(r); return; }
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
    n_ramb18++, printf("RAMB18 %s VIOLATION tb_ps.dut.%s.viol %s at %llu (input moved %d ps %s the edge, needs %d ps)\n", hold ? "HOLD" : "SETUP",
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
        if (!clean) n_ramb18++, printf("RAMB18 CLOCK tb_ps.dut.%s went %c -> %c at %llu: treated as a possible edge\n", RAM_NAME[r],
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
static void ramb_init(void);
static void ram_init(void) {
    ramb_init();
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

// ------------------------------------------------------------------------------------------- RAMB18E1 port B (stage 5)
// prims.v's `portb` generate block (PORTB = 1: bd_mem2p's write-only port B): the @(clkb) edge block (windows,
// collision with port A's last access, the write), the four @(addrb) / @(dinb) / @(web) / @(enb) hold blocks, and port
// A's collision block `always @(clk)` (port A after a port B write: q <= x, mem <= x by NBA).  iverilog merges that
// @(clk) with port A's own edge block into one event whose wait list reverses on each wake (stage 4's ICBUF rule):
// on the 1st, 3rd, ... wake the collision block runs first (it still sees port A's previous ckp), on the 2nd, 4th, ...
// port A's block runs first (checked on prims.v with vvp 12: stage5/ramb_order.v).  clkb / enb are PIN ^ IS_.._INVERTED
// one ACTIVE event late, as vvp evaluates a boolean .functor (port A's clk / en / rst likewise, by K_RAMX: gen_prim's
// fix_vvp_functor_order; ramb_clk_wake runs from ram_in_now, after that deferred XOR, as both @(clk) blocks wait on it).
enum { RB_CLK, RB_ADDR, RB_DIN, RB_WE, RB_EN, RB_N };
static const int rb_off[RB_N + 1] = {0, 1, 15, 33, 37, 38};
typedef struct {
    wv cv[RB_N]; uint8_t w[RB_N], wcol;
    uint64_t tb_addr, tb_di, tb_we, tb_en, tb_ck, tb_wr;
    wv b_now, b_old, eb_a, wb_a;
    uint8_t eb_valid, eb_wr, eb_en;
    v4 ckpb, ckdefb;
    uint32_t nck;                 // wakes of the merged @(clk) event
    uint8_t xp[2];                // the clkb / enb XOR functors' evaluation pending
} ramb_s;
static ramb_s *RB;
#define RBD(r, k) (DLY[DB_RAMB + ramb_idx[r] * 8 + (k)])   // TSU_ADDRB THD_ADDRB TSU_DIB THD_DIB TSU_WEB THD_WEB TSU_ENB THD_ENB
static wv ramb_cls(uint32_t r, int c) {
    uint32_t k = ramb_idx[r];
    wv x = {0, 0};
    for (int i = rb_off[c]; i < rb_off[c + 1]; i++) {
        uint32_t s = ramb_pin[k * 38 + i];
        wv b = (s == 0xffffffffu) ? WV(0, 1) : v4w(val[s]);
        x.a |= b.a << (i - rb_off[c]); x.b |= b.b << (i - rb_off[c]);
    }
    int inv = c == RB_CLK ? (ramb_inv[k] & 1) : c == RB_EN ? (ramb_inv[k] >> 1 & 1) : -1;
    if (inv >= 0) x = x.b ? WV(1, 1) : WV(x.a ^ (uint32_t)inv, 0);
    return x;
}
static void ramb_in_now(uint32_t r, int c);
static void ramb_in(uint32_t r, int c) {   // clkb / enb: PIN ^ IS_..._INVERTED is a vvp boolean .functor, evaluated one ACTIVE
    ramb_s *b = &RB[r];                    // event later (coalesced while pending), so @(clkb) wakes after an @(web) of the
    if (c == RB_CLK || c == RB_EN) {       // same step (harness: SETUP, not HOLD, for a WEB change in the edge's ps)
        int k = c == RB_CLK ? 0 : 1;
        if (!b->xp[k]) { b->xp[k] = 1; push_act(K_RAMB, r * 16 + 8 + k, 0); }
        return;
    }
    ramb_in_now(r, c);
}
static void ramb_in_now(uint32_t r, int c) {
    ramb_s *b = &RB[r];
    wv x = ramb_cls(r, c);
    if (weq(x, b->cv[c])) return;
    b->cv[c] = x;
    if (b->w[c]) { b->w[c] = 0; push_act(K_RAMB, r * 16 + c, 0); }
}
static void ramb_clk_wake(uint32_t r) {     // the merged @(clk): [collision, port A] on odd wakes, [port A, collision] on even
    ram_s *m = &RAM[r]; ramb_s *b = &RB[r];
    int a = m->w[RC_CLK], cl = b->wcol;
    if (!a && !cl) return;
    b->nck++;
    if (b->nck & 1) { if (cl) { b->wcol = 0; push_act(K_RAMB, r * 16 + 5, 0); } if (a) { m->w[RC_CLK] = 0; push_act(K_RAMT, r * 8 + RC_CLK, 0); } }
    else { if (a) { m->w[RC_CLK] = 0; push_act(K_RAMT, r * 8 + RC_CLK, 0); } if (cl) { b->wcol = 0; push_act(K_RAMB, r * 16 + 5, 0); } }
}
static void wv_hex(char *o, wv x, int n) {   // %0h of an n-bit 4-state value, as vvp prints it
    char t[32]; int k = 0;
    for (int i = 0; i < n; i += 4) {
        int w = n - i < 4 ? n - i : 4; uint32_t m = (1u << w) - 1, a = (x.a >> i) & m, bb = (x.b >> i) & m;
        if (!bb) t[k++] = "0123456789abcdef"[a];
        else if (bb == m && a == m) t[k++] = 'x';
        else if (bb == m && !a) t[k++] = 'z';
        else t[k++] = (a & bb) ? 'X' : 'Z';
    }
    while (k > 1 && t[k - 1] == '0') k--;
    for (int i = 0; i < k; i++) o[i] = t[k - 1 - i];
    o[k] = 0;
}
static inline int ad_eq(wv x, wv y) { return ((x.a >> 4) & 0x3ff) == ((y.a >> 4) & 0x3ff) && ((x.b >> 4) & 0x3ff) == ((y.b >> 4) & 0x3ff); }  // [13:4] ===
static void ramb_clk(uint32_t r) {
    ram_s *m = &RAM[r]; ramb_s *b = &RB[r];
    v4 clkb = wbit(b->cv[RB_CLK], 0);
    wv addrb = b->cv[RB_ADDR], dinb = b->cv[RB_DIN], web = b->cv[RB_WE], enb = b->cv[RB_EN];
    int cleanb = (b->ckpb == V0 && clkb == V1);
    if (cleanb || (b->ckpb == V0 && clkb != V0) || (b->ckdefb == V1 && b->ckpb != V0 && b->ckpb != V1 && clkb == V1)) {
        b->tb_ck = now;
        int vab = RBD(r, 0) > 0 && b->tb_addr > 0 && now - b->tb_addr < (uint64_t)RBD(r, 0);
        int vdb = RBD(r, 2) > 0 && b->tb_di > 0 && now - b->tb_di < (uint64_t)RBD(r, 2) && ne0(web);
        int vwb = RBD(r, 4) > 0 && b->tb_we > 0 && now - b->tb_we < (uint64_t)RBD(r, 4);
        int veb = RBD(r, 6) > 0 && b->tb_en > 0 && now - b->tb_en < (uint64_t)RBD(r, 6);
        if (vab) ram_viol(r, "DDRB", now - b->tb_addr, RBD(r, 0), 0);    // prims.v's cls is 4 characters: "ADDRB" -> "DDRB"
        if (vdb) ram_viol(r, "DIB", now - b->tb_di, RBD(r, 2), 0);
        if (vwb) ram_viol(r, "WEB", now - b->tb_we, RBD(r, 4), 0);
        if (veb) ram_viol(r, "ENB", now - b->tb_en, RBD(r, 6), 0);
        if (!cleanb) n_ramb18++, printf("RAMB18 CLOCK tb_ps.dut.%s.portb port B went %c -> %c at %llu: treated as a possible edge\n", RAM_NAME[r],
                            "01xz"[b->ckpb], "01xz"[clkb], (unsigned long long)now);
        int mayb = ne0(web) && !eqc(enb, 0);
        b->eb_valid = 1; b->eb_wr = mayb; b->eb_en = !eqc(enb, 0); b->eb_a = addrb;
        if (mayb && m->t_ck > 0 && now - m->t_ck < (uint64_t)RD(r, 0) && ad_eq(addrb, m->e_a)) {
            char h[8]; wv_hex(h, WV(addrb.a >> 4 & 0x3ff, addrb.b >> 4 & 0x3ff), 10);
            n_ramb18++, printf("RAMB18 COLLISION tb_ps.dut.%s.portb port B write after a port A access of word %s, %llu ps apart (< %d) at %llu\n",
                   RAM_NAME[r], h, (unsigned long long)(now - m->t_ck), RD(r, 0), (unsigned long long)now);
            ram_setq(r, QX);
            if (m->e_wr) ram_poison(m, addrb);
        }
        if (eqc(enb, 0) && !veb && cleanb) {
            ;
        } else if (!cleanb || vab || vdb || vwb || veb || !eqc(enb, 1) || (ne0(web) && !eqc(web, 15)) || ((addrb.b >> 4) & 0x3ff)) {
            if (mayb) { ram_poison(m, addrb); if (vab) ram_poison(m, b->b_old); }
        } else if (eqc(web, 15)) {
            uint32_t i = (addrb.a >> 4) & 0x3ff;
            m->ma[i] = dinb.a; m->mb[i] = dinb.b;
            b->tb_wr = now; b->wb_a = addrb;
        }
    }
    b->ckpb = clkb;
    if (clkb == V0 || clkb == V1) b->ckdefb = clkb;
}
static void ramb_col(uint32_t r) {     // port A's collision block (runs beside port A's edge block, see ramb_clk_wake)
    ram_s *m = &RAM[r]; ramb_s *b = &RB[r];
    v4 clk = wbit(m->cv[RC_CLK], 0);
    wv addr = m->cv[RC_ADDR], we = m->cv[RC_WE], en = m->cv[RC_EN];
    if (m->ckp == V0 && clk != V0 && b->tb_wr > 0 && now - b->tb_wr < (uint64_t)RD(r, 0) && ad_eq(addr, b->wb_a) && !eqc(en, 0)) {
        char h[8]; wv_hex(h, WV(addr.a >> 4 & 0x3ff, addr.b >> 4 & 0x3ff), 10);
        n_ramb18++, printf("RAMB18 COLLISION tb_ps.dut.%s.portb port A access after a port B write of word %s, %llu ps apart (< %d) at %llu\n",
               RAM_NAME[r], h, (unsigned long long)(now - b->tb_wr), RD(r, 0), (unsigned long long)now);
        nba(0, K_RAMB, r * 16 + 6, 0);
        if (ne0(we)) nba(0, K_RAMB, r * 16 + 7, (addr.a >> 4) & 0x3ff);   // addr[13:4] is defined here (=== a written word)
    }
    b->wcol = 1;
}
static void ramb_run(uint32_t r, int k, uint32_t arg) {
    ram_s *m = &RAM[r]; ramb_s *b = &RB[r];
    uint64_t dt = now - b->tb_ck;
    switch (k) {
    case RB_CLK: ramb_clk(r); break;
    case RB_ADDR: {
        wv addrb = b->cv[RB_ADDR];
        if (b->eb_valid && b->eb_wr && RBD(r, 1) > 0 && dt < (uint64_t)RBD(r, 1)) { ram_viol(r, "DDRB", dt, RBD(r, 1), 1); ram_poison(m, b->eb_a); ram_poison(m, addrb); }
        b->b_old = b->b_now; b->b_now = addrb;
        if (now > 0) b->tb_addr = now;
        break; }
    case RB_DIN:
        if (b->eb_valid && b->eb_wr && RBD(r, 3) > 0 && dt < (uint64_t)RBD(r, 3)) { ram_viol(r, "DIB", dt, RBD(r, 3), 1); ram_poison(m, b->eb_a); }
        if (now > 0) b->tb_di = now;
        break;
    case RB_WE:
        if (b->eb_valid && b->eb_en && RBD(r, 5) > 0 && dt < (uint64_t)RBD(r, 5)) { ram_viol(r, "WEB", dt, RBD(r, 5), 1); ram_poison(m, b->eb_a); }
        if (now > 0) b->tb_we = now;
        break;
    case RB_EN:
        if (b->eb_valid && RBD(r, 7) > 0 && dt < (uint64_t)RBD(r, 7)) { ram_viol(r, "ENB", dt, RBD(r, 7), 1); if (b->eb_wr) ram_poison(m, b->eb_a); }
        if (now > 0) b->tb_en = now;
        break;
    case 5: ramb_col(r); return;
    case 6: ram_setq(r, QX); return;                                   // q <= 18'bx
    case 7: m->ma[arg] = 0x3ffff; m->mb[arg] = 0x3ffff; return;        // mem[addr[13:4]] <= 18'bx
    case 8: b->xp[0] = 0; ramb_in_now(r, RB_CLK); return;             // the clkb XOR functor evaluates
    case 9: b->xp[1] = 0; ramb_in_now(r, RB_EN); return;              // the enb XOR functor evaluates
    }
    b->w[k] = 1;
}
static void ramb_init(void) {
    RB = calloc(N_RAM ? N_RAM : 1, sizeof(ramb_s));
    for (uint32_t r = 0; r < N_RAM; r++) {
        if (ramb_idx[r] == 255) continue;
        ramb_s *b = &RB[r];
        for (int c = 0; c < RB_N; c++) { b->cv[c] = ramb_cls(r, c); b->w[c] = 1; }
        b->wcol = 1;
        b->b_now = b->b_old = b->eb_a = b->wb_a = WV(0x3fff, 0x3fff);
        b->ckpb = b->ckdefb = VX;
    }
}

// ------------------------------------------------------------------------------------------- kernel window (kwin_mon.v)
// cells/gls/ps/gen_kwin_mon.py's three always blocks: `always @(start) if (start === 1) begin t0 = $time; armed = 1; end`,
// `always @(done) if (done === 1) begin $display(KWIN ...); n = n + 1; armed = 0; t1 = $time; up = 1; acked = 0; end
//  else if (done === 0 && up) begin $display(KWTAIL ...); up = 0; end` and
// `always @(ack) if (ack === 1 && up && !acked) begin ta = $time; acked = 1; end`.  Each is one thread waiting on its net
// (kw_w): a change wakes it once (an ACTIVE event, as vvp schedules the thread), and it reads the net when it runs.
static uint8_t kw_w[3] = {1, 1, 1}, kw_armed, kw_up, kw_acked; static uint64_t kw_t0, kw_t1, kw_ta; static int32_t kw_n;
static void kw_run(uint32_t k) {
    kw_w[k] = 1;
    if (!KW_ON) return;
    v4 v = val[kw_net[k]];
    if (k == 0) { if (v == V1) { kw_t0 = now; kw_armed = 1; } return; }
    if (k == 2) { if (v == V1 && kw_up && !kw_acked) { kw_ta = now; kw_acked = 1; } return; }
    if (v == V1) {
        if (kw_armed) printf("KWIN call=%d req=%llu done=%llu win=%llu\n", kw_n, (unsigned long long)kw_t0, (unsigned long long)now,
                             (unsigned long long)(now - kw_t0));
        else printf("KWIN call=%d req=none done=%llu\n", kw_n, (unsigned long long)now);
        kw_n++; kw_armed = 0; kw_t1 = now; kw_up = 1; kw_acked = 0;
    } else if (v == V0 && kw_up) {
        if (kw_acked) printf("KWTAIL call=%d done=%llu ack=%llu donef=%llu tail=%llu rtz=%llu\n", kw_n - 1, (unsigned long long)kw_t1,
                             (unsigned long long)kw_ta, (unsigned long long)now, (unsigned long long)(now - kw_t1),
                             (unsigned long long)(now - kw_ta));
        else printf("KWTAIL call=%d done=%llu ack=none donef=%llu tail=%llu\n", kw_n - 1, (unsigned long long)kw_t1,
                    (unsigned long long)now, (unsigned long long)(now - kw_t1));
        kw_up = 0;
    }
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
// part, pcin[47] part]; pcin[47] -> z bits 47..31.  ZMUX 0/1/5, ACASC 0/1, BCASC 0/1 (stage 6: b_used = the bcin
// concat, the same graph) only (ext.dsp_cells refuses the rest).
// Stage 7, DPORT = 1 (prims.v g_dport, USE_DPORT = TRUE with INMODE = 00100; stage7_dport/dp_t1.v's graph): the .part
// a_used[24:0] (a_pre, deferred as before) and the d_in concat (at once) are the two ports of an .arith/sum 25
// (vvp_arith_sum: any x / z bit in either operand gives all x; else the 25-bit wrapping sum), which propagates at once
// to the multiplier's extend/s, so ma = d_in + a_pre takes the place of ma = a_used[24:0]:
// d_in -> [sum]; a_pre -> [sum]; sum -> [extend/s -> mult].  D stays a specify source like every input group.
#define DSP_NIN 233
#define DSP_NOUT 144
enum { DG_A, DG_ACIN, DG_B, DG_C, DG_PCIN, DG_OPMODE, DG_ALUMODE, DG_CARRYINSEL, DG_CARRYIN, DG_CLK, DG_D, DG_BCIN };
static const uint8_t dsp_gw[12] = {30, 30, 18, 48, 48, 7, 4, 3, 1, 1, 25, 18};
enum { DP_MA = 144, DP_M42 = 145, DP_PCLO = 146, DP_PCHI = 147 };
#define DSP_REGF 0x20      // dsp_cfg: prims.v's g_reg branch (stage 5)
#define DSP_PREGF 0x40     // dsp_cfg: PREG = 1
#define DSP_B0F 0x80       // dsp_cfg: BREG = BCASCREG = 0 (stage 5b): b2 = b_used, no B register
#define DSP_BCASCF 0x100   // dsp_cfg: BCASC = 1: b_used = BCIN (stage 5b: registered cells; stage 6: combinational ones)
#define DSP_DPORTF 0x200   // dsp_cfg: DPORT = 1 (stage 7, combinational cells only): mult's A operand = d_in + a_used[24:0]
#define DSP_MREGF 0x400    // dsp_cfg: MREG = 1 (stage 7, registered cells only): mv = the var mr, loaded from rm at the edge
enum { RN_BASE = 160, RN_RMA = 160, RN_M42, RN_XOR1, RN_XOR2, RN_ANDXZ, RN_OR1, RN_OR2, RN_CYP, RN_PCHI, RN_PCLO,
       RN_TANY, RN_TPOS, RN_NA2, RN_NB2, RN_NP, RN_NQ, RN_NM };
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
    w64 dd, apre;                  // stage 7 (DPORT): the sum's ports, the d_in concat and the a_pre part's last output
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
static void dsp_preadd(uint32_t k) {   // stage 7: .arith/sum 25 (d_in, a_pre) -> extend/s -> mult, at once
    dsp_s *d = &DSPS[k];
    if ((d->dd.x | d->apre.x) & M64(25)) { d->mula.v = 0; d->mula.x = M64(25); }
    else { d->mula.v = (d->dd.v + d->apre.v) & M64(25); d->mula.x = 0; }
    dsp_mult(k);
}
static void dsp_aused(uint32_t k) {    // a_used -> [ACOUT parts, ma part]
    dsp_s *d = &DSPS[k];
    w64 au = (dsp_cfg[k] >> 4 & 1) ? d->acin : d->ain;
    for (int j = 0; j < 30; j++) dsp_opart(k, 96 + j, w64b(au, j));
    w64 ma = {au.v & M64(25), au.x & M64(25)};
    if (ma.v != d->ma.v || ma.x != d->ma.x) { d->ma = ma; if (!d->ma_p) { d->ma_p = 1; push_act(K_DSPP, k * 256 + DP_MA, 0); } }
}
static void rg_in(uint32_t k, uint32_t i, v4 v);
static void dsp_in(uint32_t k, uint32_t i, v4 v) {   // an input pin's var changed (srcs first: every output path is deferred)
    if (dsp_cfg[k] & DSP_REGF) { rg_in(k, i, v); return; }
    dsp_s *d = &DSPS[k];
    int g = dsp_pg[i], bit = dsp_pb[i];
    d->wake[g] = now;
    int zm = dsp_cfg[k] & 15, ac = dsp_cfg[k] >> 4 & 1;
    switch (g) {
    case DG_A: w64s(&d->ain, bit, v); if (!ac) dsp_aused(k); break;
    case DG_ACIN: w64s(&d->acin, bit, v); if (ac) dsp_aused(k); break;
    case DG_B: case DG_BCIN:
        // b_used is the b_in concat, or the bcin concat with BCASC (stage 6; d->b holds whichever it is); the other
        // concat feeds only its own net: a path source only
        if ((g == DG_BCIN) != !!(dsp_cfg[k] & DSP_BCASCF)) break;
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
    case DG_D:          // stage 7: with DPORT the d_in concat -> the pre-adder sum (at once); else a path source only
        if (dsp_cfg[k] & DSP_DPORTF) { w64s(&d->dd, bit, v); dsp_preadd(k); }
        break;
    default: break;     // C, OPMODE, ALUMODE, CARRYINSEL, CARRYIN, CLK: path sources only in this configuration
    }
}
static void rg_run(uint32_t k, uint32_t id);
static void dsp_part_run(uint32_t k, uint32_t id) {
    if (id >= RN_BASE) { rg_run(k, id); return; }
    dsp_s *d = &DSPS[k]; n_dsp_ev++; n_dsp_kind[id < DSP_NOUT ? 0 : id - DP_MA + 1]++;
    if (id < DSP_NOUT) { d->op[id] = 0; dsp_modpath(k, id, d->ov[id]); return; }
    switch (id) {
    case DP_MA: d->ma_p = 0;
        if (dsp_cfg[k] & DSP_DPORTF) { d->apre = d->ma; dsp_preadd(k); }   // stage 7: a_pre -> the pre-adder sum
        else { d->mula = d->ma; dsp_mult(k); }
        break;
    case DP_M42: d->m42_p = 0; for (int j = 4; j >= 0; j--) { d->sx[j] = d->m42; dsp_sum(k); } break;
    case DP_PCLO: d->pclo_p = 0; d->z.v = (d->z.v & ~M64(31)) | d->pclo.v; d->z.x = (d->z.x & ~M64(31)) | d->pclo.x; dsp_sum(k); break;
    case DP_PCHI: d->pchi_p = 0; for (int b = 47; b >= 31; b--) { w64s(&d->z, b, d->pchi); dsp_sum(k); } break;
    }
}
static void rg_init(void);
static void dsp_init(void) {   // every input x (the ICBUF vars' `o = 1'bx`); the constant pins arrive as set_sig at time 0
    if (!N_DSP) return;
    DSPS = calloc(N_DSP, sizeof(dsp_s));
    for (int g = 0, i = 0; g < 12; g++) for (int b = 0; b < dsp_gw[g]; b++, i++) { dsp_pg[i] = g; dsp_pb[i] = b; }
    for (uint32_t k = 0; k < N_DSP; k++) {
        dsp_s *d = &DSPS[k];
        w64 X = {0, ~0ULL};
        d->ain = d->acin = d->b = d->pcin = d->ma = d->mula = d->mulb = d->m = d->pclo = X;
        d->dd = d->apre = X;
        d->m42 = d->pchi = VX; memset(d->sx, VX, 5);
        if ((dsp_cfg[k] & 15) == 0) { d->z.v = 0; d->z.x = 0; } else d->z = X;
        memset(d->ov, VX, DSP_NOUT); memset(d->cur, VX, DSP_NOUT);
    }
    rg_init();
}

// ------------------------------------------------------------------------------------------- DSP48E1 registered (prims.v g_reg), stage 5
// Dynamatic's mul_4_stage cells: AREG = ACASCREG = BREG = BCASCREG = 1, CREG = MREG = 0, ASEL1 = BSEL1 = 0, A direct,
// XMUX = YMUX = 1 (so y = 0), ALUMODE 0, and (ZMUX, PREG) = (0, 0), (5, 0), (1, 1) or (5, 1) (ext.dsp_cells refuses the rest).
// Stage 7: MREG = 1 (edn_fir's cells: B registered, ZMUX 0, PREG 1).  `mv = MREG ? mr : rm` folds to the var mr itself:
// mult -> [rm net] only, and mr -> [x concat, .part mv[42], mv] in the order the BUFZ mv had (stage7_dport/mreg_t1.v, its
// graph against the same toy with MREG = 0); the edge's NBAs run a2r, b2r, mr, pr; the initialisers end with mr = 0.
// Functor for functor as vvp 12 compiles prims.v's g_reg (iverilog -gspecify, checked on the compiled .vvp of a toy with
// these three cells: stage5/vvpgraph.py), with the fanout orders of vvp's link rule (postponed links in file order, then
// the parse-time ones reversed):
//   a2r -> [amux BUFZ -> .part [24:0] (rma, deferred), acout BUFZ -> ACOUT parts 0..29, a2]
//   b2r -> [rmb BUFZ -> extend/s -> mult (at once), bcout BUFZ -> BCOUT parts]
//   mult -> mv BUFZ -> [x concat -> (XOR1, AND_xy, AND_xz), .part mv[42] (deferred) -> 5 sign bits of x]
//   XOR1 = x ^ y (deferred) -> XOR2 = XOR1 ^ zi (deferred) -> s;  AND_xz = x & zi -> OR1 = AND_xy | AND_xz -> OR2 = OR1 |
//   AND_yz -> .part cy[46:0] (all deferred) -> {cy[46:0], 0};  sum1 = s + that, sum2 = sum1 + 0, alu = BUFZ (at once);
//   zi = zr = 0 (ZMUX 0), pcin (ZMUX 1, at once), or {17{.part pcin[47]}, .part pcin[47:17]} (ZMUX 5; pcin ->
//   [the [47] part, the [47:17] part]);  zi -> [AND_yz, AND_xz, XOR2];
//   p = PREG ? pr : alu -> [PCOUT parts 0..47, P parts 0..47] (dsp_opart, as stage 3);
// y = 0, so AND_xy = AND_yz = 0 always (their events change nothing and are not modelled).  Every deferred functor
// coalesces (scheduled once, reads its inputs when it runs); a boolean / part functor schedules only when its input
// changed.  The two always blocks: `@(clk_i) clk_q <= clk_i` and `@(posedge clk_i) if (clk_q === 0 && clk_i === 1)`,
// whose NBAs run a2r, b2r, pr in that order (a1r / b1r are written too but read by nothing here).  The register
// initialisers (T_137: all registers 0) run at time 0 as an initial thread of the dut.  CE / RST are not specify
// sources; CLK is, so a registered output's delay is TCLK_<out> unless another source woke in the same ps.
typedef struct {
    v4 ctl[12];                    // CEA1 CEA2 CEB1 CEB2 CEC CEM CEP RSTA RSTB RSTC RSTM RSTP (z if unconnected)
    v4 clk, clk_q; uint8_t w_any, w_pos;
    w64 a2r, b2r, pr;
    w64 n_a2, n_b2, n_p; v4 n_q; uint8_t pn[5];   // NBA values in flight (a2r b2r pr clk_q; [4] mr, stage 7)
    w64 rm, mr, n_m;                              // stage 7, MREG = 1: the mult's output (the net rm), the var mr
    w64 rma; uint8_t rma_p; w64 rma_o;            // .part amux[24:0]: value held, pending, value last sent
    w64 m;                                        // the mult's output (43 bits)
    v4 m42; uint8_t m42_p; v4 sx;                 // .part mv[42]: held; the sign bits as x's concat holds them
    w64 x1i; uint8_t x1_p;                        // XOR1 port 0 (x)
    w64 x2a, x2b; uint8_t x2_p;                   // XOR2 ports (XOR1, zi)
    w64 ai, az; uint8_t az_p;                     // AND_xz ports (x, zi)
    w64 o1b; uint8_t o1_p;                        // OR1 port 1 (AND_xz); port 0 = AND_xy = 0
    w64 o2a; uint8_t o2_p;                        // OR2 port 0 (OR1); port 1 = AND_yz = 0
    w64 cyp; uint8_t cyp_p; w64 cyo;              // .part cy[46:0]: held, pending, last sent
    w64 s;                                        // XOR2's output as sum1 holds it
    w64 zr;                                       // zr = zi
    w64 pclo; uint8_t pclo_p; v4 pchi; uint8_t pchi_p;   // ZMUX 5: .part pcin[47:17], .part pcin[47]
    w64 alu;
} rg_s;
static rg_s *RG;
static uint64_t n_rg_ev, n_rg_edge;
#define M25 M64(25)
#define M43 M64(43)
#define M47 M64(47)
#define M48 M64(48)
static inline int weq64(w64 a, w64 b) { return a.v == b.v && a.x == b.x; }
static inline w64 wm(w64 a, uint64_t m) { w64 r = {a.v & m, a.x & m}; return r; }
static inline w64 w_xor(w64 a, w64 b) { uint64_t u = (a.x | b.x) & M48; w64 r = {(a.v ^ b.v) & ~u & M48, u}; return r; }
static inline w64 w_and(w64 a, w64 b) {
    uint64_t a1 = a.v & ~a.x, b1 = b.v & ~b.x, a0 = ~a.v & ~a.x, b0 = ~b.v & ~b.x, one = a1 & b1, zero = a0 | b0;
    w64 r = {one & M48, ~(one | zero) & M48}; return r;
}
static inline w64 w_or(w64 a, w64 b) {
    uint64_t a1 = a.v & ~a.x, b1 = b.v & ~b.x, a0 = ~a.v & ~a.x, b0 = ~b.v & ~b.x, one = a1 | b1, zero = a0 & b0;
    w64 r = {one & M48, ~(one | zero) & M48}; return r;
}
static inline void rg_sched(uint32_t k, uint8_t *p, int id) { if (!*p) { *p = 1; push_act(K_DSPP, k * 256 + id, 0); } }
static void rg_p_out(uint32_t k, w64 p) {          // p -> [PCOUT parts, P parts]
    for (int j = 0; j < 48; j++) dsp_opart(k, 48 + j, w64b(p, j));
    for (int j = 0; j < 48; j++) dsp_opart(k, j, w64b(p, j));
}
static void rg_sum(uint32_t k) {                   // sum1 = s + {cy[46:0], 0}; sum2 = sum1 + 0; alu; p if PREG = 0
    rg_s *r = &RG[k];
    w64 c = {(r->cyo.v << 1) & M48, (r->cyo.x << 1) & M48};
    w64 a;
    if ((r->s.x & M48) || c.x) { a.v = 0; a.x = M48; } else { a.v = (r->s.v + c.v) & M48; a.x = 0; }
    r->alu = a;
    if (!(dsp_cfg[k] & DSP_PREGF)) rg_p_out(k, a);
}
static void rg_x(uint32_t k) {                     // x = {sx x5, m} -> XOR1, (AND_xy), AND_xz
    rg_s *r = &RG[k];
    w64 x = r->m;
    for (int j = 43; j < 48; j++) w64s(&x, j, r->sx);
    if (!weq64(x, r->x1i)) { r->x1i = x; rg_sched(k, &r->x1_p, RN_XOR1); }
    if (!weq64(x, r->ai)) { r->ai = x; rg_sched(k, &r->az_p, RN_ANDXZ); }
}
static void rg_mv(uint32_t k, w64 m) {             // mv -> [x concat, .part mv[42]]
    rg_s *r = &RG[k];
    r->m = m;
    rg_x(k);
    v4 c42 = w64b(m, 42);
    if (c42 != r->m42) { r->m42 = c42; rg_sched(k, &r->m42_p, RN_M42); }
}
static void rg_mult(uint32_t k) {                  // extend/s both, mult -> [mv BUFZ (MREG = 0), rm]
    rg_s *r = &RG[k];
    w64 m;
    if ((r->rma_o.x & M25) || (r->b2r.x & M64(18))) { m.v = 0; m.x = M43; }
    else {
        int64_t a = (int64_t)(r->rma_o.v << 39) >> 39, b = (int64_t)(r->b2r.v << 46) >> 46;
        m.v = (uint64_t)(a * b) & M43; m.x = 0;
    }
    r->rm = m;
    if (!(dsp_cfg[k] & DSP_MREGF)) rg_mv(k, m);    // stage 7: with MREG = 1 the mult drives the net rm alone (read by the edge)
}
static void rg_set_mr(uint32_t k, w64 v) {        // stage 7: the var mr takes v (propagates only on a change): mr -> [x concat,
    rg_s *r = &RG[k];                              // .part mv[42], mv] -- mv is the var itself (stage7_dport/mreg_t1.v's graph)
    if (weq64(v, r->mr)) return;
    r->mr = v;
    rg_mv(k, v);
}
static void rg_zi(uint32_t k) {                    // zi -> [AND_yz, AND_xz, XOR2]
    rg_s *r = &RG[k];
    if (!weq64(r->zr, r->az)) { r->az = r->zr; rg_sched(k, &r->az_p, RN_ANDXZ); }
    if (!weq64(r->zr, r->x2b)) { r->x2b = r->zr; rg_sched(k, &r->x2_p, RN_XOR2); }
}
static void rg_set_a2r(uint32_t k, w64 v) {        // the var a2r takes v (propagates only on a change)
    rg_s *r = &RG[k];
    if (weq64(v, r->a2r)) return;
    r->a2r = v;
    w64 t = wm(v, M25);
    if (!weq64(t, r->rma)) { r->rma = t; rg_sched(k, &r->rma_p, RN_RMA); }
    for (int j = 0; j < 30; j++) dsp_opart(k, 96 + j, w64b(v, j));
}
static void rg_set_b2r(uint32_t k, w64 v) {
    rg_s *r = &RG[k];
    if (weq64(v, r->b2r)) return;
    r->b2r = v;
    rg_mult(k);
    for (int j = 0; j < 18; j++) dsp_opart(k, 126 + j, w64b(v, j));
}
static void rg_set_pr(uint32_t k, w64 v) {
    rg_s *r = &RG[k];
    if (weq64(v, r->pr)) return;
    r->pr = v;
    if (dsp_cfg[k] & DSP_PREGF) rg_p_out(k, v);
}
static void rg_nba(uint32_t k, int slot, int id) {
    rg_s *r = &RG[k];
    if (r->pn[slot]) { fprintf(stderr, "gensim: DSP48E1 %u: two NBAs of one register in one step (not covered)\n", k); exit(5); }
    r->pn[slot] = 1; nba(0, K_DSPP, k * 256 + id, 0);
}
static void rg_in(uint32_t k, uint32_t i, v4 v) {
    dsp_s *d = &DSPS[k]; rg_s *r = &RG[k];
    if (i >= DSP_NIN) { r->ctl[i - DSP_NIN] = v; return; }        // CE / RST: read by the always block only
    int g = dsp_pg[i], bit = dsp_pb[i];
    d->wake[g] = now;
    int zm = dsp_cfg[k] & 15;
    switch (g) {
    case DG_A: w64s(&d->ain, bit, v); break;          // a_used: read by the always block only
    case DG_ACIN: w64s(&d->acin, bit, v); break;
    case DG_B: case DG_BCIN:                         // b_used (B, or BCIN with BCASC = 1; the other is a path source only):
        if ((g == DG_BCIN) != !!(dsp_cfg[k] & DSP_BCASCF)) break;   // read by the always block, or with BREG = 0
        w64s(&d->b, bit, v);                                         // (stage 5b) b2 itself: concat -> b_used -> b2
        if (dsp_cfg[k] & DSP_B0F) rg_set_b2r(k, wm(d->b, M64(18)));   // -> rmb -> mult propagate at once
        break;
    case DG_PCIN:
        w64s(&d->pcin, bit, v);
        if (zm == 1) { r->zr = d->pcin; rg_zi(k); }
        else if (zm == 5) {
            v4 hi = w64b(d->pcin, 47);
            if (hi != r->pchi) { r->pchi = hi; rg_sched(k, &r->pchi_p, RN_PCHI); }
            w64 lo = {(d->pcin.v >> 17) & M64(31), (d->pcin.x >> 17) & M64(31)};
            if (!weq64(lo, r->pclo)) { r->pclo = lo; rg_sched(k, &r->pclo_p, RN_PCLO); }
        }
        break;
    case DG_CLK: {
        v4 o = r->clk; r->clk = v;
        if (o == v) break;
        if (r->w_any) { r->w_any = 0; push_act(K_DSPP, k * 256 + RN_TANY, 0); }
        int pe = (o == V0 && v != V0) || (o != V1 && v == V1);
        if (pe && r->w_pos) { r->w_pos = 0; push_act(K_DSPP, k * 256 + RN_TPOS, 0); }
        break; }
    default: break;     // C, OPMODE, ALUMODE, CARRYINSEL, CARRYIN, D, BCIN: path sources only
    }
}
enum { CT_CEA1, CT_CEA2, CT_CEB1, CT_CEB2, CT_CEC, CT_CEM, CT_CEP, CT_RSTA, CT_RSTB, CT_RSTC, CT_RSTM, CT_RSTP };
static void rg_run(uint32_t k, uint32_t id) {
    rg_s *r = &RG[k]; dsp_s *d = &DSPS[k]; n_rg_ev++;
    switch (id) {
    case RN_RMA: r->rma_p = 0; r->rma_o = r->rma; rg_mult(k); break;
    case RN_M42: r->m42_p = 0; r->sx = r->m42; rg_x(k); break;
    case RN_XOR1: { r->x1_p = 0; w64 o = w_xor(r->x1i, (w64){0, 0});
        if (!weq64(o, r->x2a)) { r->x2a = o; rg_sched(k, &r->x2_p, RN_XOR2); } break; }
    case RN_XOR2: r->x2_p = 0; r->s = w_xor(r->x2a, r->x2b); rg_sum(k); break;
    case RN_ANDXZ: { r->az_p = 0; w64 o = w_and(r->ai, r->az);
        if (!weq64(o, r->o1b)) { r->o1b = o; rg_sched(k, &r->o1_p, RN_OR1); } break; }
    case RN_OR1: { r->o1_p = 0; w64 o = w_or((w64){0, 0}, r->o1b);
        if (!weq64(o, r->o2a)) { r->o2a = o; rg_sched(k, &r->o2_p, RN_OR2); } break; }
    case RN_OR2: { r->o2_p = 0; w64 o = wm(w_or(r->o2a, (w64){0, 0}), M47);
        if (!weq64(o, r->cyp)) { r->cyp = o; rg_sched(k, &r->cyp_p, RN_CYP); } break; }
    case RN_CYP: r->cyp_p = 0; r->cyo = r->cyp; rg_sum(k); break;
    case RN_PCHI: r->pchi_p = 0; for (int b = 47; b >= 31; b--) w64s(&r->zr, b, r->pchi); rg_zi(k); break;
    case RN_PCLO: r->pclo_p = 0; r->zr.v = (r->zr.v & ~M64(31)) | r->pclo.v; r->zr.x = (r->zr.x & ~M64(31)) | r->pclo.x; rg_zi(k); break;
    case RN_TANY: r->w_any = 1; r->n_q = r->clk; rg_nba(k, 3, RN_NQ); break;
    case RN_TPOS:
        r->w_pos = 1;
        if (r->clk_q == V0 && r->clk == V1) {
            n_rg_edge++;
            if (r->ctl[CT_RSTA] == V1) { r->n_a2 = (w64){0, 0}; rg_nba(k, 0, RN_NA2); }
            else if (r->ctl[CT_CEA2] == V1) { r->n_a2 = wm(d->ain, M64(30)); rg_nba(k, 0, RN_NA2); }
            if (dsp_cfg[k] & DSP_B0F) {}                 // BREG = 0: `if (BREG != 0)` skips the B registers
            else if (r->ctl[CT_RSTB] == V1) { r->n_b2 = (w64){0, 0}; rg_nba(k, 1, RN_NB2); }
            else if (r->ctl[CT_CEB2] == V1) { r->n_b2 = wm(d->b, M64(18)); rg_nba(k, 1, RN_NB2); }
            if (dsp_cfg[k] & DSP_MREGF) {                // stage 7: `if (MREG != 0) if (RSTM) mr <= 0; else if (CEM) mr <= rm`
                if (r->ctl[CT_RSTM] == V1) { r->n_m = (w64){0, 0}; rg_nba(k, 4, RN_NM); }
                else if (r->ctl[CT_CEM] == V1) { r->n_m = r->rm; rg_nba(k, 4, RN_NM); }
            }
            if (dsp_cfg[k] & DSP_PREGF) {
                if (r->ctl[CT_RSTP] == V1) { r->n_p = (w64){0, 0}; rg_nba(k, 2, RN_NP); }
                else if (r->ctl[CT_CEP] == V1) { r->n_p = r->alu; rg_nba(k, 2, RN_NP); }
            }
        }
        break;
    case RN_NA2: r->pn[0] = 0; rg_set_a2r(k, r->n_a2); break;
    case RN_NB2: r->pn[1] = 0; rg_set_b2r(k, r->n_b2); break;
    case RN_NP: r->pn[2] = 0; rg_set_pr(k, r->n_p); break;
    case RN_NQ: r->pn[3] = 0; r->clk_q = r->n_q; break;
    case RN_NM: r->pn[4] = 0; rg_set_mr(k, r->n_m); break;
    }
}
static void rg_init(void) {   // before time 0: every port x; the constants y = 0 (AND_xy, AND_yz) and, for ZMUX 0, zr = 0
    if (!N_DSP) return;
    RG = calloc(N_DSP, sizeof(rg_s));
    w64 X = {0, ~0ULL};
    for (uint32_t k = 0; k < N_DSP; k++) {
        if (!(dsp_cfg[k] & DSP_REGF)) continue;
        rg_s *r = &RG[k];
        for (int c = 0; c < 12; c++) r->ctl[c] = ((dsp_ctlo[k] >> c) & 1) ? VZ : VX;
        r->clk = r->clk_q = VX; r->w_any = r->w_pos = 1; r->n_q = VX;
        r->a2r = r->b2r = r->pr = r->rm = r->mr = r->n_m = X;
        r->rma = r->rma_o = r->m = r->x1i = r->x2a = r->x2b = r->ai = r->az = r->o1b = r->o2a = r->cyp = r->cyo = r->s = r->zr = r->pclo = r->alu = X;
        r->m42 = r->sx = r->pchi = VX;
        if ((dsp_cfg[k] & 15) == 0) {
            // the constant zr = 0 reaches AND_xz / XOR2 in vvp's init phase: AND_xz = x & 0 = 0 settles the carry chain
            r->zr = r->az = r->x2b = (w64){0, 0};
            r->o1b = r->o2a = r->cyp = r->cyo = (w64){0, 0};
        }
    }
}
static void rg_t0(void) {     // T_137: the register initialisers (a1r, a2r, b1r, b2r, cr, pr, mr = 0) at time 0
    for (uint32_t k = 0; k < N_DSP; k++) {
        if (!(dsp_cfg[k] & DSP_REGF)) continue;
        rg_set_a2r(k, (w64){0, 0});
        if (!(dsp_cfg[k] & DSP_B0F)) rg_set_b2r(k, (w64){0, 0});   // BREG = 0: b2 is b_used, not the register b2r
        rg_set_pr(k, (w64){0, 0});
        if (dsp_cfg[k] & DSP_MREGF) rg_set_mr(k, (w64){0, 0});   // stage 7: mr = 0 last (the initialisers' order)
    }
}
