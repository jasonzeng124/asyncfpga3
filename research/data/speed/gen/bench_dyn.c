// bench_dyn.c -- research/tools/dyn38/host38.py's PS7_PS7 host (dynsil_ps7.v, the one checked: sha256 pinned by
// gen_sim.py) + dyn38_mem.v (empty fill/dump only) + tb_ps.v, in C, included by rt.c when HOST_DYN38 is defined.
// One coroutine for the main initial (its waits: #1, @(posedge fclk), #(settle), #10); the fclk always block and
// tb_ps's timeout are events.  The host's vector regs reach its output ports through `.part` functors (deferred,
// coalescing, as vvp_fun_part_sa; fanout order bit 31 first, vvp's link order for this file); 1-bit regs and fclk
// through BUFZ (at once).  fclk's fanout: FCLKCLK0 first, then the posedge event (the main thread).

typedef struct { uint32_t a, b; } w4;      // IEEE aval/bval: 0=(0,0) 1=(1,0) z=(0,1) x=(1,1)
static const char *BENCH_SRC = "/tmp/bot/vtest_out/dyn_1/runs/dyn38/fibcall_s1/host/dynsil_ps7.v";
static const char *TB_SRC = "/tmp/bot/repo/cells/gls/ps/tb_ps.v";

static ucontext_t ctx_main, ctx_bench;
static char *bench_stack;
static int fclk_ps, hi_ps, lo_ps, nwords, ncall, tcall, settle, nhang, necho, nvf, noabort, aborted, tend_ns = 5000000;
static w4 vmem[8192], tcm[4096];
static v4 fclk = V0, fclk_phase_hi = 0;
static int wait_fclk;
static v4 r_aresetn = V0, r_go = V0, r_ld = V0;

static inline v4 rdsig(uint32_t s) { return s == 0xffffffffu ? VZ : val[s]; }
static inline void wrsig(uint32_t s, v4 v) { if (s != 0xffffffffu) set_sig(s, v); }
static w4 rdvec(const uint32_t *sigs, int n) {
    w4 r = {0, 0};
    for (int i = 0; i < n; i++) {
        v4 v = rdsig(sigs[i]);
        if (v == V1) r.a |= 1u << i; else if (v == VZ) r.b |= 1u << i; else if (v == VX) { r.a |= 1u << i; r.b |= 1u << i; }
    }
    return r;
}
static inline w4 W(uint32_t x) { w4 r = {x, 0}; return r; }
static inline v4 w4bit(w4 w, int i) { int a = (w.a >> i) & 1, b = (w.b >> i) & 1; return b ? (a ? VX : VZ) : (a ? V1 : V0); }
static inline int isxw(w4 w) { return w.a == ~0u && w.b == ~0u; }
static inline int eq3(w4 x, w4 y) { return x.a == y.a && x.b == y.b; }   // ===
static inline v4 vnot(v4 v) { return v == V0 ? V1 : v == V1 ? V0 : VX; }

// the 96 .part functors: awaddr (0..31), wdata (32..63), araddr (64..95)
static v4 hp_val[96]; static uint8_t hp_has[96], hp_pend[96];
static const uint32_t *hp_net(int p) { return p < 32 ? &ps_awaddr[p] : p < 64 ? &ps_wdata[p - 32] : &ps_araddr[p - 64]; }
static void hpart_run(uint32_t p) { hp_pend[p] = 0; wrsig(*hp_net(p), hp_val[p]); }
static void hreg_write(int base, w4 v) {     // a blocking assign to a 32-bit reg: its parts in fanout order (bit 31 first)
    for (int i = 31; i >= 0; i--) {
        int p = base + i; v4 c = w4bit(v, i);
        if (hp_has[p] && hp_val[p] == c) continue;
        hp_val[p] = c; hp_has[p] = 1;
        if (!hp_pend[p]) { hp_pend[p] = 1; push_act(K_HPART, p, 0); }
    }
}

static void bench_yield(void) { swapcontext(&ctx_bench, &ctx_main); }
static void bench_resume(void) { swapcontext(&ctx_main, &ctx_bench); }
static void b_delay(uint64_t d) { tdelay(d, K_BENCH, 0, 0); bench_yield(); }
static void b_fclk(void) { wait_fclk = 1; bench_yield(); }
static void b_finish(int line) {
    printf("%s:%d: $finish called at %llu (1ps)\n", BENCH_SRC, line, (unsigned long long)now);
    finished = 1;
    bench_yield();
}

static void fmt_d(char *o, w4 v, int n) {       // %0d of an n-bit unsigned
    uint32_t m = n >= 32 ? ~0u : ((1u << n) - 1);
    uint32_t b = v.b & m, a = v.a & m;
    if (!b) { sprintf(o, "%u", a); return; }
    if (b == m) { sprintf(o, "%c", (a & m) == m ? 'x' : (a & m) == 0 ? 'z' : 'X'); return; }
    sprintf(o, "%c", (a & b) ? 'X' : 'Z');
}
static void fmt_h(char *o, w4 v, int n, int pad) {   // %0h (pad=0) or %08h
    int nd = (n + 3) / 4; char buf[16]; int k = 0;
    for (int d = nd - 1; d >= 0; d--) {
        int bits = (d == nd - 1 && n % 4) ? n % 4 : 4;
        uint32_t m = (1u << bits) - 1, a = (v.a >> (4 * d)) & m, b = (v.b >> (4 * d)) & m;
        char c;
        if (!b) c = "0123456789abcdef"[a];
        else if (b == m) c = (a == m) ? 'x' : (a == 0) ? 'z' : 'X';
        else c = (a & b) ? 'X' : 'Z';
        buf[k++] = c;
    }
    buf[k] = 0;
    char *p = buf;
    if (!pad) { while (*p == '0' && p[1]) p++; }
    strcpy(o, p);
}
static void readmemh_arr(const char *fn, w4 *mem, int size, int line) {   // $readmemh(fn, arr[0:size-1]) at the host's line
    FILE *fp = fopen(fn, "r");
    if (!fp) { printf("ERROR: %s:%d: $readmemh: Unable to open %s for reading.\n", BENCH_SRC, line, fn); return; }
    int addr = 0, c; char tok[64]; int tn = 0;
    for (;;) {
        c = fgetc(fp);
        if (c == '/') {
            int c2 = fgetc(fp);
            if (c2 == '/') { while ((c = fgetc(fp)) != EOF && c != '\n'); }
            else if (c2 == '*') { int p = 0; while ((c = fgetc(fp)) != EOF) { if (p == '*' && c == '/') break; p = c; } }
            c = ' ';
        }
        if (c == EOF || c == ' ' || c == '\t' || c == '\n' || c == '\r') {
            if (tn) {
                tok[tn] = 0;
                if (tok[0] == '@') addr = (int)strtol(tok + 1, NULL, 16);
                else if (addr < size) {
                    w4 w = {0, 0};
                    for (char *q = tok; *q; q++) {
                        if (*q == '_') continue;
                        uint32_t xa = 0, xb = 0;
                        if (*q == 'x' || *q == 'X') { xa = 15; xb = 15; }
                        else if (*q == 'z' || *q == 'Z' || *q == '?') { xa = 0; xb = 15; }
                        else { xa = (*q <= '9') ? *q - '0' : (*q | 32) - 'a' + 10; xb = 0; }
                        w.a = (w.a << 4) | xa; w.b = (w.b << 4) | xb;
                    }
                    mem[addr++] = w;
                }
                tn = 0;
            }
            if (c == EOF) break;
        } else if (tn < 63) tok[tn++] = (char)c;
    }
    fclose(fp);
    if (addr < size)
        printf("WARNING: %s:%d: $readmemh(%s): Not enough words in the file for the requested range [0:%d].\n", BENCH_SRC, line, fn, size - 1);
}

// tasks
static void load(uint32_t idx, w4 v) {
    hreg_write(0, W(idx)); hreg_write(32, v);
    b_delay((uint64_t)settle);
    r_ld = vnot(r_ld); wrsig(ps_wvalid, r_ld);
    for (int i = 0; i < 8; i++) b_fclk();
    b_delay((uint64_t)settle);
}
static w4 rd(uint32_t a) {
    hreg_write(64, W(a));
    b_delay((uint64_t)settle);
    return rdvec(ps_rdata, 32);
}

static void bench_main(void) {
    nhang = 0; necho = 0;
    b_delay(1);
    for (int i = 0; i < 20; i++) b_fclk();
    r_aresetn = V1; wrsig(ps_aresetn, V1);
    for (int i = 0; i < 10; i++) b_fclk();
    load(0, W(0xA5A5A5A5u));
    w4 echo = rd(8);
    char h1[16], h2[16], h3[16], h4[16], h5[16], d1[16];
    if (!eq3(echo, W(0xA5A5A5A5u))) {
        fmt_h(h1, echo, 32, 1);
        printf("DYNSUMMARY PLUMBING FAILED: arg0 echo %s after loading a5a5a5a5\n", h1);
        b_finish(265);
    }
    w4 stt = rd(3);
    if (!(((stt.a >> 1) & 3) == 0 && ((stt.b >> 1) & 3) == 0)) {      // stt[2:1] !== 2'd0
        fmt_h(h1, stt, 32, 1);
        printf("DYNSUMMARY PLUMBING FAILED: status %s, FSM not idle after reset\n", h1);
        b_finish(270);
    }
    int j;
    for (j = 0; j < ncall && !aborted; j++) {
        int eok = 1, tcj;
        if (isxw(tcm[j])) tcj = tcall;
        else if (tcm[j].b) { fprintf(stderr, "tcall.hex word %d partly x: not covered\n", j); exit(4); }
        else tcj = (int)tcm[j].a;
        // dyn38_mem.fill(j): empty (gen_sim.py checks dyn38_mem.v)
        for (int k = 0; k < nwords; k++) load((uint32_t)k, vmem[2 * j + k]);
        for (int k = 0; k < nwords; k++) { echo = rd(8 + (uint32_t)k); if (!eq3(echo, vmem[2 * j + k])) eok = 0; }
        if (!eok) necho++;
        w4 a0 = vmem[2 * j], a1 = vmem[2 * j + 1];
        v4 dt0 = rdsig(ps_rvalid);
        r_go = vnot(r_go); wrsig(ps_awvalid, r_go);
        int n = 0;
        while (rdsig(ps_rvalid) == dt0 && n < tcj + 16) { b_fclk(); n++; }
        int dn = rdsig(ps_rvalid) != dt0;
        b_delay((uint64_t)settle);
        w4 rlo = rd(0), rhi = rd(1), cyc = rd(2); stt = rd(3);
        // if (dn) dyn38_mem.dump(j): empty
        fmt_h(h1, a0, 32, 1); fmt_h(h2, a1, 32, 1); fmt_h(h3, rhi, 32, 1); fmt_h(h4, rlo, 32, 1); fmt_h(h5, stt, 32, 1); fmt_d(d1, cyc, 32);
        if (nwords > 1)
            printf("DYNRES call=%d fclk_ps=%d args=%s,%s result=%s%s cycles=%s status=%s echo=%s %s t=%llu\n",
                   j, fclk_ps, h1, h2, h3, h4, d1, h5, eok ? "ok" : "MISMATCH", dn ? "DONE" : "HANG", (unsigned long long)now);
        else
            printf("DYNRES call=%d fclk_ps=%d args=%s result=%s%s cycles=%s status=%s echo=%s %s t=%llu\n",
                   j, fclk_ps, h1, h3, h4, d1, h5, eok ? "ok" : "MISMATCH", dn ? "DONE" : "HANG", (unsigned long long)now);
        if (!dn) {
            nhang++;
            if (!noabort) aborted = 1;
            r_aresetn = V0; wrsig(ps_aresetn, V0); for (int i = 0; i < 10; i++) b_fclk();
            r_aresetn = V1; wrsig(ps_aresetn, V1); for (int i = 0; i < 10; i++) b_fclk();
        }
    }
    printf("DYNSUMMARY calls=%d hang=%d echo_bad=%d fclk_ps=%d t_end=%llu aborted=%d ran=%d\n", ncall, nhang, necho, fclk_ps,
           (unsigned long long)now, aborted, j);
    b_delay(10);      // -> fin (no monitor in this build); #10
    b_finish(308);
}
static void bench_entry(void) { bench_main(); for (;;) bench_yield(); }

static void fclk_toggle(void) {   // always begin #(lo_ps) fclk = 1'b1; #(hi_ps) fclk = 1'b0; end
    if (!fclk_phase_hi) {
        fclk = V1; fclk_phase_hi = 1;
        wrsig(ps_fclk[0], fclk);
        if (wait_fclk) { wait_fclk = 0; push_act(K_BENCH, 0, 0); }
        tdelay((uint64_t)hi_ps, K_FCLK, 0, 0);
    } else {
        fclk = V0; fclk_phase_hi = 0;
        wrsig(ps_fclk[0], fclk);
        tdelay((uint64_t)lo_ps, K_FCLK, 0, 0);
    }
}
static void tend_fire(void) {
    printf("PSSUMMARY TIMEOUT at %d ns (the PS7 model never finished)\n", tend_ns);
    printf("%s:18: $finish called at %llu (1ps)\n", TB_SRC, (unsigned long long)now);
    finished = 1;
}

static void bench_init(void) {
    const char *e;
    if ((e = getenv("GENSIM_BENCH_SRC"))) BENCH_SRC = e;
    if ((e = getenv("GENSIM_TB_SRC"))) TB_SRC = e;
    // tb_ps.v
    pa_int("TEND", &tend_ns);
    // the host's reg initialisers and constant assigns: fclk, aresetn, go, ld (BUFZ); awaddr / wdata / araddr = 0
    // (parts, deferred); ARID, AWID, ARVALID, BREADY, RREADY, WSTRB, FCLKCLK1..3 = 1'b0
    wrsig(ps_fclk[0], V0); wrsig(ps_fclk[1], V0); wrsig(ps_fclk[2], V0); wrsig(ps_fclk[3], V0);
    wrsig(ps_aresetn, V0); wrsig(ps_awvalid, V0); wrsig(ps_wvalid, V0);
    for (int i = 0; i < 12; i++) { wrsig(ps_arid[i], V0); wrsig(ps_awid[i], V0); }
    for (int i = 0; i < 4; i++) wrsig(ps_wstrb[i], V0);
    wrsig(ps_arvalid, V0); wrsig(ps_bready, V0); wrsig(ps_rready, V0);
    hreg_write(0, W(0)); hreg_write(32, W(0)); hreg_write(64, W(0));
    // the plusargs initial
    fclk_ps = 20000; nwords = 1; tcall = 4000; settle = 50000; ncall = -1;
    pa_int("FCLK_PS", &fclk_ps); pa_int("NWORDS", &nwords); pa_int("TCALL", &tcall); pa_int("SETTLE", &settle);
    hi_ps = fclk_ps / 2; lo_ps = fclk_ps - hi_ps;
    for (int j = 0; j < 8192; j++) { vmem[j].a = ~0u; vmem[j].b = ~0u; }
    nvf = 0;
    if ((e = plusarg("VECFILE"))) {
        readmemh_arr(e, vmem, 8192, 224);
        while (nvf < 4096 && !isxw(vmem[2 * nvf + 1])) nvf++;
    }
    if (!pa_int("NCALL", &ncall)) ncall = nvf;
    for (int j = 0; j < 4096; j++) { tcm[j].a = ~0u; tcm[j].b = ~0u; }
    if ((e = plusarg("TCFILE"))) readmemh_arr(e, tcm, 4096, 229);
    noabort = 0; aborted = 0;
    pa_int("NOABORT", &noabort);
    if (ncall > nvf) ncall = nvf;
    // tb_ps: #(tend * 1000)
    sched((uint64_t)tend_ns * 1000, QA, K_TEND, 0, 0);
    // the fclk always block (after the plusargs initial: source order)
    tdelay((uint64_t)lo_ps, K_FCLK, 0, 0);
    // the main initial: runs to its #1
    bench_stack = malloc(1 << 20);
    getcontext(&ctx_bench);
    ctx_bench.uc_stack.ss_sp = bench_stack; ctx_bench.uc_stack.ss_size = 1 << 20; ctx_bench.uc_link = NULL;
    makecontext(&ctx_bench, bench_entry, 0);
    bench_resume();
}
