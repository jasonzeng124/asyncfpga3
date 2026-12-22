// stim_bench.c -- the C side of the primitive differential harness (gen_prim): replaces bench.c (copied over it as
// bench.c in the build dir; rt.c includes it).  Mirrors stim_ps7.v + tb_ps.v:
//   tb_ps.v: +TEND=<ns>, its timeout scheduled at time 0, the PSSUMMARY TIMEOUT line and $finish;
//   stim_ps7.v: no reg initialisers; one thread applies "t ch v" lines (channel = PS_OUT index), blocking, after
//   #(t - now) when t is later, the next delay scheduled right after a step's lines (as the Verilog thread does).
typedef struct { uint64_t t; uint32_t ch; uint8_t v; } stim_t;
static stim_t *stv; static size_t stn, stk;
static int tend_ns = 5000000;
static const char *TB_SRC = "/tmp/bot/repo/cells/gls/ps/tb_ps.v";
static uint32_t chsig[134];
static void ch_table(void) {
    int k = 0;
    for (int i = 0; i < 4; i++) chsig[k++] = ps_fclk[i];
    for (int i = 0; i < 32; i++) chsig[k++] = ps_araddr[i];
    chsig[k++] = ps_aresetn;
    for (int i = 0; i < 12; i++) chsig[k++] = ps_arid[i];
    chsig[k++] = ps_arvalid;
    for (int i = 0; i < 32; i++) chsig[k++] = ps_awaddr[i];
    for (int i = 0; i < 12; i++) chsig[k++] = ps_awid[i];
    chsig[k++] = ps_awvalid; chsig[k++] = ps_bready; chsig[k++] = ps_rready;
    for (int i = 0; i < 32; i++) chsig[k++] = ps_wdata[i];
    for (int i = 0; i < 4; i++) chsig[k++] = ps_wstrb[i];
    chsig[k++] = ps_wvalid;
    if (k != 134) { fprintf(stderr, "channel table %d\n", k); exit(4); }
}
static void stim_apply(void) {
    while (stk < stn && stv[stk].t <= now) {
        uint32_t s = chsig[stv[stk].ch];
        if (s != 0xffffffffu) set_sig(s, stv[stk].v);
        stk++;
    }
    if (stk < stn) tdelay(stv[stk].t - now, K_BENCH, 0, 0);
}
static void bench_resume(void) { stim_apply(); }
static void fclk_toggle(void) { }
static void tend_fire(void) {
    printf("PSSUMMARY TIMEOUT at %d ns (the PS7 model never finished)\n", tend_ns);
    printf("%s:18: $finish called at %llu (1ps)\n", TB_SRC, (unsigned long long)now);
    finished = 1;
}
static void bench_init(void) {
    const char *e;
    if ((e = getenv("GENSIM_TB_SRC"))) TB_SRC = e;
    pa_int("TEND", &tend_ns);
    ch_table();
    sched((uint64_t)tend_ns * 1000, QA, K_TEND, 0, 0);
    const char *fn = plusarg("STIM");
    if (!fn) return;
    FILE *fp = fopen(fn, "r");
    if (!fp) { perror(fn); exit(2); }
    size_t cap = 1024; stv = malloc(cap * sizeof(stim_t));
    unsigned long long t; unsigned ch, v;
    while (fscanf(fp, "%llu %u %u", &t, &ch, &v) == 3) {
        if (ch >= 134 || v > 3) { fprintf(stderr, "stim: bad line %llu %u %u\n", t, ch, v); exit(2); }
        if (stn && t < stv[stn - 1].t) { fprintf(stderr, "stim: not sorted at %llu\n", t); exit(2); }
        if (stn == cap) { cap *= 2; stv = realloc(stv, cap * sizeof(stim_t)); }
        stv[stn++] = (stim_t){t, ch, (uint8_t)v};
    }
    fclose(fp);
    stim_apply();          // the lines at time 0 run inside the initial, then its first delay
}
