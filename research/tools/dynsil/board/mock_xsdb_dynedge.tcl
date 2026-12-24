# mock_xsdb_dynedge.tcl -- runs research/tools/dynsil/board/xsdb_dynedge.tcl under plain tclsh against a MOCK board (no
# xsdb, no board), for test_dynedge.sh. Stands in for xsdb's commands (connect, targets, rst, stop, state, rrd, memmap,
# fpga, mwr, mrd), for the SLCR (PLL control / status registers, FPGA0/1_CLK_CTRL, lock / unlock) and for
# board_wrap.py's register map: KRST, the GO toggle, ARG0/1, STATUS, RESULT, CYCLES, KSTAT, KARG0/1, FWIN / FCTL /
# FCOUNT, META, MAGIC. The "kernel" computes collatz itself (32-bit signed, as the C: n >> 1 or 3n + 1 until n == 1;
# cycles = steps + 2, the estimator's law) -- NOT from the vector file -- at the FCLK1 frequency the SLCR says.
#   tclsh mock_xsdb_dynedge.tcl <xsdb_dynedge.tcl> <its args...>
# env: MOCK_IO_PLL / MOCK_ARM_PLL / MOCK_DDR_PLL (hex CTRL words; default 0x0001E008 / 0x00028008 / 0x00020008: FDIV
#      30 / 40 / 32), MOCK_PLL_STATUS (default 0x3F), MOCK_FAIL_MHZ (at or above: calls with an odd argument return
#      steps + 1), MOCK_HANG_MHZ (at or above: no call finishes), MOCK_FSCALE (FCOUNT x this; default 1),
#      MOCK_MAGIC (default 0xDB0A0001), MOCK_LOG (every PL / SLCR write as "W addr data").
proc envor {n d} { if {[info exists ::env($n)] && $::env($n) ne ""} { return $::env($n) }; return $d }
set script [lindex $argv 0]
set argv [lrange $argv 1 end]
set argc [llength $argv]
set ::LOG [open [envor MOCK_LOG /dev/null] w]
array set ::S [list 0xF8000100 [envor MOCK_ARM_PLL 0x00028008] 0xF8000104 [envor MOCK_DDR_PLL 0x00020008] \
    0xF8000108 [envor MOCK_IO_PLL 0x0001E008] 0xF800010C [envor MOCK_PLL_STATUS 0x3F] \
    0xF8000170 0x00101800 0xF8000180 0x00101800]
set ::FAIL [envor MOCK_FAIL_MHZ 1e9]; set ::HANG [envor MOCK_HANG_MHZ 1e9]; set ::FSCALE [envor MOCK_FSCALE 1.0]
set ::MAGICV [envor MOCK_MAGIC 0xDB0A0001]
set ::KRST 1; set ::GO 0; set ::ARG0 0; set ::ARG1 0; set ::DONE 0; set ::RES 0; set ::CYC 0; set ::KARG0 0; set ::KARG1 0
set ::FWINV 1048576; set ::FCOUNT 0; set ::FDONE 0; set ::LOCKED 1
proc connect {args} {}
proc targets {args} { return "1 APU\n2 ARM Cortex-A9 MPCore #0 (Stopped)\n3 xc7z010" }
proc rst {args} {}
proc stop {args} {}
proc state {} { return "Stopped (Mock)" }
proc rrd {args} { return "pc 00000100" }
proc memmap {args} {}
proc fpga {args} {}
proc pll_mhz {v} { if {$v & 0x10} { return 33.333333 }; return [expr {33.333333 * (($v >> 12) & 0x7F)}] }
proc fclk_mhz {ctrl} {
    set src [expr {($ctrl >> 4) & 3}]
    if {$src == 2} { set p 0xF8000100 } elseif {$src == 3} { set p 0xF8000104 } else { set p 0xF8000108 }
    set d0 [expr {($ctrl >> 8) & 0x3F}]; set d1 [expr {($ctrl >> 20) & 0x3F}]
    if {$d0 == 0} { set d0 1 }; if {$d1 == 0} { set d1 1 }
    return [expr {[pll_mhz $::S($p)] / ($d0 * $d1)}]
}
proc collatz {n} {
    set s 0
    while {$n != 1 && $s < 100000} {
        if {($n & 1) == 0} { set n [expr {$n >> 1}] } else { set n [expr {3 * $n + 1}] }
        set n [expr {(($n + 0x80000000) & 0xFFFFFFFF) - 0x80000000}]
        incr s
    }
    return $s
}
proc mwr {args} {
    set a [expr {[lindex $args end-1]}]; set v [expr {[lindex $args end] & 0xFFFFFFFF}]
    puts $::LOG [format "W %08x %08x" $a $v]
    if {$a == 0xF8000008} { set ::LOCKED 0; return }
    if {$a == 0xF8000004} { set ::LOCKED 1; return }
    if {$a >= 0xF8000000 && $a < 0xF8001000} {
        if {!$::LOCKED || $a == 0xF8000900 || $a == 0xF8000240} { set ::S([format 0x%08X $a]) $v }
        return
    }
    if {$a < 0x40000000 || $a >= 0x40001000} { return }
    switch -- [expr {$a - 0x40000000}] {
        0  { set ::KRST [expr {$v & 1}]; if {$::KRST} { set ::DONE 0 } }
        4  {
            set ::GO [expr {!$::GO}]
            if {$::KRST} { return }
            set f [fclk_mhz $::S(0xF8000180)]
            set ::KARG0 $::ARG0; set ::KARG1 $::ARG1
            if {$f >= $::HANG} { return }
            set n [expr {(($::ARG0 + 0x80000000) & 0xFFFFFFFF) - 0x80000000}]
            set s [collatz $n]
            if {$f >= $::FAIL && ($n & 1)} { incr s }
            set ::RES [expr {$s & 0xFFFFFFFF}]; set ::CYC [expr {$s + 2}]
            set ::DONE [expr {!$::DONE}]
        }
        8  { set ::ARG0 $v }
        12 { set ::ARG1 $v }
        44 { set ::FWINV $v }
        48 {
            set f1 [fclk_mhz $::S(0xF8000180)]; set f0 [fclk_mhz $::S(0xF8000170)]
            set ::FCOUNT [expr {int(round($::FWINV * $f1 / $f0 * $::FSCALE)) & 0xFFFFFF}]; set ::FDONE 1
        }
    }
}
proc mrd {args} {
    set a [expr {[lindex $args end]}]
    if {$a >= 0xF8000000 && $a < 0xF8001000} {
        set k [format 0x%08X $a]
        return [expr {[info exists ::S($k)] ? $::S($k) : 0}]
    }
    switch -- [expr {$a - 0x40000000}] {
        0  { return $::KRST }
        4  { return $::GO }
        8  { return $::ARG0 }
        12 { return $::ARG1 }
        16 { return [expr {$::DONE | ($::GO << 1) | ($::KRST << 2) | ($::FDONE << 4)}] }
        20 { return $::RES }
        24 { return 0 }
        28 { return $::CYC }
        32 { return [expr {$::DONE}] }
        36 { return $::KARG0 }
        40 { return $::KARG1 }
        44 { return $::FWINV }
        48 { return [expr {$::FDONE << 1}] }
        52 { return $::FCOUNT }
        56 { return 0x000120B0 }
        60 { return $::MAGICV }
    }
    return 0xD5D5D5D5
}
source $script
