# mk_fclk_raw.py AUG_RAW_DIR OUT_RAW_DIR HOST_FACTOR [MODE] -- synthetic ro_many_fclk_top raw logs from August's:
# the FCLK0 count of each window = the TRUE window x 100 MHz, where the true window is August's WINDOW line; the
# WINDOW line (the host's) is multiplied by HOST_FACTOR (1.077 = a host clock 7.7 % fast: the window it reports is
# 7.7 % longer than real time). MODE: ok (default), poison (one FCLK read returns the poison), nopsclk (no PSCLK
# line), bypass (IO PLL bypassed), zero (one FCLK count 0).
import pathlib, re, sys
src, dst, hf = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2]), float(sys.argv[3])
mode = sys.argv[4] if len(sys.argv) > 4 else "ok"
dst.mkdir(parents=True, exist_ok=True)
io = 0x0001E000 if mode != "bypass" else 0x0001E010      # FDIV 30 (33.333 MHz x 30 = 1000 MHz)
psclk = f"PSCLK io_pll_ctrl=0x{io:08x} fpga0_clk_ctrl=0x00100a00 pll_status=0x0000003f lvl_shftr_en=0x0000000f"
def word(data, addr, run=0, ovf=0):
    w = (0xA5 << 40) | (ovf << 37) | (run << 36) | (addr << 32) | (data & 0xFFFFFFFF)
    return w.to_bytes(6, "little").hex()
first = True
for f in sorted(src.glob("g*.log")):
    out = []
    lines = f.read_text().splitlines()
    if mode != "nopsclk":
        out.append(psclk)
    win = {}
    for ln in lines:
        m = re.match(r"^WINDOW (\d+) (\d+) (\d+)$", ln)
        if m:
            g, r, us = m.groups()
            win[r] = int(us)
            out.append(f"WINDOW {g} {r} {int(round(int(us) * hf))}")
            continue
        out.append(ln)
        m = re.match(r"^COUNT (\d+) (\d+) 7 [0-9a-fA-F]+$", ln)
        if m:
            g, r = m.groups()
            cnt = win[r] * 100
            if first and mode == "poison":
                out.append(f"FCLK {g} {r} {word(0xFFFFFFFF, 14, run=1)}"); first = False; continue
            if first and mode == "zero":
                out.append(f"FCLK {g} {r} {word(0, 14)}"); first = False; continue
            out.append(f"FCLK {g} {r} {word(cnt, 14)}")
    (dst / f.name).write_text("\n".join(out) + "\n")
print("wrote", len(list(dst.glob("g*.log"))), "logs to", dst, "host factor", hf, "mode", mode)
