// bench_dyn.c -- research/tools/dyn38/host38.py's PS7_PS7 host (dynsil_ps7.v, the one checked: sha256 pinned by
// gen_sim.py) + dyn38_mem.v (memmap38.py's template, its skeleton pinned by gen_sim.py; the slices in net_gen.c's dm_*)
// + tb_ps.v, in C, included by rt.c when HOST_DYN38 is defined.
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
// the host's vector stride vs: 2 words per call (dynsil_ps7.v); DYN_WIDE (gen_sim.py: the wide_args.patch host):
// vs = (nwords > 2) ? nwords : 2. vm(i): vmem[i] with Verilog's out-of-range read (all x)
static int vs = 2;
// HL(n): the host's source line n as printed ($finish / $readmemh); the wide host has one more line (vs = ...) at
// line 218, so its lines from 218 on are one later (every HL() line here is > 217)
#ifdef DYN_WIDE
#define HL(n) ((n) + 1)
#else
#define HL(n) (n)
#endif
static w4 vm(int i) { if (i < 0 || i >= 8192) { w4 x = {~0u, ~0u}; return x; } return vmem[i]; }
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

// ---- dyn38_mem.v: fill(j) / dump(j), called by the host with the kernel in reset.  $readmemh / $writememh act on
// the RAM cells' `reg [17:0] mem [0:1023]` directly: no event (prims.v reads mem only inside its always blocks).
// dir / dout: its initial's $value$plusargs (nothing reads them before the first call).
static const char *MEM_SRC = "dyn38_mem.v";      // the path vvp prints in its messages (gls38.sh compiles it so)
static const char *dm_dir = "mem", *dm_out = ".";
static void dm_refuse(const char *fn, const char *why) {
    fprintf(stderr, "dyn38_mem: %s: %s: not covered\n", fn, why); exit(4);
}
static void dm_readmemh(const char *fn, uint32_t r, int line) {   // $readmemh(fn, c.mem) into 18-bit words [0:1023]
    FILE *fp = fopen(fn, "r");
    if (!fp) { printf("ERROR: %s:%d: $readmemh: Unable to open %s for reading.\n", MEM_SRC, line, fn); return; }
    ram_s *m = &RAM[r];
    int addr = 0, c, more = 0; char tok[64]; int tn = 0;
    for (;;) {
        c = fgetc(fp);
        if (c == '/') {
            int c2 = fgetc(fp);
            if (c2 == '/') { while ((c = fgetc(fp)) != EOF && c != '\n'); }
            else if (c2 == '*') { int p = 0; while ((c = fgetc(fp)) != EOF) { if (p == '*' && c == '/') break; p = c; } }
            else dm_refuse(fn, "a '/' outside a comment");
            c = ' ';
        }
        if (c == EOF || c == ' ' || c == '\t' || c == '\n' || c == '\r') {
            if (tn) {
                tok[tn] = 0;
                if (tn > 5) dm_refuse(fn, "a word of more than 5 digits");
                if (addr >= 1024) { more = 1; break; }
                uint32_t a = 0, b = 0;
                for (char *q = tok; *q; q++) {
                    uint32_t xa, xb;
                    // x / z digits (and iverilog's "Invalid input character" ERROR on '?') are not modelled: memmap38.py
                    // writes plain hex only, so anything else is refused (iverilog 12 toy, 2026-12-22)
                    if ((*q >= '0' && *q <= '9') || ((*q | 32) >= 'a' && (*q | 32) <= 'f')) { xa = (*q <= '9') ? *q - '0' : (*q | 32) - 'a' + 10; xb = 0; }
                    else { dm_refuse(fn, "a token that is not a plain hex word (x, z, ?, @, _ or another character)"); xa = xb = 0; }
                    a = (a << 4) | xa; b = (b << 4) | xb;
                }
                m->ma[addr] = a & 0x3ffff; m->mb[addr] = b & 0x3ffff; addr++;
                tn = 0;
            }
            if (c == EOF) break;
        } else if (tn < 63) tok[tn++] = (char)c;
        else dm_refuse(fn, "a token of 64 characters or more");
    }
    fclose(fp);
    if (more)
        printf("WARNING: %s:%d: $readmemh(%s): Too many words in the file for the requested range [0:1023].\n", MEM_SRC, line, fn);
    else if (addr < 1024)
        printf("WARNING: %s:%d: $readmemh(%s): Not enough words in the file for the requested range [0:1023].\n", MEM_SRC, line, fn);
}
static void dm_writememh(const char *fn, uint32_t r, int line) {  // $writememh(fn, c.mem): "// 0x%08x" every 16 words
    FILE *fp = fopen(fn, "w");
    if (!fp) { printf("ERROR: %s:%d: $writememh: Unable to open %s for writing.\n", MEM_SRC, line, fn); return; }
    ram_s *m = &RAM[r];
    char h[16];
    for (int i = 0; i < 1024; i++) {
        if (!(i & 15)) fprintf(fp, "// 0x%08x\n", i);
        w4 w = {m->ma[i], m->mb[i]};
        fmt_h(h, w, 18, 1);
        fprintf(fp, "%s\n", h);
    }
    fclose(fp);
}
static void dm_fill(int j) {
    char fn[2200];
    for (uint32_t s = 0; s < DM_N; s++) {
        snprintf(fn, sizeof fn, "%s/in_%d_%s_%u.hex", dm_dir, j, dm_name[s], dm_k[s]);
        dm_readmemh(fn, dm_ram[s], (int)dm_fline[s]);
    }
}
static void dm_dump(int j) {
    char fn[2200];
    for (uint32_t s = 0; s < DM_N; s++) {
        snprintf(fn, sizeof fn, "%s/out_%d_%s_%u.hex", dm_out, j, dm_name[s], dm_k[s]);
        dm_writememh(fn, dm_ram[s], (int)dm_dline[s]);
    }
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
        b_finish(HL(265));
    }
    w4 stt = rd(3);
    if (!(((stt.a >> 1) & 3) == 0 && ((stt.b >> 1) & 3) == 0)) {      // stt[2:1] !== 2'd0
        fmt_h(h1, stt, 32, 1);
        printf("DYNSUMMARY PLUMBING FAILED: status %s, FSM not idle after reset\n", h1);
        b_finish(HL(270));
    }
    int j;
    for (j = 0; j < ncall && !aborted; j++) {
        int eok = 1, tcj;
        if (isxw(tcm[j])) tcj = tcall;
        else if (tcm[j].b) { fprintf(stderr, "tcall.hex word %d partly x: not covered\n", j); exit(4); }
        else tcj = (int)tcm[j].a;
        dm_fill(j);                                   // dyn38_mem.fill(j)
        for (int k = 0; k < nwords; k++) load((uint32_t)k, vm(vs * j + k));
        for (int k = 0; k < nwords; k++) { echo = rd(8 + (uint32_t)k); if (!eq3(echo, vm(vs * j + k))) eok = 0; }
        if (!eok) necho++;
        w4 a0 = vm(vs * j), a1 = vm(vs * j + 1);
        v4 dt0 = rdsig(ps_rvalid);
        r_go = vnot(r_go); wrsig(ps_awvalid, r_go);
        int n = 0;
        while (rdsig(ps_rvalid) == dt0 && n < tcj + 16) { b_fclk(); n++; }
        int dn = rdsig(ps_rvalid) != dt0;
        b_delay((uint64_t)settle);
        w4 rlo = rd(0), rhi = rd(1), cyc = rd(2); stt = rd(3);
        if (dn) dm_dump(j);                           // if (dn) dyn38_mem.dump(j)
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
    b_finish(HL(308));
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
    pa_int("FCLK_PS", &fclk_ps); pa_int("NWORDS", &nwords);
#ifdef DYN_WIDE
    vs = (nwords > 2) ? nwords : 2;
#endif
    pa_int("TCALL", &tcall); pa_int("SETTLE", &settle);
    hi_ps = fclk_ps / 2; lo_ps = fclk_ps - hi_ps;
    for (int j = 0; j < 8192; j++) { vmem[j].a = ~0u; vmem[j].b = ~0u; }
    nvf = 0;
    if ((e = plusarg("VECFILE"))) {
        readmemh_arr(e, vmem, 8192, HL(224));
        while (nvf < 4096 && !isxw(vm(vs * nvf + vs - 1))) nvf++;
    }
    if (!pa_int("NCALL", &ncall)) ncall = nvf;
    for (int j = 0; j < 4096; j++) { tcm[j].a = ~0u; tcm[j].b = ~0u; }
    if ((e = plusarg("TCFILE"))) readmemh_arr(e, tcm, 4096, HL(229));
    // dyn38_mem.v's initial: dir / dout (a value of 1024 characters or more would be cut by its reg: refused)
    if ((e = getenv("GENSIM_MEM_SRC"))) MEM_SRC = e;
    if ((e = plusarg("MEMDIR"))) { if (!*e || strlen(e) >= 1024) dm_refuse(e, "+MEMDIR empty or too long"); dm_dir = e; }
    if ((e = plusarg("MEMOUT"))) { if (!*e || strlen(e) >= 1024) dm_refuse(e, "+MEMOUT empty or too long"); dm_out = e; }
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
