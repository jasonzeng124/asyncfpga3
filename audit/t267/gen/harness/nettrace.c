/* nettrace.c -- VPI: every value change of every 1-bit net in tb_ps.dut, in vvp's own order (cbValueChange fires
 * synchronously on each change, so zero-width glitches and the intra-step order are kept).
 * Output (+NETTRACE=file): "I name v" for the value at registration (end of compile, before any event), then
 * "t name v" per change.  Written for the T267 audit of research/data/speed/gen. */
#include <vpi_user.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static FILE *fo;
static char vch(int s) { return s == vpi0 ? '0' : s == vpi1 ? '1' : s == vpiZ ? 'z' : 'x'; }
static PLI_INT32 vc_cb(p_cb_data cb) {
    unsigned long long tt = ((unsigned long long)cb->time->high << 32) | cb->time->low;
    fprintf(fo, "%llu %s %c\n", tt, (char *)cb->user_data, vch(cb->value->value.scalar));
    return 0;
}
static PLI_INT32 end_cb(p_cb_data cb) { if (fo) fflush(fo); return 0; }
static PLI_INT32 eoc_cb(p_cb_data cbd) {
    s_vpi_vlog_info info; const char *fn = NULL;
    vpi_get_vlog_info(&info);
    for (int i = 0; i < info.argc; i++) if (!strncmp(info.argv[i], "+NETTRACE=", 10)) fn = info.argv[i] + 10;
    if (!fn) return 0;
    fo = fopen(fn, "w");
    if (!fo) { perror(fn); return 0; }
    setvbuf(fo, NULL, _IOFBF, 1 << 20);
    vpiHandle top = vpi_handle_by_name("tb_ps.dut", NULL);
    if (!top) { fprintf(stderr, "nettrace: no tb_ps.dut\n"); return 0; }
    vpiHandle it = vpi_iterate(vpiNet, top), h;
    int n = 0;
    while (it && (h = vpi_scan(it))) {
        if (vpi_get(vpiSize, h) != 1) continue;
        char *nm = strdup(vpi_get_str(vpiName, h));
        s_vpi_value v; v.format = vpiScalarVal; vpi_get_value(h, &v);
        fprintf(fo, "I %s %c\n", nm, vch(v.value.scalar));
        static s_vpi_time tm; tm.type = vpiSimTime;
        static s_vpi_value vv; vv.format = vpiScalarVal;
        s_cb_data cb; memset(&cb, 0, sizeof cb);
        cb.reason = cbValueChange; cb.cb_rtn = vc_cb; cb.obj = h; cb.time = &tm; cb.value = &vv; cb.user_data = nm;
        vpi_register_cb(&cb);
        n++;
    }
    fprintf(stderr, "nettrace: %d nets\n", n);
    s_cb_data ce; memset(&ce, 0, sizeof ce); ce.reason = cbEndOfSimulation; ce.cb_rtn = end_cb;
    vpi_register_cb(&ce);
    return 0;
}
static void reg(void) {
    s_cb_data cb; memset(&cb, 0, sizeof cb); cb.reason = cbEndOfCompile; cb.cb_rtn = eoc_cb;
    vpi_register_cb(&cb);
}
void (*vlog_startup_routines[])(void) = { reg, 0 };
