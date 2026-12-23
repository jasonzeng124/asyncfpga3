// rt.c -- runtime of the generated GLS simulator (prototype, /tmp/bot/speed/gen).
//
// A compiled replacement for `vvp run_baked.vvp` on one cells/gls netlist_split.v (GLS_FID + GLS_TRANSPORT_IC):
// gen_sim.py writes net_gen.c (the route's structure as tables + the gsplit cycle model as straight-line C) and,
// per draw, a delay table that this runtime reads at start (one compile serves every draw of the route).
//
// The event kernel mirrors vvp 12's scheduler (vvp/schedule.cc): per time step an ACTIVE, an INACTIVE and an
// NBASSIGN queue; when ACTIVE empties, INACTIVE moves in, then the NBA queue as a whole; a thread woken by a value
// change is appended to ACTIVE; `#0` goes to INACTIVE; `x <= #d v` goes to the NBA queue of now+d.  Every
// always-block of prims.v / fid_core.vh is a process here with vvp's "woken once, reads its inputs when it runs"
// semantics (a `waiting` flag per process).  Values are 4-state (0, 1, x=2, z=3).
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <ucontext.h>
#include <time.h>

typedef uint8_t v4;
enum { V0 = 0, V1 = 1, VX = 2, VZ = 3 };

#ifdef GS_MODEL_TU
// genfast: the gsplit cycle model's own translation unit (gensim.sh: gcc -c -DGS_MODEL_TU rt.c beside gen_sim.py's
// model_gen.c, once per model text). Only the 4-state helpers below are compiled with it; the runtime is not.
#include "model_gen.c"
#else
#include "net_gen.c"
#endif
#ifndef HAS_MODEL
#error "net_gen.c predates HAS_MODEL: regenerate it with this gen_sim.py (an undefined macro would read as 0 and silently drop the model)"
#endif
#ifndef GENSIM_VCD
#define GENSIM_VCD 0      // net_gen.c generated with GENSIM_VCD=1 defines it: the binary can write the VCD (-vcd FILE)
#endif

// ------------------------------------------------------------------------------------------- plusargs
static int g_argc; static char **g_argv;
static const char *plusarg(const char *key) {     // "+KEY=" prefix match, first one wins ($value$plusargs)
    size_t n = strlen(key);
    for (int i = 1; i < g_argc; i++)
        if (g_argv[i][0] == '+' && !strncmp(g_argv[i] + 1, key, n) && g_argv[i][1 + n] == '=') return g_argv[i] + 2 + n;
    return NULL;
}
static int pa_int(const char *key, int *v) { const char *s = plusarg(key); if (!s) return 0; *v = (int)strtol(s, NULL, 10); return 1; }
static int pa_hex(const char *key, uint32_t *v) { const char *s = plusarg(key); if (!s) return 0; *v = (uint32_t)strtoul(s, NULL, 16); return 1; }

// ------------------------------------------------------------------------------------------- 4-state helpers
static inline v4 k_tern(v4 c, v4 a, v4 b) {      // c ? a : b, Verilog scalar
    if (c == V1) return a;
    if (c == V0) return b;
    // c x or z: a value both inputs share passes, z included -- vvp's MUXZ .functor (FID_MUX2's f, CARRY4's nodes) and
    // its procedural ?: (prims.v's nsf) both do so (bug 4, gen_prim; stage 6: every 4-state pair, iverilog 12)
    return a == b ? a : VX;
}
static inline v4 k_or(v4 a, v4 b) { if (a == V1 || b == V1) return V1; if (a == V0 && b == V0) return V0; return VX; }
static inline v4 k_xor(v4 a, v4 b) { return (a < 2 && b < 2) ? (a ^ b) : VX; }
// LUT mux tree (FID_LUT6 / gs_lut6): Kleene over the leaves the 0/1 selects allow
// bit i set when index i has pin k at 0; the initializer is what lut_masks() computes (the model's translation unit,
// GS_MODEL_TU, never runs lut_masks(): its copy must hold the values from load)
static uint64_t LM0[6] = {0x5555555555555555ULL, 0x3333333333333333ULL, 0x0f0f0f0f0f0f0f0fULL,
                          0x00ff00ff00ff00ffULL, 0x0000ffff0000ffffULL, 0x00000000ffffffffULL};
static void lut_masks(void) {
    for (int k = 0; k < 6; k++) { uint64_t m = 0; for (int i = 0; i < 64; i++) if (!((i >> k) & 1)) m |= 1ULL << i; LM0[k] = m; }
}
static inline v4 lut_eval(uint64_t init, const v4 *p, int n) {  // p[0] = A1
    uint64_t m = (n == 6) ? ~0ULL : 0xffffffffULL;
    for (int k = 0; k < n; k++) {
        v4 v = p[k];
        if (v == V0) m &= LM0[k]; else if (v == V1) m &= ~LM0[k];
    }
    uint64_t s = init & m;
    if (s == m) return V1;
    if (s == 0) return V0;
    return VX;
}
static inline v4 lut6v(uint64_t init, v4 a6, v4 a5, v4 a4, v4 a3, v4 a2, v4 a1) {
    if ((a1 | a2 | a3 | a4 | a5 | a6) < 2) return (init >> (a6 << 5 | a5 << 4 | a4 << 3 | a3 << 2 | a2 << 1 | a1)) & 1;
    v4 p[6] = {a1, a2, a3, a4, a5, a6}; return lut_eval(init, p, 6);
}
static inline v4 lut5v(uint64_t init, v4 a5, v4 a4, v4 a3, v4 a2, v4 a1) {
    if ((a1 | a2 | a3 | a4 | a5) < 2) return (init >> (a5 << 4 | a4 << 3 | a3 << 2 | a2 << 1 | a1)) & 1;
    v4 p[6] = {a1, a2, a3, a4, a5, V0}; return lut_eval(init & 0xffffffffULL, p, 6);
}

#ifndef GS_MODEL_TU   // the rest is the runtime (the model's translation unit ends here)
// ------------------------------------------------------------------------------------------- the event kernel
enum {
    K_SIG = K_SIG_,      // NBA onto a global signal (ICBUF o, BUFG o, the model's mo_ regs): a=sig b=val
    K_ICRUN,        // ICBUF thread runs: a=icbuf
    K_PINRUN,       // a cell's pin-copy thread runs: a=pin thread id
    K_LUTCP,        // NBA onto a LUT pin copy: a=lut*8+pin b=val
    K_MUXCP,        // a=mux*4+pin
    K_C4CP,         // a=copy id (carry*64 + out*10 + in)
    K_FFCP,         // a=ff*4+pin
    K_LATCP,        // a=lat*4+pin
    K_SAMP,         // FID_SAMPLE wakes after #1: a=sampler id
    K_UFUNC,        // a LUT's f6_0/f6_1 ufunc thread: a=lut
    K_RF, K_RFE, K_RKQ, K_RKC,   // FID_RESOLVE threads (always @(f) / @(fe) / @(kq) / @(kc)): a=lut
    K_KQ, K_KC,     // NBA onto kq / kc: a=lut b=val
    K_FFTOK,        // NBA onto an FF's tok: a=ff b=gen c=val
    K_FFT_TOK, K_FFT_CK, K_FFT_SR, K_FFT_DCS,    // FF threads: a=ff
    K_LATT,         // the latch's evaluation (after #1): a=lat
    K_MODEL0, K_MODEL1, K_MODELI,  // cycle model: posedge body, after #(gs_half), the initial at #2000
    K_BENCH,        // resume the bench coroutine
    K_FCLK,         // always #(fclk_ps / 2) fclk = ~fclk
    K_TEND,         // tb_ps.v's timeout
    K_T0,           // the time-0 `#0` pin samplings (INACTIVE)
    K_NETRUN,       // all ICBUF threads of one net, in fanout order: a=net
    K_RAMT, K_RAMQ, K_RAMDQ,   // RAMB18: an input always block (a=ram*8+class), an @(q[..]) block (a=ram*2+part), the dq NBA
    K_RAMB,           // RAMB18 port B (stage 5): a=ram*16+k: k 0-4 its always blocks, 5 port A's collision block, 6/7 its NBAs
    K_RMW, K_RMS, K_RBUSY, K_RMEND,   // runt_mon.v: a sampler woken / after its #1 (a=k), @(bench_busy), the TEND report
    K_HPART,          // bench_dyn.c: a host reg's .part functor runs (a = part)
    K_DSPP, K_DSPO,   // DSP48E1: a deferred .part functor runs (a=dsp*256+part), a modpath event fires (a=dsp*256+out bit)
    K_RAMX,           // RAMB18: the clk / en / rst XOR functor evaluates (a=ram*8+class)
    K_MUXF,           // SELMUX2_1: FID_MUX2's `s0 ? d1 : d0` MUXZ functor evaluates (a=mux)
    K_C4N,            // CARRY4: one OR / MUXZ / XOR functor of an output's expression evaluates (a=carry*64+out*8+node)
    K_LUTFE,          // FID_RESOLVE: one MUXZ of fe's chain evaluates (a=lut*4+node: 1 fe, 2 (fb===0)?f0:m3, 3 (f0===f1)?f0:x)
    K_LUTM,           // LUT: one functor of FID_LUT6's mux tree evaluates (a=lut*16+node: 0..5 the MUXZ of pin k+1, 8..12 the .part pair of u<k+1>)
    K_KWIN,           // kwin_mon.v: one of its three always blocks runs (a=0 start, 1 done, 2 ack; rt_ext.c kw_run)
};

typedef struct { uint32_t next, code, a, b; } ev_t;   // code = kind; c packed in b's top bits for FFTOK
static ev_t *pool; static uint32_t pool_cap, pool_free;
typedef struct { uint32_t h, t; } q_t;
typedef struct { q_t act, inact, nba; } slot_t;
#define WB 16
#define WN (1u << WB)
#define WM (WN - 1)
static slot_t wheel[WN];
static uint64_t wbits[WN / 64];
typedef struct { uint64_t t; int qk; uint32_t code, a, b; uint64_t seq; } ovf_t;
static ovf_t *ovf; static int novf, covf; static uint64_t ovf_seq;
static uint64_t now;
static int finished;
static uint64_t n_ramb18;   // "RAMB18 " lines printed so far (rt_ext.c): bench.c's +STOPEXP rule (a RAMB18 line fails the run)
static uint64_t n_events, n_kind[64], n_steps;

static inline uint32_t ev_new(uint32_t code, uint32_t a, uint32_t b) {
    uint32_t e = pool_free;
    if (e) pool_free = pool[e].next;
    else {
        static uint32_t used = 1;
        if (used == pool_cap) { pool_cap *= 2; pool = realloc(pool, pool_cap * sizeof(ev_t)); if (!pool) { perror("pool"); exit(3); } }
        e = used++;
    }
    pool[e].next = 0; pool[e].code = code; pool[e].a = a; pool[e].b = b;
    return e;
}
static inline void q_push(q_t *q, uint32_t e) { if (q->t) pool[q->t].next = e; else q->h = e; q->t = e; }
enum { QA = 0, QI = 1, QN = 2 };
static inline void sched_slot(uint64_t t, int qk, uint32_t code, uint32_t a, uint32_t b) {
    slot_t *s = &wheel[t & WM];
    uint32_t e = ev_new(code, a, b);
    q_push(qk == QA ? &s->act : qk == QI ? &s->inact : &s->nba, e);
    wbits[(t & WM) >> 6] |= 1ULL << (t & 63);
}
static void sched(uint64_t t, int qk, uint32_t code, uint32_t a, uint32_t b) {
    if (t - now < WN) { sched_slot(t, qk, code, a, b); return; }
    if (novf == covf) { covf = covf ? covf * 2 : 16; ovf = realloc(ovf, covf * sizeof(ovf_t)); }
    ovf[novf++] = (ovf_t){t, qk, code, a, b, ovf_seq++};
}
static inline void push_act(uint32_t code, uint32_t a, uint32_t b) { sched_slot(now, QA, code, a, b); }
// `x <= #d v`
static inline void nba(uint64_t d, uint32_t code, uint32_t a, uint32_t b) { sched(now + d, QN, code, a, b); }
// a thread's `#d`
static inline void tdelay(uint64_t d, uint32_t code, uint32_t a, uint32_t b) { sched(now + d, d ? QA : QI, code, a, b); }

// ------------------------------------------------------------------------------------------- state
// val (global signals) and DLY (the draw's delay table) are declared in net_gen.c
static uint8_t *ic_wait;       // ICBUF thread waiting (per net: all ICBUFs of a net wait together)
static int faithful = 1;       // every ICBUF output and pin thread as its own event (vvp's order); -collapse merges an
                               // ICBUF and its reader's copy into one NBA: faster, but that NBA is queued when the
                               // wire's driver changes, not D later, so same-ps copies land in another order than
                               // vvp's (and a copy of delay 0 one NBA round early): gen_prim probes3.py / mkmin2.py
static uint8_t *pin_wait;      // pin-copy threads waiting
// LUT state
typedef struct {
    v4 cp[6];
    v4 f, f0, f1;              // mux tree, and the feedback-forced ufuncs
    v4 fs, fs0, fs1;           // the samplers' outputs
    uint8_t sw[3];             // sampler waiting
    uint8_t uf_pending;
    v4 fe;                     // FID_RESOLVE's continuous fe
    uint8_t w_f, w_fe, w_kq, w_kc;   // resolver threads waiting
    v4 o_r, fb, v_before, runt_val, choose, fv, vhold;
    uint8_t busy, pend, on;
    int32_t kq, kq_next, kc, kc_next;
    uint64_t t_last;
    int32_t seed;
    int32_t d[6], tloop;
    uint64_t uv[6], ux[6];     // the mux tree (vvp .functors): MUXZ of pin k+1 -> u<k> (value bits, x bits); [0] = f
    uint64_t pv[6][2], px[6][2];   // the .part pair of u<k+1>: [k][0] lo half, [k][1] hi half, as last sent
    uint16_t lp;               // pending tree functors (bit = node)
    v4 m3t, m3s, m3o, m2t, m2f, m2s, m2o, m1t, m1f, m1s;   // fe's MUXZ chain: inputs as received, outputs
    uint8_t fep;               // pending fe functors (bit = node 1..3)
} lut_s;
static lut_s *L;
typedef struct { v4 cp[3]; v4 f, fs; uint8_t sw, fp; int32_t d[3]; } mux_s;
static mux_s *X;
typedef struct { v4 cp[8][10]; v4 f[8], fs[8]; uint8_t sw[8]; v4 nv[8][6]; uint8_t np[8]; } c4_s;
static c4_s *C;
typedef struct {
    // pin copies and threads
    v4 ck, d, ce, sr;
    uint8_t w_tok, w_ck, w_sr, w_dcs;
    uint64_t tok_gen; v4 tok_v; uint8_t tok_def;     // tok = {gen, v}; tok_def=0 while x
    v4 Q, st, pre_rise, nw, od, rise_clean, outc, choose, lowrunt, highrunt, ckp;
    v4 sr_last, ce_last, d_last, sr_now, ce_now, d_now;
    uint64_t cancelv;
    int32_t tau, wff, seed, gseed, tsu, thd, ap, c0, noise, delta, ad, trp, mpw, wm, gen, g_rise, lq_rise, dl, p;
    int32_t n_meta, n_runt, LQ, tckq;
    uint64_t t_ck, t_in, t_rise, t_fall;
} ff_s;
static ff_s *F;
typedef struct { v4 ck, d, ce, sr, q; uint8_t w; int32_t e; } lat_s;
static lat_s *LT;
// plusargs read by the models
static int meta_off = 0, meta_tau = 150, meta_win = 150, meta_gseed = 0, meta_verbose = 0, meta_x = 0;
static int meta_init_on = 0, meta_init_v = 0, meta_init_t = 5000, fid_level = 0;
static int ff_tau = 75, ff_wff = 50, ff_mpw = 70, ff_wm = 40, ff_mpw_set = 0, ff_wm_set = 0;

// ------------------------------------------------------------------------------------------- $dist_normal (iverilog vpi/sys_random.c)
static double rnd_uniform(int32_t *seed, int32_t start, int32_t end) {
    double d = 0.00000011920928955078125, a, b, c;
    uint32_t oldseed, newseed;
    oldseed = (uint32_t)*seed;
    if (oldseed == 0) oldseed = 259341593;
    if (start >= end) { a = 0.0; b = 2147483647.0; } else { a = (double)start; b = (double)end; }
    newseed = 69069 * oldseed + 1;
    *seed = (int32_t)newseed;
    c = 1.0 + (newseed >> 9) * 0.00000011920928955078125;
    c = c + (c * d);
    c = ((b - a) * (c - 1.0)) + a;
    return c;
}
static uint64_t n_dist; static int dist_log;    // $dist_normal calls (LUT runts, FF aperture / runt): GENSIM_STATS
static int32_t dist_normal(int32_t *seed, int32_t mean, int32_t sd) {
    double v1 = 0, v2 = 0, s = 1.0; n_dist++;
    if (dist_log) {   // GENSIM_DIST=1: when and where the runt / metastability law drew a sample
        if ((char *)seed >= (char *)L && (char *)seed < (char *)(L + N_LUT)) fprintf(stderr, "DIST t=%llu lut %s\n", (unsigned long long)now, sig_name(lut_out[((char *)seed - (char *)L) / sizeof(lut_s)]));
        else if ((char *)seed >= (char *)F && (char *)seed < (char *)(F + N_FF)) fprintf(stderr, "DIST t=%llu ff %s\n", (unsigned long long)now, sig_name(ff_out[((char *)seed - (char *)F) / sizeof(ff_s)]));
        else fprintf(stderr, "DIST t=%llu ?\n", (unsigned long long)now);
    }
    while ((s >= 1.0) || (s == 0.0)) { v1 = rnd_uniform(seed, -1, 1); v2 = rnd_uniform(seed, -1, 1); s = v1 * v1 + v2 * v2; }
    s = v1 * sqrt(-2.0 * log(s) / s);
    double r = s * (double)sd + (double)mean;
    int32_t i;
    if (r >= 0) i = (int32_t)(r + 0.5); else { r = -r; i = (int32_t)(r + 0.5); i = -i; }
    return i;
}

#include "rt_ext.c"

// ------------------------------------------------------------------------------------------- signal propagation
static FILE *trace_f; static uint64_t trace_end = ~0ULL;
static v4 *trace_last; static uint32_t *trace_chg; static uint32_t trace_n; static uint8_t *trace_mark;
static uint64_t trace_t = 0, trace_from = 0; static int trace_on, trace_pending;
static int bench_wait_aclk, model_wait;
#if GENSIM_VCD
// -vcd FILE: vvp's $dumpvars(1, tb_ps.dut) (research/tools/eventgraph/fullstack_dump.sh).  iverilog's VCD writer notes a
// variable at its first value-change callback of a time step and, at the step's end, writes every noted variable once
// with its value then, latest-noted first (sys_vcd.c's dump list is pushed at the head): a variable that changed and
// changed back within the step is written again with the same value.  Here a change is noted where the simulator
// changes the value: set_sig for a net (the model's mo_ register first: `assign n = mo_n` passes it on in the same
// step), VSET / VLUT in the model's tasks, model_body0 for the time variables.
static FILE *vcd_f; static int vcd_on; static uint64_t vcd_t, vcd_cur; static int vcd_hdr;
static uint8_t *vcd_mark; static uint32_t *vcd_chg, vcd_n; static char (*vcd_id)[8];
static uint32_t VCD_GH = 0xffffffffu, VCD_GT = 0xffffffffu;   // the time variables' indices (vcd_open)
static void vcd_note(uint32_t k) { if (vcd_on && !vcd_mark[k]) { vcd_mark[k] = 1; vcd_chg[vcd_n++] = k; } }
static inline void vcd_sig(uint32_t s) {
    if (vcd_sig2mo[s] != 0xffffffffu) vcd_note(vcd_sig2mo[s]);
    if (vcd_sig2var[s] != 0xffffffffu) vcd_note(vcd_sig2var[s]);
}
#endif
static void wake_pin(uint32_t p) { if (pin_wait[p]) { pin_wait[p] = 0; push_act(K_PINRUN, p, 0); } }
static void set_sig(uint32_t s, v4 v) {
    v4 old = val[s];
    if (old == v) return;
    val[s] = v;
    if (trace_on && !trace_mark[s]) { trace_mark[s] = 1; trace_chg[trace_n++] = s; }
#if GENSIM_VCD
    if (vcd_on) vcd_sig(s);
#endif
    for (uint32_t k = fo_start[s]; k < fo_start[s + 1]; k++) {
        uint32_t f = fo_act[k], id = f & 0x3ffffff;
        switch (f >> 26) {
        case FO_IC: if (ic_wait[id]) { ic_wait[id] = 0; push_act(K_ICRUN, id, 0); } break;
        case FO_NET: if (ic_wait[id]) { ic_wait[id] = 0; push_act(K_NETRUN, id, 0); } break;
        case FO_PIN: wake_pin(id); break;
        case FO_RAM: ram_in(id >> 3, (int)(id & 7)); break;
        case FO_RMON: if (rm_w[id]) { rm_w[id] = 0; push_act(K_RMW, id, 0); } break;
        case FO_RBUSY: if (rb_w) { rb_w = 0; push_act(K_RBUSY, 0, 0); } break;
        case FO_KWIN: if (kw_w[id]) { kw_w[id] = 0; push_act(K_KWIN, id, 0); } break;
        case FO_DSP: dsp_in(id >> 8, id & 255, v); break;
        case FO_RAMB: ramb_in(id >> 3, (int)(id & 7)); break;
        case FO_BUF: set_sig(id, v); break;
        case FO_MCLK:   // @(posedge n4): 0->1/x/z, x/z->1
            if (model_wait && ((old == V0 && v != V0) || (old >= 2 && v == V1))) { model_wait = 0; push_act(K_MODEL0, 0, 0); }
            break;
        case FO_BCLK:
            if (bench_wait_aclk && ((old == V0 && v != V0) || (old >= 2 && v == V1))) { bench_wait_aclk = 0; push_act(K_BENCH, 0, 0); }
            break;
        }
    }
}
#ifdef GS_MODEL_SPLIT   // net_tab.c (gensim.sh): the cycle model is in its own object and calls the runtime through these
void gsx_set_sig(uint32_t s, v4 v) { set_sig(s, v); }
void gsx_nba(uint64_t d, uint32_t code, uint32_t a, uint32_t b) { nba(d, code, a, b); }
#endif

// ------------------------------------------------------------------------------------------- LUT (FID_LUT6 + FID_SAMPLE + FID_RESOLVE)
static inline v4 fsel(v4 b, v4 g0, v4 g1) { return b == V1 ? g1 : b == V0 ? g0 : (g0 == g1 ? g0 : VX); }
// FID_RESOLVE's `fe = (fb === 1'b1) ? f1 : (fb === 1'b0) ? f0 : ((f0 === f1) ? f0 : 1'bx)` compiles to three vvp MUXZ
// .functors (M1 = fe, M2, M3, each evaluated as a coalesced ACTIVE event when an input changes) fed by three .cmp/eeq
// functors (immediate).  Fanout order of a reg = reverse of connection (f0: M2, M3, eeq; f1: M1, eeq; fb: eeq0, eeq1).
static inline void fe_sched(uint32_t i, int n) {
    lut_s *l = &L[i];
    if (!(l->fep & (1u << n))) { l->fep |= (uint8_t)(1u << n); push_act(K_LUTFE, i * 4 + n, 0); }
}
static inline void fe_in(uint32_t i, v4 *slot, v4 v, int n) { if (*slot != v) { *slot = v; fe_sched(i, n); } }
static void fe_recv_f0(uint32_t i) {
    lut_s *l = &L[i];
    fe_in(i, &l->m2t, l->fs0, 2);
    fe_in(i, &l->m3t, l->fs0, 3);
    fe_in(i, &l->m3s, l->fs0 == l->fs1 ? V1 : V0, 3);
}
static void fe_recv_f1(uint32_t i) {
    lut_s *l = &L[i];
    fe_in(i, &l->m1t, l->fs1, 1);
    fe_in(i, &l->m3s, l->fs0 == l->fs1 ? V1 : V0, 3);
}
static void fe_recv_fb(uint32_t i) {
    lut_s *l = &L[i];
    fe_in(i, &l->m2s, l->fb == V0 ? V1 : V0, 2);
    fe_in(i, &l->m1s, l->fb == V1 ? V1 : V0, 1);
}
static void fe_run(uint32_t a) {
    uint32_t i = a >> 2; int n = a & 3;
    lut_s *l = &L[i];
    l->fep &= (uint8_t)~(1u << n);
    if (n == 3) {
        v4 o = l->m3s == V1 ? l->m3t : VX;
        if (o != l->m3o) { l->m3o = o; fe_in(i, &l->m2f, o, 2); }
    } else if (n == 2) {
        v4 o = l->m2s == V1 ? l->m2t : l->m2f;
        if (o != l->m2o) { l->m2o = o; fe_in(i, &l->m1f, o, 1); }
    } else {
        v4 fe = l->m1s == V1 ? l->m1t : l->m1f;
        if (fe != l->fe) { l->fe = fe; if (l->w_fe) { l->w_fe = 0; push_act(K_RFE, i, 0); } }
    }
}
static inline void lut_set_or(uint32_t i, v4 v) { L[i].o_r = v; set_sig(lut_out[i], v); }
static inline void lut_set_fb(uint32_t i, v4 v) { if (L[i].fb != v) { L[i].fb = v; fe_recv_fb(i); } }
static inline void samp_wake(uint32_t sid) {     // FID_SAMPLE: armed -> #1
#ifdef NC_SAMP_INACT   // negative control: FID_SAMPLE's #1 wake put in the INACTIVE region of the next ps
    sched(now + 1, QI, K_SAMP, sid, 0);
#else
    sched(now + 1, QA, K_SAMP, sid, 0);
#endif
}
static inline void lut_tsched(uint32_t i, uint32_t node) {
    lut_s *l = &L[i];
    if (!(l->lp & (1u << node))) { l->lp |= (uint16_t)(1u << node); push_act(K_LUTM, i * 16 + node, 0); }
}
static void lut_trun(uint32_t a) {
    uint32_t i = a >> 4, node = a & 15;
    lut_s *l = &L[i];
    l->lp &= (uint16_t)~(1u << node);
    if (node < 8) {                         // MUXZ of pin k+1: u<k> = a<k+1> ? part hi : part lo
        uint32_t k = node;
        v4 s = l->cp[k];
        uint64_t v, x;
        if (s == V1) { v = l->pv[k][1]; x = l->px[k][1]; }
        else if (s == V0) { v = l->pv[k][0]; x = l->px[k][0]; }
        else { x = l->px[k][0] | l->px[k][1] | (l->pv[k][0] ^ l->pv[k][1]); v = l->pv[k][0] & ~x; }
        if (v == l->uv[k] && x == l->ux[k]) return;
        l->uv[k] = v; l->ux[k] = x;
        if (k == 0) {
            v4 f = (x & 1) ? VX : (v4)(v & 1);
            if (f != l->f) { l->f = f; if (l->sw[0]) { l->sw[0] = 0; samp_wake(i * 4 + 0); } }
        } else lut_tsched(i, 8 + k - 1);       // the .part pair of u<k>
    } else {                                // the .part pair of u<k+1> -> the MUXZ of pin k+1
        uint32_t k = node - 8, h = 1u << k;  // u<k+1> has 2h bits
        uint64_t m = (h >= 64) ? ~0ULL : ((1ULL << h) - 1);
        uint64_t lv0 = l->uv[k + 1] & m, lx0 = l->ux[k + 1] & m, hv = (l->uv[k + 1] >> h) & m, hx = (l->ux[k + 1] >> h) & m;
        if (lv0 == l->pv[k][0] && lx0 == l->px[k][0] && hv == l->pv[k][1] && hx == l->px[k][1]) return;
        l->pv[k][0] = lv0; l->px[k][0] = lx0; l->pv[k][1] = hv; l->px[k][1] = hx;
        lut_tsched(i, k);
    }
}
static void lut_cp(uint32_t a, v4 v) {
    uint32_t i = a >> 3, k = a & 7;
    lut_s *l = &L[i];
    if (l->cp[k] == v) return;
    l->cp[k] = v;
    uint8_t fl = lut_flags[i];
    // f6 / f5 is a chain of vvp .functors (u5 = a6 ? INIT[63:32] : INIT[31:0]; .part halves; one MUXZ per level;
    // f6 = a1 ? u1[1] : u1[0]), each evaluated as a coalesced ACTIVE event: a copy change on pin k+1 enters at that
    // level's MUXZ and reaches FID_SAMPLE 2k+1 hops later
    if (k < ((fl & LF_O5) ? 5 : 6)) lut_tsched(i, k);
    if ((fl & LF_META) && !((lut_fb[i] >> k) & 1)) {   // an input of the f6_0/f6_1 ufuncs
        if (!l->uf_pending) { l->uf_pending = 1; push_act(K_UFUNC, i, 0); }
    }
}
static void lut_ufunc(uint32_t i) {
    lut_s *l = &L[i];
    l->uf_pending = 0;
    int n = (lut_flags[i] & LF_O5) ? 5 : 6;
    v4 p0[6], p1[6];
    for (int k = 0; k < 6; k++) { int fbk = (lut_fb[i] >> k) & 1; p0[k] = fbk ? V0 : l->cp[k]; p1[k] = fbk ? V1 : l->cp[k]; }
    if (n == 5) { p0[5] = V0; p1[5] = V0; }
    uint64_t init = n == 5 ? (lut_init[i] & 0xffffffffULL) : lut_init[i];
    v4 f0 = lut_eval(init, p0, 6), f1 = lut_eval(init, p1, 6);
    if (f0 != l->f0) { l->f0 = f0; if (l->sw[1]) { l->sw[1] = 0; samp_wake(i * 4 + 1); } }
    if (f1 != l->f1) { l->f1 = f1; if (l->sw[2]) { l->sw[2] = 0; samp_wake(i * 4 + 2); } }
}
static void lut_step(uint32_t i);
static void lut_samp(uint32_t i, int k) {
    lut_s *l = &L[i];
    l->sw[k] = 1;
    if (k == 0) {
        if (l->fs != l->f) { l->fs = l->f; if (l->w_f) { l->w_f = 0; push_act(K_RF, i, 0); } }
    } else if (k == 1) {
        if (l->fs0 != l->f0) { l->fs0 = l->f0; fe_recv_f0(i); }
    } else {
        if (l->fs1 != l->f1) { l->fs1 = l->f1; fe_recv_f1(i); }
    }
}
static void lut_step(uint32_t i) {
    lut_s *l = &L[i];
    int32_t TLOOP = l->tloop, win = meta_win, tau = meta_tau;
    if (l->pend && now >= l->t_last + (uint64_t)(int64_t)TLOOP) { l->pend = 0; lut_set_fb(i, l->o_r); }
    l->fv = fsel(l->fb, l->fs0, l->fs1);
    if (meta_init_on && (int64_t)now < meta_init_t && l->fv != V0 && l->fv != V1) l->fv = l->o_r;
    v4 fv = l->fv;
    if (l->busy && (fv == V0 || fv == V1) && fv != l->vhold) {
        l->busy = 0;
        l->kc_next++;
        l->v_before = l->vhold;
        lut_set_or(i, fv);
        l->t_last = now;
        l->pend = 1;
        l->kq_next++;
        nba(TLOOP, K_KQ, i, (uint32_t)l->kq_next);
    } else if (l->busy) {
        ;   // FOLD (counted only)
    } else if (fv != l->o_r) {
        if ((fv == V0 || fv == V1) && (l->o_r == V0 || l->o_r == V1) && l->pend && fv == l->v_before
                && (now - l->t_last) < (uint64_t)(int64_t)TLOOP) {
            uint64_t p = now - l->t_last;
            l->runt_val = l->o_r;
            l->pend = 0;
            int32_t noise = dist_normal(&l->seed, 0, (win > 4) ? win / 4 : 1);
            int32_t delta = (int32_t)(uint32_t)(p - (uint64_t)(int64_t)(TLOOP - win / 2) + (uint64_t)(int64_t)noise);
            if (delta <= -(win / 2)) {
                lut_set_or(i, fv);
            } else {
                l->choose = (delta > 0) ? l->runt_val : fv;
                int32_t ad = (delta < 0) ? -delta : delta, trp;
                if (ad < 1) ad = 1;
                if (2 * ad < win) {
                    double trr = tau * log((1.0 * win) / (2.0 * ad));
                    trp = (trr > 40.0 * tau) ? 40 * tau : (int32_t)trr;
                } else trp = 0;
                l->vhold = fv;
                lut_set_or(i, meta_x ? VX : fv);
                l->busy = 1;
                l->kc_next++;
                nba(trp, K_KC, i, (uint32_t)l->kc_next);
            }
        } else {
            l->v_before = l->o_r;
            lut_set_or(i, fv);
            l->t_last = now;
            l->pend = 1;
            l->kq_next++;
            nba(TLOOP, K_KQ, i, (uint32_t)l->kq_next);
        }
    }
}

// ------------------------------------------------------------------------------------------- SELMUX2_1 (FID_MUX2)
static void mux_cp(uint32_t a, v4 v) {
    uint32_t i = a >> 2, k = a & 3;
    mux_s *m = &X[i];
    if (m->cp[k] == v) return;
    m->cp[k] = v;
    // `wire f = s0 ? d1 : d0` is a vvp MUXZ .functor: a change of an input schedules its evaluation as an ACTIVE
    // event (coalesced while pending), so FID_SAMPLE's @(f) wakes one active hop after the copy's NBA
    if (!m->fp) { m->fp = 1; push_act(K_MUXF, i, 0); }
}
static void mux_feval(uint32_t i) {
    mux_s *m = &X[i];
    m->fp = 0;
    v4 f = k_tern(m->cp[2], m->cp[1], m->cp[0]);
    if (f != m->f) { m->f = f; if (m->sw) { m->sw = 0; samp_wake(SAMP_MUX0 + i); } }
}
// ------------------------------------------------------------------------------------------- CARRY4 (fid)
// inputs: 0 CIN 1 CYINIT 2..5 DI0..3 6..9 S0..3 ; outputs 0..3 O0..3, 4..7 CO0..3
static v4 c4_f(const v4 *c, int o) {
    v4 ci = k_or(c[0], c[1]);
    v4 c0 = k_tern(c[6], ci, c[2]);
    if (o == 4) return c0;
    if (o == 0) return k_xor(c[6], ci);
    v4 c1 = k_tern(c[7], c0, c[3]);
    if (o == 5) return c1;
    if (o == 1) return k_xor(c[7], c0);
    v4 c2 = k_tern(c[8], c1, c[4]);
    if (o == 6) return c2;
    if (o == 2) return k_xor(c[8], c1);
    v4 c3 = k_tern(c[9], c2, c[5]);
    if (o == 7) return c3;
    return k_xor(c[9], c2);
}
static void c4_nsched(uint32_t i, uint32_t o, uint32_t n);
static void c4_cp(uint32_t a, v4 v) {
    uint32_t i = a >> 7, o = (a >> 4) & 7, k = a & 15;
    c4_s *c = &C[i];
    if (c->cp[o][k] == v) return;
    c->cp[o][k] = v;
    // prims.v's f_o<j> / f_co<j> compile to a chain of vvp .functors, each evaluated as an ACTIVE event when an input
    // changes (coalesced while pending): node 0 = cin | cyinit, node m+1 = s<m> ? node m : di<m> (m <= j; for O<j>
    // the top node j+1 is s<j> ^ node j instead).  A copy change enters at its node; FID_SAMPLE wakes when the top
    // node's value changes, i.e. (depth from that node) active hops after the copy's NBA.
    c4_nsched(i, o, k <= 1 ? 0 : k <= 5 ? k - 1 : k - 5);
}
static void c4_nsched(uint32_t i, uint32_t o, uint32_t n) {
    c4_s *c = &C[i];
    if (!(c->np[o] & (1u << n))) { c->np[o] |= (uint8_t)(1u << n); push_act(K_C4N, i << 6 | o << 3 | n, 0); }
}
static void c4_nrun(uint32_t a) {
    uint32_t i = a >> 6, o = (a >> 3) & 7, n = a & 7, j = o & 3;
    c4_s *c = &C[i];
    const v4 *p = c->cp[o];
    c->np[o] &= (uint8_t)~(1u << n);
    v4 v;
    if (n == 0) v = k_or(p[0], p[1]);
    else if (o < 4 && n == j + 1) v = k_xor(p[6 + j], c->nv[o][j]);
    else v = k_tern(p[6 + n - 1], c->nv[o][n - 1], p[2 + n - 1]);
    if (v == c->nv[o][n]) return;
    c->nv[o][n] = v;
    if (n < j + 1) { c4_nsched(i, o, n + 1); return; }
    if (v != c->f[o]) { c->f[o] = v; if (c->sw[o]) { c->sw[o] = 0; samp_wake(SAMP_C40 + i * 8 + o); } }
}

// ------------------------------------------------------------------------------------------- SLICE_FFX (fid)
static inline v4 nsf(const ff_s *f, v4 s, v4 c, v4 dd, v4 q, v4 SRVAL) { return (s == V1) ? SRVAL : k_tern(c, dd, q); }
static inline void ff_launch(uint32_t i, int32_t dly, int32_t g, v4 v) { nba((uint64_t)(int64_t)dly, K_FFTOK, i, (uint32_t)g | ((uint32_t)v << 30)); }
// tok carries g[31:0] and v; gen stays below 2^30 here (checked)
static void ff_law(ff_s *f, int32_t dlt, int32_t w, v4 vnew, v4 vold) {
    f->choose = (dlt > 0) ? vnew : vold;
    f->ad = (dlt < 0) ? -dlt : dlt;
    if (f->ad < 1) f->ad = 1;
    if (2 * f->ad < w) {
        double trr = f->tau * log((1.0 * w) / (2.0 * f->ad));
        f->trp = (trr > 40.0 * f->tau) ? 40 * f->tau : (int32_t)trr;
    } else f->trp = 0;
}
static void ff_resolve(ff_s *f, int32_t xoff, v4 vnew, v4 vold) {
    f->noise = dist_normal(&f->seed, 0, (f->ap > 4) ? f->ap / 4 : 1);
    f->delta = f->c0 - xoff + f->noise;
    ff_law(f, f->delta, f->ap, vnew, vold);
    f->n_meta++;
}
static void ff_runt(ff_s *f, int32_t pw, v4 vnew, v4 vold) {
    f->noise = dist_normal(&f->seed, 0, (f->wm > 4) ? f->wm / 4 : 1);
    f->delta = pw - f->mpw + f->noise;
    if (f->delta <= -(f->wm / 2)) { f->outc = vold; f->trp = 0; }
    else { ff_law(f, f->delta, f->wm, vnew, vold); f->outc = f->choose; }
    f->n_runt++;
}
static void ff_ck_thread(uint32_t i) {
    ff_s *f = &F[i];
    v4 SRVAL = ff_srval[i];
    v4 ck = f->ck, ckp = f->ckp;
    int32_t LQ = f->LQ;
    if ((ckp == V0 && ck != V0) || (ckp != V0 && ckp != V1 && ck == V1)) {
        f->gen++; f->cancelv &= ~(1ULL << (f->gen % 64));
        f->pre_rise = f->st;
        f->trp = 0;
        f->lowrunt = V0;
        if (ckp == V0 && ck == V1 && f->mpw > 0 && f->t_fall > 0)
            if (now - f->t_fall < (uint64_t)(int64_t)(f->mpw + f->wm / 2)) {
                v4 c1 = (f->sr == V1) ? V1 : f->ce;      // sr === 1'b1 || ce
                if (c1 == V1)
                    if (nsf(f, f->sr, f->ce, f->d, f->st, SRVAL) != f->st) f->lowrunt = V1;
            }
        if (f->lowrunt == V1) {
            ff_runt(f, (int32_t)(now - f->t_fall), nsf(f, f->sr, f->ce, f->d, f->st, SRVAL), f->st);
            f->st = f->outc;
            ff_launch(i, LQ + f->trp, f->gen, f->outc);
        } else if (f->t_in > 0 && now - f->t_in < (uint64_t)(int64_t)f->tsu) {
            f->nw = nsf(f, f->sr, f->ce, f->d, f->st, SRVAL);
            f->od = nsf(f, f->sr_last, f->ce_last, f->d_last, f->st, SRVAL);
            if (f->nw == f->od && (f->nw == V0 || f->nw == V1)) {
                f->st = f->nw; ff_launch(i, LQ, f->gen, f->nw);
            } else {
                ff_resolve(f, -(int32_t)(now - f->t_in), f->nw, f->od);
                f->st = f->choose;
                ff_launch(i, LQ + f->trp, f->gen, f->choose);
            }
        } else if (f->sr == V1) {
            f->st = SRVAL; ff_launch(i, LQ, f->gen, SRVAL);
        } else if (f->ce == V1) {
            f->st = f->d; ff_launch(i, LQ, f->gen, f->d);
        }
        f->g_rise = f->gen; f->lq_rise = LQ + f->trp;
        f->t_ck = now;
        f->rise_clean = (ckp == V0 && ck == V1);
        f->t_rise = f->rise_clean ? now : 0;
    } else if ((ckp == V1 && ck != V1) || (ckp != V0 && ckp != V1 && ck == V0)) {
        f->highrunt = V0;
        if (f->st != f->pre_rise && ckp == V1 && ck == V0 && f->mpw > 0 && f->t_rise > 0)
            if (now - f->t_rise < (uint64_t)(int64_t)(f->mpw + f->wm / 2) && f->g_rise == f->gen) f->highrunt = V1;
        if (f->highrunt == V1) {
            f->p = (int32_t)(now - f->t_rise);
            ff_runt(f, f->p, f->st, f->pre_rise);
            if (!(f->outc == f->st && f->trp == 0)) {
                f->cancelv |= 1ULL << (f->g_rise % 64);
                f->gen++; f->cancelv &= ~(1ULL << (f->gen % 64));
                f->st = f->outc;
                f->dl = (int32_t)(uint32_t)(f->t_rise + (uint64_t)(int64_t)f->lq_rise + (uint64_t)(int64_t)f->trp - now);
                ff_launch(i, (f->dl > 0) ? f->dl : 0, f->gen, f->outc);
            }
        }
        f->t_fall = (ckp == V1 && ck == V0) ? now : 0;
    }
    f->ckp = ck;
}
static void ff_sr_thread(uint32_t i) {
    ff_s *f = &F[i];
    if (ff_async[i] && f->sr == V1) {
        f->cancelv |= 1ULL << (f->g_rise % 64);
        f->gen++; f->cancelv &= ~(1ULL << (f->gen % 64));
        f->st = ff_srval[i];
        ff_launch(i, f->LQ, f->gen, ff_srval[i]);
    }
}
static void ff_dcs_thread(uint32_t i) {
    ff_s *f = &F[i];
    v4 SRVAL = ff_srval[i];
    if (ff_async[i] && f->sr == V1) ;
    else if (f->t_ck > 0 && now - f->t_ck < (uint64_t)(int64_t)f->thd) {
        f->nw = nsf(f, f->sr, f->ce, f->d, f->pre_rise, SRVAL);
        if (!(f->nw == f->st && (f->nw == V0 || f->nw == V1))) {
            ff_resolve(f, (int32_t)(now - f->t_ck), f->nw, f->st);
            if (f->delta > 0) { f->st = f->nw; ff_launch(i, f->LQ + f->trp, f->g_rise, f->nw); }
        }
    }
    f->t_in = now;
    f->sr_last = f->sr_now; f->ce_last = f->ce_now; f->d_last = f->d_now;
    f->sr_now = f->sr; f->ce_now = f->ce; f->d_now = f->d;
}
static void ff_cp(uint32_t a, v4 v) {
    uint32_t i = a >> 2, k = a & 3;
    ff_s *f = &F[i];
    v4 *c = k == 0 ? &f->ck : k == 1 ? &f->d : k == 2 ? &f->ce : &f->sr;
    if (*c == v) return;
    *c = v;
    if (k == 0) { if (f->w_ck) { f->w_ck = 0; push_act(K_FFT_CK, i, 0); } }
    else if (k == 3) {
        // `always @(sr)` and `always @(d or ce or sr)` both wake; they touch disjoint state on any sr value (async
        // set only when sr==1, where the other does nothing but t_in / the *_last shift), so their order is free
        if (f->w_sr) { f->w_sr = 0; push_act(K_FFT_SR, i, 0); }
        if (f->w_dcs) { f->w_dcs = 0; push_act(K_FFT_DCS, i, 0); }
    } else { if (f->w_dcs) { f->w_dcs = 0; push_act(K_FFT_DCS, i, 0); } }
}
static void ff_tok(uint32_t i, uint32_t b) {
    ff_s *f = &F[i];
    uint64_t g = b & 0x3fffffff; v4 v = b >> 30;
    if (f->tok_def && f->tok_gen == g && f->tok_v == v) return;
    f->tok_def = 1; f->tok_gen = g; f->tok_v = v;
    if (f->w_tok) { f->w_tok = 0; push_act(K_FFT_TOK, i, 0); }
}
// ------------------------------------------------------------------------------------------- SLICE_LATX (fid)
static void lat_cp(uint32_t a, v4 v) {
    uint32_t i = a >> 2, k = a & 3;
    lat_s *t = &LT[i];
    v4 *c = k == 0 ? &t->ck : k == 1 ? &t->d : k == 2 ? &t->ce : &t->sr;
    if (*c == v) return;
    *c = v;
    if (t->w) { t->w = 0; sched(now + 1, QA, K_LATT, i, 0); }   // armed; #1 (the order argument as FID_SAMPLE)
}
static void lat_eval(uint32_t i) {
    lat_s *t = &LT[i];
    t->w = 1;
    v4 GH = lat_ghigh[i], q = t->q;
    if (t->sr == V1) q = lat_srval[i];
    else if (t->sr != V0) q = VX;
    else if (t->ck == GH && t->ce == V1) q = t->d;
    else if ((t->ck != GH && t->ck != (GH ^ 1)) || t->ce == VX) q = (q == t->d) ? q : VX;
    t->q = q;
    set_sig(lat_out[i], q);
}

// ------------------------------------------------------------------------------------------- pin-copy threads
static void pin_run(uint32_t p) {
    pin_wait[p] = 1;
    uint32_t cell = pin_cell[p], k = pin_k[p];
    v4 v = val[pin_sig[p]];
    switch (pin_type[p]) {
    case PT_LUT: nba(L[cell].d[k], K_LUTCP, cell * 8 + k, v); break;
    case PT_MUX: nba(X[cell].d[k], K_MUXCP, cell * 4 + k, v); break;
    case PT_C4: {
        // always @(PIN) begin pin_o0 <= ...; ...; pin_co3 <= ...; end -- the outputs in prims.v's order (O0..O3, CO0..CO3)
        for (int o = 0; o < 8; o++) {
            int ai = c4_arc[k][o];
            if (ai < 0 || !(c4_used[cell] & (1 << o))) continue;
            int32_t T = DLY[DB_C4 + cell * N_C4ARC + ai];
            nba(T > 0 ? T - 1 : 0, K_C4CP, cell << 7 | o << 4 | k, v);
        }
        break; }
    case PT_FF: nba(k == 0 ? 1 : 0, K_FFCP, cell * 4 + k, v); break;
    case PT_LAT: nba(LT[cell].e, K_LATCP, cell * 4 + k, v); break;
    case PT_BUFG: nba(DLY[DB_BUFG], K_SIG, bufg_out, v); break;
    }
}
// K_NETRUN: the ICBUF threads of net s, each `o <= #D I`; collapsed (default): an ICBUF whose reader is a LUT / MUX /
// CARRY4 / LAT pin schedules that pin's copy NBA(s) at D + d directly (the w-net NBA and the pin thread skipped: the
// copy lands in round 1 of now+D+d either way, and those consumers are pure functions read through a sampler)
// ORDER (2026-12-22, gen_cover): the ICBUFs of one net share ONE vvp event (iverilog merges the `@(I)` probes of one
// nexus: a single `.event anyedge` that every ICBUF thread %waits on), and its wait list comes back in the opposite
// order after each wake.  So the ICBUF threads -- and their `o <= #D I` events of one time step -- run in netlist order
// on the net's 1st, 3rd, 5th ... wake and in reverse netlist order on the 2nd, 4th ...  (iverilog 12 toy:
// research/data/speed/gen/stage4/ord_toy.v, six transitions.)  Only an order-sensitive reader shows it: two RAMB18s
// clocked through ICBUFs of equal D print their VIOLATION lines in this order (Dynamatic fill s1: 5657 ps, the clock
// net's 2nd wake, reverse).  ic_par = the parity of the net's wakes.  GENSIM_ICFWD (compile-time) = stage 3's order
// (always netlist order).
static uint8_t *ic_par;        // per net: the parity of its ICBUF event's wakes (init_state allocates it)
static void net_run(uint32_t s) {
    ic_wait[s] = 1;
    v4 v = val[s];
    uint32_t j0 = net_ic_start[s], nj = net_ic_start[s + 1] - j0;
#ifdef GENSIM_ICFWD
    int rev = 0;
#else
    int rev = ic_par[s]; ic_par[s] ^= 1;
#endif
    for (uint32_t i = 0; i < nj; i++) {
        uint32_t j = rev ? j0 + nj - 1 - i : j0 + i;
        uint32_t k = net_ic[j];
        int32_t D = DLY[k];
        // at time 0 the `#0` pin samplings (INACTIVE) schedule copy NBAs too, and a collapsed NBA scheduled from the
        // ACTIVE region would land before them in the same slot (a D=0 ICBUF on a constant): no collapse at t=0
#ifdef NC_T0COLLAPSE   // negative control: the ordering defect found on 12-21 (collapse also at time 0)
        if (faithful || !ic_coll[k]) { nba(D, K_SIG, ic_out[k], v); continue; }
#else
        if (faithful || !ic_coll[k] || now == 0) { nba(D, K_SIG, ic_out[k], v); continue; }
#endif
        uint32_t p = ic_pin[k], cell = pin_cell[p], pk = pin_k[p];
        switch (pin_type[p]) {
        case PT_LUT: nba(D + L[cell].d[pk], K_LUTCP, cell * 8 + pk, v); break;
        case PT_MUX: nba(D + X[cell].d[pk], K_MUXCP, cell * 4 + pk, v); break;
        case PT_C4:
            for (int o = 0; o < 8; o++) {
                int ai = c4_arc[pk][o];
                if (ai < 0 || !(c4_used[cell] & (1 << o))) continue;
                int32_t T = DLY[DB_C4 + cell * N_C4ARC + ai];
                nba(D + (T > 0 ? T - 1 : 0), K_C4CP, cell << 7 | o << 4 | pk, v);
            }
            break;
        case PT_LAT: nba(D + LT[cell].e, K_LATCP, cell * 4 + pk, v); break;
        }
    }
}
// time 0, INACTIVE: every cell's `initial begin #0; copy <= #(d) PIN; ... end`
static void t0_sample(void) {
    for (uint32_t p = 0; p < N_PIN; p++) {
        uint32_t cell = pin_cell[p], k = pin_k[p];
        v4 v = val[pin_sig[p]];
        switch (pin_type[p]) {
        case PT_LUT: if (v != L[cell].cp[k]) nba(L[cell].d[k], K_LUTCP, cell * 8 + k, v); break;
        case PT_MUX: if (v != X[cell].cp[k]) nba(X[cell].d[k], K_MUXCP, cell * 4 + k, v); break;
        case PT_C4:
            for (int o = 0; o < 8; o++) {
                int ai = c4_arc[k][o];
                if (ai < 0 || !(c4_used[cell] & (1 << o))) continue;
                if (v == C[cell].cp[o][k]) continue;
                int32_t T = DLY[DB_C4 + cell * N_C4ARC + ai];
                nba(T > 0 ? T - 1 : 0, K_C4CP, cell << 7 | o << 4 | k, v);
            }
            break;
        case PT_FF: nba(k == 0 ? 1 : 0, K_FFCP, cell * 4 + k, v); break;
        case PT_LAT: nba(LT[cell].e, K_LATCP, cell * 4 + k, v); break;
        case PT_BUFG: nba(DLY[DB_BUFG], K_SIG, bufg_out, v); break;
        }
    }
    // unconnected / tied LUT pins and the O5 variant's A6 are never sampled differently from x: nothing to do
}

// ------------------------------------------------------------------------------------------- the gsplit cycle model
static uint64_t gs_tprev = 0, gs_half;
static void model_body0(void) {
#if GENSIM_VCD
    if (gs_tprev > 0) { uint64_t h = (now - gs_tprev) / 2; if (h != gs_half) { gs_half = h; vcd_note(VCD_GH); } }
    if (gs_tprev != now) { gs_tprev = now; vcd_note(VCD_GT); }
#else
    if (gs_tprev > 0) gs_half = (now - gs_tprev) / 2;
    gs_tprev = now;
#endif
    gs_comb();
    gs_nexts();
    gs_async();
    gs_outq(0);
    tdelay(gs_half, K_MODEL1, 0, 0);
}
static void model_body1(void) { gs_ocomb(); gs_outc(); model_wait = 1; }

// ------------------------------------------------------------------------------------------- the PS7 bench (ps7_bench.v, v1 vector files)
#ifdef HOST_DYN38
#include "bench_dyn.c"
#else
#include "bench.c"
#endif

// ------------------------------------------------------------------------------------------- dispatch
static void dispatch(ev_t *e) {
    uint32_t a = e->a, b = e->b;
    switch (e->code) {
    case K_SIG: set_sig(a, b); break;
    case K_ICRUN: ic_wait[a] = 1; nba(DLY[a], K_SIG, ic_out[a], val[ic_in[a]]); break;
    case K_PINRUN: pin_run(a); break;
    case K_LUTCP: lut_cp(a, b); break;
    case K_LUTM: lut_trun(a); break;
    case K_LUTFE: fe_run(a); break;
    case K_MUXCP: mux_cp(a, b); break;
    case K_C4CP: c4_cp(a, b); break;
    case K_FFCP: ff_cp(a, b); break;
    case K_LATCP: lat_cp(a, b); break;
    case K_SAMP:
        if (a < SAMP_MUX0) lut_samp(a >> 2, a & 3);
        else if (a < SAMP_C40) { uint32_t i = a - SAMP_MUX0; X[i].sw = 1; if (X[i].fs != X[i].f) { X[i].fs = X[i].f; set_sig(mux_out[i], X[i].f); } }
        else { uint32_t i = (a - SAMP_C40) >> 3, o = (a - SAMP_C40) & 7; C[i].sw[o] = 1;
               if (C[i].fs[o] != C[i].f[o]) { C[i].fs[o] = C[i].f[o]; set_sig(c4_out[i * 8 + o], C[i].f[o]); } }
        break;
    case K_UFUNC: lut_ufunc(a); break;
    case K_RF: L[a].w_f = 1; if (!L[a].on) lut_set_or(a, L[a].fs); break;
    case K_RFE: if (L[a].on) lut_step(a); L[a].w_fe = 1; break;
    case K_RKQ: if (L[a].on) lut_step(a); L[a].w_kq = 1; break;
    case K_RKC: {
        lut_s *l = &L[a];
        if (l->on && l->busy && l->kc == l->kc_next) {
            l->busy = 0; lut_set_or(a, l->choose); lut_set_fb(a, l->choose); lut_step(a);
        }
        l->w_kc = 1; break; }
    case K_KQ: if (L[a].kq != (int32_t)b) { L[a].kq = b; if (L[a].w_kq) { L[a].w_kq = 0; push_act(K_RKQ, a, 0); } } break;
    case K_KC: if (L[a].kc != (int32_t)b) { L[a].kc = b; if (L[a].w_kc) { L[a].w_kc = 0; push_act(K_RKC, a, 0); } } break;
    case K_FFTOK: ff_tok(a, b); break;
    case K_FFT_TOK: { ff_s *f = &F[a]; f->w_tok = 1;
        if (!((f->cancelv >> (f->tok_gen % 64)) & 1)) { f->Q = f->tok_v; set_sig(ff_out[a], f->tok_v); } break; }
    case K_FFT_CK: ff_ck_thread(a); F[a].w_ck = 1; break;
    case K_FFT_SR: ff_sr_thread(a); F[a].w_sr = 1; break;
    case K_FFT_DCS: ff_dcs_thread(a); F[a].w_dcs = 1; break;
    case K_LATT: lat_eval(a); break;
    case K_MODEL0: model_body0(); break;
    case K_MODEL1: model_body1(); break;
    case K_MODELI: gs_comb(); gs_async(); gs_comb(); gs_outq(1); gs_outc(); break;
    case K_BENCH: bench_resume(); break;
    case K_FCLK: fclk_toggle(); break;
    case K_TEND: tend_fire(); break;
    case K_T0: t0_sample(); break;
    case K_NETRUN: net_run(a); break;
    case K_RAMT: ram_thread(a >> 3, (int)(a & 7)); break;
    case K_RAMQ: ram_qthread(a >> 1, (int)(a & 1)); break;
    case K_RAMDQ: ram_dq(a, b); break;
    case K_RMW: rm_ts[a] = now; sched(now + 1, QA, K_RMS, a, 0); break;     // armed = 1; ts = $time; #1
    case K_RMS: rm_edge(a, rm_enc(val[rm_net[a]]), rm_ts[a]); rm_w[a] = 1; break;
    case K_RBUSY: { v4 v = val[rm_busy]; if (rb_q == V1 && v == V0) { rm_report(rm_batch); rm_batch++; } rb_q = v; rb_w = 1; break; }
    case K_RMEND: rm_report(-1); break;
    case K_KWIN: kw_run(a); break;
    case K_DSPP: dsp_part_run(a >> 8, a & 255); break;
    case K_RAMB: ramb_run(a >> 4, (int)(a & 15), b); break;
    case K_RAMX: RAM[a >> 3].xp[a & 7] = 0; ram_in_now(a >> 3, (int)(a & 7)); break;
    case K_MUXF: mux_feval(a); break;
    case K_C4N: c4_nrun(a); break;
#ifdef HOST_DYN38
    case K_HPART: hpart_run(a); break;
#endif
    case K_DSPO: set_sig(dsp_outs[(a >> 8) * DSP_NOUT + (a & 255)], DSPS[a >> 8].cur[a & 255]); break;
    default: fprintf(stderr, "bad event %u\n", e->code); exit(3);
    }
}

// ------------------------------------------------------------------------------------------- trace (VCD-like, for the vvp comparison)
static void trace_flush(void) {
    for (uint32_t k = 0; k < trace_n; k++) {
        uint32_t s = trace_chg[k]; trace_mark[s] = 0;
        if (val[s] != trace_last[s]) { trace_last[s] = val[s]; fprintf(trace_f, "%llu %s %c\n", (unsigned long long)trace_t, sig_name(s), "01xz"[val[s]]); }
    }
    trace_n = 0;
}

#if GENSIM_VCD
// ------------------------------------------------------------------------------------------- VCD (-vcd FILE)
enum { VK_SIG, VK_PARAM, VK_M, VK_NN, VK_MO, VK_C4, VK_GH, VK_GT, VK_ALIAS };   // gen_sim.py's
static void vcd_bits64(uint64_t x, char *b) {     // iverilog's truncate_bitvec of a known value: no leading zeros, "0" for 0
    char t[65]; int n = 0;
    do { t[n++] = (char)('0' + (x & 1)); x >>= 1; } while (x);
    for (int i = 0; i < n; i++) b[i] = t[n - 1 - i];
    b[n] = 0;
}
static void vcd_val(uint32_t k) {
    uint32_t i = vcd_idx[k];
    v4 v;
    switch (vcd_kind[k]) {
    case VK_SIG: case VK_MO: v = val[i]; break;
    case VK_M: v = M[i]; break;
    case VK_NN: v = NN[i]; break;
    case VK_C4: v = c4_; break;
    case VK_GH: case VK_GT: { char b[66]; vcd_bits64(vcd_kind[k] == VK_GH ? gs_half : gs_tprev, b); fprintf(vcd_f, "b%s %s\n", b, vcd_id[k]); return; }
    default: return;
    }
    fputc("01xz"[v], vcd_f); fputs(vcd_id[k], vcd_f); fputc('\n', vcd_f);
}
static void vcd_open(const char *path, const char *shown) {
    vcd_f = fopen(path, "w");
    if (!vcd_f) { perror(path); exit(2); }
    static char buf[1 << 20]; setvbuf(vcd_f, buf, _IOFBF, sizeof buf);
    printf("VCD info: dumpfile %s opened for output.\n", shown);
    vcd_mark = calloc(VCD_NV, 1); vcd_chg = malloc(4 * VCD_NV); vcd_id = malloc(8 * (size_t)VCD_NV);
    for (uint32_t k = 0, c = 0; k < VCD_NV; k++) {   // sys_vcd.c gen_new_vcd_id: a counter in base 94 from '!', low digit
        if (vcd_kind[k] == VK_ALIAS) { memcpy(vcd_id[k], vcd_id[vcd_idx[k]], 8); continue; }   // first; a nexus seen: its id
        uint32_t v = c++; int i = 0;
        do { vcd_id[k][i++] = (char)(33 + v % 94); v /= 94; } while (v && i < 7);
        vcd_id[k][i] = 0;
        if (vcd_kind[k] == VK_GH) VCD_GH = k;
        if (vcd_kind[k] == VK_GT) VCD_GT = k;
    }
    time_t wt = time(NULL);
    fprintf(vcd_f, "$date\n\t%s$end\n$version\n\tIcarus Verilog\n$end\n$timescale\n\t1ps\n$end\n", asctime(localtime(&wt)));
    fprintf(vcd_f, "$scope module tb_ps $end\n$scope module dut $end\n");
    for (uint32_t k = 0; k < VCD_NV; k++) {
        const char *ty = vcd_kind[k] == VK_SIG ? "wire" : vcd_kind[k] == VK_PARAM ? "parameter" : "reg";
        if (vcd_kind[k] != VK_PARAM && vcd_width[k] > 1)
            fprintf(vcd_f, "$var %s %u %s %s [%u:0] $end\n", ty, vcd_width[k], vcd_id[k], vcd_name[k], vcd_width[k] - 1u);
        else
            fprintf(vcd_f, "$var %s %u %s %s $end\n", ty, vcd_width[k], vcd_id[k], vcd_name[k]);
    }
    fprintf(vcd_f, "$upscope $end\n$upscope $end\n");
    vcd_on = 1; vcd_t = 0; vcd_cur = 0; vcd_hdr = 0;
}
// the end of time step vcd_t: at time 0 the $dumpvars checkpoint (every variable, latest-declared first, after the
// parameters' $dumpall), afterwards the noted variables
static void vcd_flush(void) {
    if (!vcd_hdr) {
        vcd_hdr = 1;
        fprintf(vcd_f, "$enddefinitions $end\n$comment Show the parameter values. $end\n$dumpall\n");
        for (uint32_t k = VCD_NV; k-- > 0;) if (vcd_kind[k] == VK_PARAM) fprintf(vcd_f, "b%s %s\n", vcd_pval[vcd_idx[k]], vcd_id[k]);
        fprintf(vcd_f, "$end\n#%llu\n$dumpvars\n", (unsigned long long)vcd_t);
        for (uint32_t k = VCD_NV; k-- > 0;) if (vcd_kind[k] != VK_PARAM && vcd_kind[k] != VK_ALIAS) vcd_val(k);
        fprintf(vcd_f, "$end\n");
        vcd_cur = vcd_t;
        for (uint32_t j = 0; j < vcd_n; j++) vcd_mark[vcd_chg[j]] = 0;
        vcd_n = 0;
        return;
    }
    if (!vcd_n) return;
    if (vcd_t != vcd_cur) { fprintf(vcd_f, "#%llu\n", (unsigned long long)vcd_t); vcd_cur = vcd_t; }
    for (uint32_t j = vcd_n; j-- > 0;) { uint32_t k = vcd_chg[j]; vcd_mark[k] = 0; vcd_val(k); }
    vcd_n = 0;
}
static void vcd_close(void) {     // sys_vcd.c finish_cb: the finish time, if no change was written at it
    vcd_flush();
    if (now != vcd_cur) fprintf(vcd_f, "#%llu\n", (unsigned long long)now);
    fclose(vcd_f); vcd_f = NULL; vcd_on = 0;
}
#endif

static void load_delays(const char *path) {
    FILE *fp = fopen(path, "rb");
    if (!fp) { perror(path); exit(2); }
    char hash[65] = {0}; uint32_t n = 0;
    if (fread(hash, 1, 64, fp) != 64 || fread(&n, 4, 1, fp) != 1) { fprintf(stderr, "%s: short header\n", path); exit(2); }
    if (strcmp(hash, STRUCT_HASH)) { fprintf(stderr, "%s: structure hash %s != compiled %s (another route or another split): regenerate\n", path, hash, STRUCT_HASH); exit(2); }
    if (n != N_DLY) { fprintf(stderr, "%s: %u delays, compiled for %u\n", path, n, N_DLY); exit(2); }
    if (DB_MUX - DB_LUT != 7 * N_LUT || DB_C4 - DB_MUX != 3 * N_MUX || DB_FF - DB_C4 != N_C4ARC * N_C4 ||
        DB_LAT - DB_FF != 3 * N_FF || DB_BUFG - DB_LAT != N_LAT || DB_OUTQ - DB_BUFG != 1 || DB_LUT != N_IC ||
        DB_RAMB - DB_RAM != 12 * N_RAM || DB_DSP - DB_RAMB != 8 * N_RAMB || DB_RMON - DB_DSP != 48 * N_DSP || N_DLY - DB_RMON != (RM_N > 0 ? 1u : 0u)) {
        fprintf(stderr, "delay table layout does not match the cell counts\n"); exit(2);
    }
    DLY = malloc(sizeof(int32_t) * N_DLY);
    if (fread(DLY, 4, N_DLY, fp) != N_DLY) { fprintf(stderr, "%s: short\n", path); exit(2); }
    fclose(fp);
}

static void init_state(void) {
    lut_masks();
    val = malloc(N_SIG); for (uint32_t s = 0; s < N_SIG; s++) val[s] = VX;
    ic_wait = malloc(N_SIG); memset(ic_wait, 1, N_SIG);
    ic_par = calloc(N_SIG, 1);
    pin_wait = malloc(N_PIN); memset(pin_wait, 1, N_PIN);
    pa_int("FID_LEVEL_PS", &fid_level);
    pa_int("META_OFF", &meta_off); pa_int("META_TAU", &meta_tau); pa_int("META_WIN", &meta_win);
    pa_int("META_SEED", &meta_gseed); pa_int("META_VERBOSE", &meta_verbose); pa_int("META_X", &meta_x);
    meta_init_on = pa_int("META_INIT", &meta_init_v); pa_int("META_INIT_T", &meta_init_t);
    pa_int("META_TAU_FF", &ff_tau); pa_int("META_FFW", &ff_wff); ff_mpw_set = pa_int("FF_MPW", &ff_mpw); ff_wm_set = pa_int("FF_MPW_WIN", &ff_wm);
    if (meta_verbose) fprintf(stderr, "note: +META_VERBOSE lines are not produced by this prototype\n");
    int lv = fid_level;
    L = calloc(N_LUT, sizeof(lut_s));
    for (uint32_t i = 0; i < N_LUT; i++) {
        lut_s *l = &L[i];
        for (int k = 0; k < 6; k++) l->cp[k] = VX;
        l->f = l->f0 = l->f1 = l->fs = l->fs0 = l->fs1 = VX;
        l->sw[0] = l->sw[1] = l->sw[2] = 1;
        l->w_f = l->w_fe = l->w_kq = l->w_kc = 1;
        l->o_r = l->fb = l->v_before = l->runt_val = l->choose = l->fv = l->vhold = VX;
        l->fe = VX;
        const int32_t *T = &DLY[DB_LUT + i * 7];
        int32_t d[6];
        if (lut_flags[i] & LF_O5) {
            d[0] = T[0] + 2 * lv - 1; d[1] = T[1] + lv - 1; d[2] = T[2] - 1; d[3] = T[3] - lv - 1; d[4] = T[4] - 2 * lv - 1; d[5] = 0;
        } else {
            d[0] = T[0] + (5 * lv) / 2 - 1; d[1] = T[1] + (3 * lv) / 2 - 1; d[2] = T[2] + lv / 2 - 1;
            d[3] = T[3] - lv / 2 - 1; d[4] = T[4] - (3 * lv) / 2 - 1; d[5] = T[5] - (5 * lv) / 2 - 1;
        }
        for (int k = 0; k < 6; k++) l->d[k] = d[k] < 0 ? 0 : d[k];
        l->tloop = T[6];
        int seed6 = (lut_flags[i] & LF_O5) ? 2 * (int)lut_seed[i] : 2 * (int)lut_seed[i] + 1;
        l->seed = seed6 * 7919 + meta_gseed * 104729 + 17;
        l->on = (lut_flags[i] & LF_META) && l->tloop != 0 && !meta_off;
        if (l->tloop != 0 && meta_init_on && (lut_flags[i] & LF_META)) { l->o_r = meta_init_v & 1; l->fb = meta_init_v & 1; }
        // non-feedback cells: f6_0 = f6_1 = 1'b0 constants; their samplers fire once at t=0 (+1): handled in t0
        if (!(lut_flags[i] & LF_META)) { l->f0 = V0; l->f1 = V0; }
        {   // the mux tree's functors with every select at x (vvp's time-0 values); the top part pair is INIT's halves
            int n = (lut_flags[i] & LF_O5) ? 5 : 6;
            uint64_t init = n == 5 ? (lut_init[i] & 0xffffffffULL) : lut_init[i];
            uint32_t h = 1u << (n - 1);
            uint64_t m = (h >= 64) ? ~0ULL : ((1ULL << h) - 1);
            l->pv[n - 1][0] = init & m; l->pv[n - 1][1] = (init >> h) & m; l->px[n - 1][0] = l->px[n - 1][1] = 0;
            for (int k = n - 1; k >= 0; k--) {
                uint64_t x = l->px[k][0] | l->px[k][1] | (l->pv[k][0] ^ l->pv[k][1]);
                l->ux[k] = x; l->uv[k] = l->pv[k][0] & ~x;
                if (k > 0) {
                    uint32_t hh = 1u << (k - 1);
                    uint64_t mm = (1ULL << hh) - 1;
                    l->pv[k - 1][0] = l->uv[k] & mm; l->px[k - 1][0] = l->ux[k] & mm;
                    l->pv[k - 1][1] = (l->uv[k] >> hh) & mm; l->px[k - 1][1] = (l->ux[k] >> hh) & mm;
                }
            }
            l->lp = 0;
        }
        // fe's MUXZ chain at time 0: f0 = f1 = x, fb = x (or +META_INIT's value)
        l->m3t = l->m2t = l->m2f = l->m1t = l->m1f = l->m3o = l->m2o = VX; l->m3s = V1;
        l->m2s = l->fb == V0 ? V1 : V0; l->m1s = l->fb == V1 ? V1 : V0; l->fep = 0;
    }
    X = calloc(N_MUX, sizeof(mux_s));
    for (uint32_t i = 0; i < N_MUX; i++) {
        for (int k = 0; k < 3; k++) { X[i].cp[k] = VX; int32_t T = DLY[DB_MUX + i * 3 + k]; X[i].d[k] = T > 0 ? T - 1 : 0; }
        X[i].f = X[i].fs = VX; X[i].sw = 1;
    }
    C = calloc(N_C4 ? N_C4 : 1, sizeof(c4_s));
    for (uint32_t i = 0; i < N_C4; i++) {
        memset(C[i].cp, VX, sizeof(C[i].cp));
        for (int o = 0; o < 8; o++) { C[i].f[o] = C[i].fs[o] = VX; C[i].sw[o] = 1; for (int n = 0; n < 6; n++) C[i].nv[o][n] = VX; }
    }
    F = calloc(N_FF ? N_FF : 1, sizeof(ff_s));
    for (uint32_t i = 0; i < N_FF; i++) {
        ff_s *f = &F[i];
        f->ck = f->d = f->ce = f->sr = VX;
        f->w_tok = f->w_ck = f->w_sr = f->w_dcs = 1;
        f->tok_def = 0;
        f->ckp = f->sr_last = f->ce_last = f->d_last = f->sr_now = f->ce_now = f->d_now = VX;
        f->pre_rise = f->nw = f->od = f->rise_clean = f->outc = f->choose = f->lowrunt = f->highrunt = VX;
        f->Q = ff_init[i]; f->st = ff_init[i];
        f->tau = ff_tau; f->wff = ff_wff; f->gseed = meta_gseed;
        f->mpw = ff_mpw; f->wm = ff_wm; if (f->wm < 2) f->wm = 2;
        f->seed = (int32_t)ff_seed[i] * 6151 + f->gseed * 98317 + 29;
        int32_t TCKQ = DLY[DB_FF + i * 3], TSU = DLY[DB_FF + i * 3 + 1], THD = DLY[DB_FF + i * 3 + 2];
        f->tckq = TCKQ;
        f->tsu = TSU > 0 ? TSU : f->wff / 2;
        f->thd = THD > 0 ? THD : f->wff / 2;
        f->ap = f->tsu + f->thd;
        f->c0 = (f->thd - f->tsu) / 2;
        f->LQ = TCKQ > 1 ? TCKQ - 1 : 0;
    }
    LT = calloc(N_LAT ? N_LAT : 1, sizeof(lat_s));
    for (uint32_t i = 0; i < N_LAT; i++) {
        LT[i].ck = LT[i].d = LT[i].ce = LT[i].sr = VX; LT[i].q = lat_init[i]; LT[i].w = 1;
        int32_t T = DLY[DB_LAT + i]; LT[i].e = T > 0 ? T - 1 : 0;
    }
    model_init_regs();
    gs_half = GS_HALF0;
}

int main(int argc, char **argv) {
    g_argc = argc; g_argv = argv;
    const char *dly = NULL, *trace = NULL, *vcd = NULL;
    for (int i = 1; i < argc; i++) {
        if (!strcmp(argv[i], "-d") && i + 1 < argc) dly = argv[++i];
        else if (!strcmp(argv[i], "-trace") && i + 1 < argc) trace = argv[++i];
        else if (!strcmp(argv[i], "-trace-end") && i + 1 < argc) trace_end = strtoull(argv[++i], NULL, 10);
        else if (!strcmp(argv[i], "-trace-from") && i + 1 < argc) trace_from = strtoull(argv[++i], NULL, 10);
        else if (!strcmp(argv[i], "-vcd") && i + 1 < argc) vcd = argv[++i];
        else if (!strcmp(argv[i], "-faithful")) faithful = 1;
        else if (!strcmp(argv[i], "-collapse")) faithful = 0;
    }
    dist_log = getenv("GENSIM_DIST") != NULL;
    if (!dly) { fprintf(stderr, "usage: %s -d DELAYS.bin [+plusargs ...] [-trace FILE -trace-end PS]\n", argv[0]); return 2; }
    load_delays(dly);
    pool_cap = 1 << 20; pool = malloc(pool_cap * sizeof(ev_t));
    init_state();
    if (trace) {
        trace_f = fopen(trace, "w"); trace_last = malloc(N_SIG); memset(trace_last, VX, N_SIG);
        trace_chg = malloc(4 * N_SIG); trace_mark = calloc(N_SIG, 1);
        if (trace_from == 0) trace_on = 1; else trace_pending = 1;
    }
    if (vcd) {
#if GENSIM_VCD
        // vvp prints this from $dumpfile in dump.v's initial block, before the bench's own time-0 output
        const char *sl = strrchr(vcd, '/');
        vcd_open(vcd, getenv("GENSIM_VCD_SHOWN") ? getenv("GENSIM_VCD_SHOWN") : (sl ? sl + 1 : vcd));
#else
        fprintf(stderr, "-vcd: this binary was built without GENSIM_VCD (generate net_gen.c with GENSIM_VCD=1)\n"); return 2;
#endif
    }
    // ---- time 0, ACTIVE: initial blocks and the constant drivers (vvp propagates them as events at time 0)
    now = 0;
    ram_init();
    dsp_init();
    rm_init();                  // runt_mon.v's initial (its RUNTMON setup line)
    bench_init();               // ps7_bench.v's plusargs initial + its reg initialisers, the main thread (#1), fclk, tb_ps
    for (uint32_t i = 0; i < N_FF; i++) set_sig(ff_out[i], ff_init[i]);      // initial Q = INIT
    rg_t0();                                                                    // registered DSP48E1: registers = 0
    for (uint32_t i = 0; i < N_LAT; i++) set_sig(lat_out[i], lat_init[i]);   // initial q = INIT
    ram_init_outputs();                                                         // initial dq = INIT_A
    for (uint32_t i = 0; i < N_CONST; i++) set_sig(const_sig[i], const_val[i]);
    for (uint32_t i = 0; i < N_LUT; i++) if (L[i].o_r != VX) set_sig(lut_out[i], L[i].o_r);   // +META_INIT
    // a LUT whose mux tree is defined with every pin at x (a constant INIT over the reachable half): vvp's
    // continuous ?: chain has that value at initialisation, so its FID_SAMPLE fires at time 0 (o at t=1)
    for (uint32_t i = 0; i < N_LUT; i++) {
        int n = (lut_flags[i] & LF_O5) ? 5 : 6;
        v4 f = lut_eval(lut_init[i], L[i].cp, n);
        if (f != VX) { L[i].f = f; L[i].sw[0] = 0; samp_wake(i * 4 + 0); }
    }
    // the non-feedback LUTs' f6_0/f6_1 = 1'b0: their samplers see 0 at time 0 (as the ICBUF on a constant does)
    for (uint32_t i = 0; i < N_LUT; i++) if (!(lut_flags[i] & LF_META)) { L[i].sw[1] = L[i].sw[2] = 0; samp_wake(i * 4 + 1); samp_wake(i * 4 + 2); }
#if HAS_MODEL
    model_wait = 1;
    sched(GS_INIT_T, QA, K_MODELI, 0, 0);
#endif
    sched(0, QI, K_T0, 0, 0);
    // ---- the loop
    struct timespec ts0, ts1; clock_gettime(CLOCK_MONOTONIC, &ts0);
    for (;;) {
        // overflow events whose slot is now in the window
        for (int k = 0; k < novf;) {
            if (ovf[k].t - now < WN) {
                // keep FIFO order among the migrated (by seq)
                int best = k;
                for (int j = 0; j < novf; j++) if (ovf[j].t - now < WN && (ovf[j].t < ovf[best].t || (ovf[j].t == ovf[best].t && ovf[j].seq < ovf[best].seq))) best = j;
                ovf_t o = ovf[best]; ovf[best] = ovf[--novf];
                sched_slot(o.t, o.qk, o.code, o.a, o.b);
                k = 0;
            } else k++;
        }
        slot_t *s = &wheel[now & WM];
        if (trace_pending && now >= trace_from) {
            // -trace-from: a snapshot at trace_from of every defined signal (as $dumpvars writes it), then changes
            trace_pending = 0; trace_on = 1; trace_t = now;
            for (uint32_t q = 0; q < N_SIG; q++) { trace_last[q] = val[q]; if (val[q] != VX) fprintf(trace_f, "%llu %s %c\n", (unsigned long long)trace_from, sig_name(q), "01xz"[val[q]]); }
        }
        if (trace_on && now != trace_t) { trace_flush(); trace_t = now; }
#if GENSIM_VCD
        if (vcd_on && now != vcd_t) { vcd_flush(); vcd_t = now; }
#endif
        for (;;) {
            if (!s->act.h) {
                if (s->inact.h) { s->act = s->inact; s->inact.h = s->inact.t = 0; }
                else if (s->nba.h) { s->act = s->nba; s->nba.h = s->nba.t = 0; }
                else break;
            }
            uint32_t e = s->act.h;
            s->act.h = pool[e].next; if (!s->act.h) s->act.t = 0;
            ev_t ev = pool[e];
            pool[e].next = pool_free; pool_free = e;
            n_events++; n_kind[ev.code]++;
            dispatch(&ev);
            if (finished) goto done;
        }
        wbits[(now & WM) >> 6] &= ~(1ULL << (now & 63)); n_steps++;
        // next time: scan the bitmap from now+1 (wrapping), or the overflow minimum
        uint64_t best = ~0ULL;
        {
            uint32_t pos = (uint32_t)((now + 1) & WM);
            for (uint32_t scanned = 0; scanned < WN;) {
                uint32_t w = pos >> 6, b = pos & 63;
                uint64_t m = wbits[w] >> b;
                if (m) { uint32_t off = scanned + __builtin_ctzll(m); best = now + 1 + off; break; }
                scanned += 64 - b; pos = (pos + 64 - b) & WM;
            }
        }
        for (int k = 0; k < novf; k++) if (ovf[k].t < best) best = ovf[k].t;
        if (best == ~0ULL) break;
        if (trace_f && best > trace_end) { if (trace_on) trace_flush(); fclose(trace_f); trace_f = NULL; trace_on = trace_pending = 0; }
        now = best;
    }
done:
    if (trace_f) { if (trace_on) trace_flush(); fclose(trace_f); }
#if GENSIM_VCD
    if (vcd_on) vcd_close();
#endif
    fflush(stdout);
    clock_gettime(CLOCK_MONOTONIC, &ts1);
    fprintf(stderr, "gensim: %llu events, %llu time steps, sim time %llu ps, %.3f s\n", (unsigned long long)n_events,
            (unsigned long long)n_steps, (unsigned long long)now, (ts1.tv_sec - ts0.tv_sec) + 1e-9 * (ts1.tv_nsec - ts0.tv_nsec));
    if (getenv("GENSIM_STATS")) fprintf(stderr, "  dist_normal calls: %llu\n", (unsigned long long)n_dist);
    if (getenv("GENSIM_STATS") && N_DSP) {
        fprintf(stderr, "  DSP part runs: out %llu ma %llu m42 %llu pcin[47:17] %llu pcin[47] %llu; modpath events %llu (delay clipped to 0: %llu, several latest groups: %llu)\n",
                (unsigned long long)n_dsp_kind[0], (unsigned long long)n_dsp_kind[1], (unsigned long long)n_dsp_kind[2], (unsigned long long)n_dsp_kind[3],
                (unsigned long long)n_dsp_kind[4], (unsigned long long)n_dsp_mp, (unsigned long long)n_dsp_clip, (unsigned long long)n_dsp_multi);
        fprintf(stderr, "  DSP latest-wake group counts (A ACIN B C PCIN OPMODE ALUMODE CARRYINSEL CARRYIN CLK D BCIN):");
        for (int g = 0; g < 12; g++) fprintf(stderr, " %llu", (unsigned long long)n_dsp_wg[g]);
        fprintf(stderr, "\n");
    }
    if (getenv("GENSIM_STATS")) for (int k = 0; k < 64; k++) if (n_kind[k]) fprintf(stderr, "  kind %2d: %llu\n", k, (unsigned long long)n_kind[k]);
    return 0;
}
#endif   // GS_MODEL_TU
