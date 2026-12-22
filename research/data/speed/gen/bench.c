// bench.c -- cells/gls/ps/ps7_bench.v (+ tb_ps.v) in C, included by rt.c.  One coroutine for the main initial
// block (its waits: @(posedge MAXIGP0ACLK), #(TCO), #1); the fclk always block and tb_ps's timeout are events.
// Covered: the v1 vector file (two words per line); MODE/NRUNS/NBATCH/OP0/OP1/OPSTEP/RUNGAP/PSTEP/TBATCH/FCLK_PS/TEND.
// v2 ("// benchvec words=W mems=M") vector files: operand words beyond two and memories filled / checked / dumped
// through the host port (+MEMCHECK, +MEMDUMP), BENCHMEM / BENCHMEMCHK / BENCHMEMSTAT lines.

typedef struct { uint32_t a, b; } w4;      // IEEE aval/bval: 0=(0,0) 1=(1,0) z=(0,1) x=(1,1)
static const char *BENCH_SRC = "/tmp/bot/repo/cells/gls/ps/ps7_bench.v";
static const char *TB_SRC = "/tmp/bot/repo/cells/gls/ps/tb_ps.v";

static ucontext_t ctx_main, ctx_bench;
static char *bench_stack;
static int fclk_ps = 10000, pstep = 0, nbatch = 1, nruns = 8, mode = 1, rungap = -1, tbatch_ns, nvf = 0, tend_ns = 5000000;
static uint32_t op0 = 0x30, op1 = 0x12, opstep = 0;
static w4 vmem[512];
static int idmis, nhang, timed_out;
static v4 fclk = V0;
static char vecfile[1024]; static int have_vec = 0;
#define VBIG 262144
static w4 *vbig; static int vfmt = 0, vwords = 2, vmems = 0, vtot = 0, vcall = 0, memchk = 0, memdump = 0;
static int mdepth[8], mwidth[8];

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
static void wrvec(const uint32_t *sigs, int n, uint32_t x) { for (int i = 0; i < n; i++) wrsig(sigs[i], (x >> i) & 1); }
static inline w4 W(uint32_t x) { w4 r = {x, 0}; return r; }

static void bench_yield(void) { swapcontext(&ctx_bench, &ctx_main); }
static void bench_resume(void) { swapcontext(&ctx_main, &ctx_bench); }
static void b_delay(uint64_t d) { tdelay(d, K_BENCH, 0, 0); bench_yield(); }
static void b_aclk(void) { bench_wait_aclk = 1; bench_yield(); }
static void b_finish(int line) {
    printf("%s:%d: $finish called at %llu (1ps)\n", BENCH_SRC, line, (unsigned long long)now);
    finished = 1;
    bench_yield();
}
#define TCO 100
#define ID 0x3E7u
static void edge_(void) { b_aclk(); b_delay(TCO); }

// register mirrors (the bench's regs are only driven from here)
static void axi_write(uint32_t addr, uint32_t data) {
    edge_();
    wrvec(ps_awaddr, 32, addr); wrvec(ps_awid, 12, ID); wrvec(ps_wdata, 32, data); wrvec(ps_wstrb, 4, 0xF);
    wrsig(ps_awvalid, V1); wrsig(ps_wvalid, V1); wrsig(ps_bready, V1);
    int n = 0;
    while (rdsig(ps_bvalid) != V1 && n < 1000) { b_aclk(); n++; }
    b_delay(TCO);
    w4 bid = rdvec(ps_bid, 12);
    if (!(bid.a == ID && bid.b == 0)) idmis++;
    if (n >= 1000) { printf("PS7: write 0x%x got no BVALID\n", addr); timed_out = 1; }
    wrsig(ps_awvalid, V0); wrsig(ps_wvalid, V0);
    edge_();
    wrsig(ps_bready, V0);
}
static w4 axi_read(uint32_t addr) {
    edge_();
    wrvec(ps_araddr, 32, addr); wrvec(ps_arid, 12, ID);
    wrsig(ps_arvalid, V1); wrsig(ps_rready, V1);
    int n = 0;
    while (rdsig(ps_rvalid) != V1 && n < 1000) { b_aclk(); n++; }
    w4 data = rdvec(ps_rdata, 32);
    b_delay(TCO);
    w4 rid = rdvec(ps_rid, 12);
    if (!(rid.a == ID && rid.b == 0)) idmis++;
    if (n >= 1000) { printf("PS7: read 0x%x got no RVALID\n", addr); timed_out = 1; }
    wrsig(ps_arvalid, V0);
    edge_();
    wrsig(ps_rready, V0);
    return data;
}

// ---- $display formatting of 4-state words
static w4 sl(w4 v, int hi, int lo) { int n = hi - lo + 1; uint32_t m = n >= 32 ? ~0u : ((1u << n) - 1); w4 r = {(v.a >> lo) & m, (v.b >> lo) & m}; return r; }
static int bit1(w4 v, int i) { return ((v.b >> i) & 1) ? -1 : (int)((v.a >> i) & 1); }   // -1: x/z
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

static void readmemh_arr(const char *fn, w4 *vmem, int size, int line) {   // $readmemh(fn, arr[0:size-1]) at ps7_bench.v:line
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
                        int dv; uint32_t xa = 0, xb = 0;
                        if (*q == 'x' || *q == 'X') { xa = 15; xb = 15; dv = 0; }
                        else if (*q == 'z' || *q == 'Z' || *q == '?') { xa = 0; xb = 15; dv = 0; }
                        else { dv = (*q <= '9') ? *q - '0' : (*q | 32) - 'a' + 10; xa = dv; xb = 0; }
                        w.a = (w.a << 4) | xa; w.b = (w.b << 4) | xb;
                    }
                    vmem[addr++] = w;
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
static inline int isxw(w4 w) { return w.a == ~0u && w.b == ~0u; }
static int ne3(w4 a, uint32_t mask, uint32_t v) {   // 4-state (a & mask) != v: 1, 0 or -1 (x)
    if (((a.a & ~a.b) ^ v) & mask & ~a.b) return 1;
    return (a.b & mask) ? -1 : 0;
}
static uint32_t fld(w4 w, int hi, int lo, int *x) { uint32_t m = (hi - lo == 31) ? ~0u : ((1u << (hi - lo + 1)) - 1); if ((w.b >> lo) & m) *x = 1; return (w.a >> lo) & m; }

static void bench_main(void) {
    idmis = 0; nhang = 0;
    b_delay(1);
    for (int r = 0; r < 16; r++) b_aclk();
    b_delay(TCO); wrsig(ps_aresetn, V1);
    for (int r = 0; r < 4; r++) b_aclk();
    axi_write(0x08, 0xA5A5A5A5); w4 odata = axi_read(0x08);
    if (!(odata.a == 0xA5A5A5A5 && odata.b == 0)) {
        char h[16]; fmt_h(h, odata, 32, 1);
        printf("BENCHSUMMARY OP0 readback FAILED (%s): AXI plumbing not up\n", h); b_finish(346);
    }
    axi_write(0x00, 0x0);
    for (int r = 0; r < 8; r++) b_aclk();
    if (rungap >= 0) axi_write(0x50, (uint32_t)rungap);
    if (vfmt == 2) {
        w4 lay = axi_read(0xA0); int lx = 0;
        uint32_t l0 = fld(lay, 15, 0, &lx), l1 = fld(lay, 23, 16, &lx), l2 = fld(lay, 31, 24, &lx);
        if (lx) { fprintf(stderr, "LAYOUT has x bits: not covered\n"); exit(4); }
        if (l0 == 0xB5C2 ? (l1 != (uint32_t)vwords || l2 != (uint32_t)vmems) : (vwords > 2 || vmems > 0)) {
            char h[16]; fmt_h(h, lay, 32, 1);
            printf("BENCHSUMMARY LAYOUT MISMATCH: bench LAYOUT=%s, %s says words=%d mems=%d\n", h, vecfile, vwords, vmems);
            b_finish(358);
        }
        vcall = vwords;
        for (int m = 0; m < vmems; m++) {
            w4 mi = axi_read(0xC0 + 4 * (uint32_t)m); int mx = 0;
            mdepth[m] = (int)fld(mi, 31, 16, &mx); mwidth[m] = (int)fld(mi, 15, 8, &mx);
            if (mx) { fprintf(stderr, "MEMINFO has x bits: not covered\n"); exit(4); }
            vcall += mdepth[m];
        }
        nvf = vcall > 0 ? vtot / vcall : 0;
        if (vcall == 0 || nvf * vcall != vtot) {
            printf("BENCHSUMMARY VECFILE %s holds %d words, not a whole number of %d-word calls\n", vecfile, vtot, vcall);
            b_finish(369);
        }
        if (!pa_int("NBATCH", &nbatch)) nbatch = nvf;
        if (nbatch > nvf) nbatch = nvf;
    }
    for (int j = 0; j < nbatch; j++) {
        if (j > 0) fclk_ps = fclk_ps + pstep;
        for (int r = 0; r < 4; r++) b_aclk();
        axi_write(0x20, 0x2); axi_write(0x20, 0x0);
        w4 ill = axi_read(0x58);
        { int b3 = bit1(ill, 3), b7 = bit1(ill, 7);
          if (b3 == 1 || b7 == 1) { char h[16]; fmt_h(h, ill, 32, 1); printf("BENCHPRE batch=%d ILL=%s not clear after bench_rst\n", j, h); } }
        if (vfmt == 2) {
            int vbase = j * vcall;
            if ((vwords > 0 && vbig[vbase].b) || (vwords > 1 && vbig[vbase + 1].b)) { fprintf(stderr, "x in a vector word: not covered\n"); exit(4); }
            op0 = vwords > 0 ? vbig[vbase].a : 0; op1 = vwords > 1 ? vbig[vbase + 1].a : 0; opstep = 0;
            for (int k2 = 2; k2 < vwords; k2++) axi_write(0x60 + 4 * (uint32_t)(k2 - 2), vbig[vbase + k2].a);
            axi_write(0x8C, 0x0);
            int vo = vbase + vwords;
            for (int m = 0; m < vmems; m++) {
                axi_write(0x80, (uint32_t)m << 16);
                for (int i = 0; i < mdepth[m]; i++) axi_write(0x84, vbig[vo + i].a);
                vo += mdepth[m];
            }
            if (vmems > 0) {
                w4 mstat = axi_read(0x8C);
                int c1 = ne3(mstat, 0x6, 0), c2 = ne3((w4){mstat.a >> 16, mstat.b >> 16}, 0xffff, (uint32_t)(vcall - vwords));
                if (c1 == 1 || c2 == 1) { char h[16]; fmt_h(h, mstat, 32, 1);
                    printf("BENCHMEM batch=%d FILL FAILED MEMSTAT=%s (%d accesses expected)\n", j, h, vcall - vwords); }
            }
            if (memchk && vmems > 0) {
                int nbad = 0; vo = vbase + vwords;
                for (int m = 0; m < vmems; m++) {
                    uint32_t wmask = mwidth[m] >= 32 ? 0xFFFFFFFFu : (1u << mwidth[m]) - 1u;
                    axi_write(0x80, (uint32_t)m << 16);
                    for (int i = 0; i < mdepth[m]; i++) {
                        axi_write(0x88, 0x1); w4 rd = axi_read(0x90);
                        if (rd.b || rd.a != (vbig[vo + i].a & wmask)) nbad++;
                    }
                    vo += mdepth[m];
                }
                printf("BENCHMEMCHK batch=%d words=%d bad=%d\n", j, vcall - vwords, nbad);
            }
        } else
        if (nvf > 0) { op0 = vmem[2 * j].a; op1 = vmem[2 * j + 1].a; opstep = 0;
            if (vmem[2 * j].b || vmem[2 * j + 1].b) { fprintf(stderr, "x in a vector word: not covered\n"); exit(4); } }
        axi_write(0x08, op0 + (uint32_t)j * opstep); axi_write(0x0C, op1); axi_write(0x14, (uint32_t)nruns);
        axi_write(0x20, 0x0); axi_write(0x20, 0x1 | ((uint32_t)(mode & 3) << 2));
        uint64_t t0 = now;
        w4 bs = axi_read(0x24);
        for (;;) {
            int b1 = bit1(bs, 1);
            if (!(b1 == 0 && (now - t0 < (uint64_t)tbatch_ns * 1000))) break;
            for (int r = 0; r < 50; r++) b_aclk();
            bs = axi_read(0x24);
        }
        w4 cyc = axi_read(0x18), prep = axi_read(0x1C), lmin = axi_read(0x28), lmax = axi_read(0x2C);
        w4 sig = axi_read(0x38), mism = axi_read(0x3C); odata = axi_read(0x10);
        w4 fsm = axi_read(0x54); ill = axi_read(0x58); w4 illc = axi_read(0x5C);
        char s_comp[16], s_cyc[16], s_prep[16], s_lmin[16], s_lmax[16], s_sig[16], s_od[16], s_mism[16], s_ill[16];
        char s_i7[4], s_i108[4], s_i1311[4], s_i3[4], s_illc[16], s_fsm[16];
        fmt_d(s_comp, sl(bs, 31, 16), 16); fmt_d(s_cyc, cyc, 32); fmt_d(s_prep, prep, 32); fmt_d(s_lmin, lmin, 32);
        fmt_d(s_lmax, lmax, 32); fmt_h(s_sig, sig, 32, 1); fmt_h(s_od, odata, 32, 1); fmt_h(s_mism, mism, 32, 0);
        fmt_h(s_ill, ill, 32, 1); fmt_d(s_i7, sl(ill, 7, 7), 1); fmt_d(s_i108, sl(ill, 10, 8), 3); fmt_d(s_i1311, sl(ill, 13, 11), 3);
        fmt_d(s_i3, sl(ill, 3, 3), 1); fmt_d(s_illc, illc, 32); fmt_h(s_fsm, fsm, 32, 1);
        // bs[1] ? "DONE" : "HANG" with bs[1] x or z: Verilog merges the two 32-bit operands bit by bit (equal bits kept,
        // the others x) and vvp's %s prints an x / z bit as 0, i.e. each character is the AND of the two: "@ANE"
        // (stage 6; iverilog 12, stage6/x_merge.v).  The `if (bs[1])` / `if (!bs[1])` below are both false on x.
        int done = bit1(bs, 1);
        char dstr[5]; for (int c = 0; c < 4; c++) dstr[c] = done == 1 ? "DONE"[c] : done == 0 ? "HANG"[c] : ("DONE"[c] & "HANG"[c]);
        dstr[4] = 0;
        printf("BENCHRES batch=%d fclk_ps=%d mode=%d op0=%08x op1=%08x n=%d completed=%s cycles=%s prepcyc=%s latmin=%s latmax=%s sig=%s odata=%s mism_st=%s ill=%s ill_tr=%s%s%s->%s ill_rtz=%s ill_cycles=%s fsm=%s t=%llu %s\n",
               j, fclk_ps, mode, op0 + (uint32_t)j * opstep, op1, nruns, s_comp, s_cyc, s_prep, s_lmin, s_lmax, s_sig, s_od,
               s_mism, s_ill, s_i7, ":", s_i108, s_i1311, s_i3, s_illc, s_fsm, (unsigned long long)now, dstr);
        axi_write(0x20, 0x0);
        if (vfmt == 2 && memdump && vmems > 0 && done == 1) {
            axi_write(0x8C, 0x0);
            for (int m = 0; m < vmems; m++) {
                axi_write(0x80, (uint32_t)m << 16);
                printf("BENCHMEM batch=%d mem=%d n=%d data=", j, m, mdepth[m]);
                for (int i = 0; i < mdepth[m]; i++) {
                    axi_write(0x88, 0x1); w4 rd = axi_read(0x90);
                    char h[16]; fmt_h(h, rd, 32, 1);
                    if (i > 0) printf(",");
                    printf("%s", h);
                }
                printf("\n");
            }
            w4 mstat = axi_read(0x8C); char h[16]; fmt_h(h, mstat, 32, 1);
            printf("BENCHMEMSTAT batch=%d memstat=%s\n", j, h);
        }
        if (done == 0) {
            nhang++;
            axi_write(0x20, 0x2); axi_write(0x20, 0x0);
            axi_write(0x00, 0x4); for (int r = 0; r < 8; r++) b_aclk();
            axi_write(0x00, 0x0); for (int r = 0; r < 8; r++) b_aclk();
        }
    }
    printf("BENCHSUMMARY batches=%d hang=%d id_mismatch=%d t_end=%llu\n", nbatch, nhang, idmis, (unsigned long long)now);
    b_finish(452);
}
static void bench_entry(void) { bench_main(); for (;;) bench_yield(); }

static void fclk_toggle(void) {
    fclk = (fclk == V0) ? V1 : (fclk == V1) ? V0 : VX;
    wrsig(ps_fclk[0], fclk);
    tdelay((uint64_t)(fclk_ps / 2), K_FCLK, 0, 0);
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
    // ps7_bench.v's reg initialisers: every output it drives is defined at time 0
    wrsig(ps_fclk[0], V0); wrsig(ps_fclk[1], V0); wrsig(ps_fclk[2], V0); wrsig(ps_fclk[3], V0);
    wrsig(ps_aresetn, V0);
    wrvec(ps_araddr, 32, 0); wrvec(ps_awaddr, 32, 0); wrvec(ps_wdata, 32, 0); wrvec(ps_arid, 12, 0); wrvec(ps_awid, 12, 0);
    wrvec(ps_wstrb, 4, 0);
    wrsig(ps_arvalid, V0); wrsig(ps_awvalid, V0); wrsig(ps_bready, V0); wrsig(ps_rready, V0); wrsig(ps_wvalid, V0);
    // the plusargs initial
    fclk_ps = 10000; pstep = 0; nbatch = 1; nruns = 8; mode = 1; rungap = -1; op0 = 0x30; op1 = 0x12; opstep = 0;
    pa_int("FCLK_PS", &fclk_ps); pa_int("PSTEP", &pstep); pa_int("NBATCH", &nbatch); pa_int("NRUNS", &nruns);
    pa_int("MODE", &mode); pa_hex("OP0", &op0); pa_hex("OP1", &op1); pa_hex("OPSTEP", &opstep); pa_int("RUNGAP", &rungap);
    tbatch_ns = 200000 + 20000 * nruns;
    pa_int("TBATCH", &tbatch_ns);
    nvf = 0;
    vfmt = 0; vwords = 2; vmems = 0; vtot = 0; vcall = 0; memchk = 0; memdump = 0;
    pa_int("MEMCHECK", &memchk); pa_int("MEMDUMP", &memdump);
    if ((e = plusarg("VECFILE"))) {
        snprintf(vecfile, sizeof vecfile, "%s", e); have_vec = 1;
        FILE *fp = fopen(vecfile, "r");
        if (fp) {
            char line[512]; int w, m;
            if (fgets(line, sizeof line, fp) && sscanf(line, "// benchvec words=%d mems=%d", &w, &m) == 2) { vwords = w; vmems = m; vfmt = 2; }
            fclose(fp);
        }
        if (vfmt == 2) {
            if (vmems > 8) { fprintf(stderr, "more than 8 memories: ps7_bench.v's mdepth[0:7] overflows\n"); exit(4); }
            vbig = malloc(sizeof(w4) * VBIG);
            for (int j = 0; j < VBIG; j++) { vbig[j].a = ~0u; vbig[j].b = ~0u; }
            readmemh_arr(vecfile, vbig, VBIG, 281);
            while (vtot < VBIG && !isxw(vbig[vtot])) vtot++;
        } else {
        vwords = 2; vmems = 0;
        for (int j = 0; j < 512; j++) { vmem[j].a = ~0u; vmem[j].b = ~0u; }
        readmemh_arr(vecfile, vmem, 512, 286);
        while (nvf < 256 && !isxw(vmem[2 * nvf + 1])) nvf++;
        if (!pa_int("NBATCH", &nbatch)) nbatch = nvf;
        if (nbatch > nvf) nbatch = nvf;
        }
    }
    // tb_ps: #(tend * 1000)
    sched((uint64_t)tend_ns * 1000, QA, K_TEND, 0, 0);
    // always #(fclk_ps / 2) fclk = ~fclk  (starts after the plusargs initial: source order)
    tdelay((uint64_t)(fclk_ps / 2), K_FCLK, 0, 0);
    // the main initial: runs to its #1
    bench_stack = malloc(1 << 20);
    getcontext(&ctx_bench);
    ctx_bench.uc_stack.ss_sp = bench_stack; ctx_bench.uc_stack.ss_size = 1 << 20; ctx_bench.uc_link = NULL;
    makecontext(&ctx_bench, bench_entry, 0);
    bench_resume();
}
