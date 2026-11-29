
connect -url tcp:localhost:3121
targets -set -filter {name =~ "xc7z010*"}
fpga -f research/board/toggle/s1/toggle_ro_top.bit
jtag targets -set -filter {name =~ "xc7z010*"}

# LOCK THE PORT, AND THIS IS NOT A PRECAUTION.  hw_server rescans the chain on
# its own schedule, and a rescan that shifts DR while USER1 is selected lands in
# THIS design's shift register and is committed by the same Update-DR -- an
# unrelated background poll writing a random control word.  Bit 5 of a random
# word is clear, so about half of them wipe every counter, and the symptom is a
# clean, plausible, entirely wrong zero.  Measured on ro_top, not theorised.
#
# The lock is taken PER GROUP and released at the end of the group, so the
# longest it is ever held is one group's windows.  A sweep is not one
# transaction; see the module docstring.
jtag lock 600000

set seq [jtag sequence]
set ctrl 0x0

proc u1 {addr} {
    global seq ctrl
    $seq clear
    $seq irshift -state IDLE -integer 6 0x02
    $seq drshift -capture -state IDLE -integer 48 [expr {$addr | $ctrl}]
    return [$seq run -hex]
}

# Both shifts end in IDLE, not PAUSE: Pause-DR does not pass through Update-DR,
# so a scan that parks in PAUSE captures correctly and never commits anything.
proc rd {addr} {
    u1 $addr
    return [u1 $addr]
}

foreach a {8 9 10} {
    puts "CONST 0 $a [rd $a]"
}

# Did the group actually latch?  Without this a wrong group is invisible: the
# counts are all real measurements, of the wrong eight rings.
puts "ECHO 0 [rd 13]"

# Is anything turning?  Asynchronous samples of the eight POST-MUX nodes -- the
# very signals the counters are clocked by.  The value means nothing, the
# variance means everything.
for {set k 0} {$k < 24} {incr k} {
    puts "SAMPLE 0 [rd 12]"
}

for {set rep 0} {$rep < 2} {incr rep} {
    set ctrl [expr {0x0 | 0x20}]
    u1 0                                    ;# clear=1
    set ctrl 0x0
    u1 0                                    ;# clear=0
    set ctrl [expr {0x0 | 0x10}]
    u1 0                                    ;# run=1
    set t0 [clock microseconds]
    puts "POISON 0 $rep [rd 0]"
    after 4000
    set ctrl 0x0
    u1 0                                    ;# run=0
    set t1 [clock microseconds]
    puts "WINDOW 0 $rep [expr {$t1 - $t0}]"
    for {set a 0} {$a < 8} {incr a} {
        puts "COUNT 0 $rep $a [rd $a]"
    }
}
jtag unlock
puts "GROUPDONE 0"
exit
