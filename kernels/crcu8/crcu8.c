//===- crcu8.c - CoreMark core_util.c: crcu8() ---------------------*- C -*-===//
//
// VALIDATION KERNEL (research/data/validation/README.md row 16; research/data/validation/port.md). Held out: no flow
// decision has measured it; ported as written, nothing tuned.
// ORIGINAL: CoreMark (github.com/eembc/coremark 96a71e474305) core_util.c, crcu8() (Copyright 2018 EEMBC, Apache
// License 2.0; original author Shay Gal-on).
// CHANGES (only what bdc/frontend.sh or the bench needs; loop, constants, operators and types as written):
//   1. The return type ee_u16 written on the name's line (the original puts it on the line above;
//      research/tools/suite/oracle*.sh read a definition from one line).
//   2. #include "coremark.h" -> crcu8.h, which has the two typedefs crcu8 uses (ee_u8, ee_u16) as
//      posix/core_portme.h defines them.
//   3. main() is Dynamatic's test form (CALL_KERNEL).
// SHAPE: a counted loop of 8 trips on 8- and 16-bit values: xor of two low bits, a branch on it (crc ^= 0x4002,
// carry), a shift, a second branch (|= 0x8000 / &= 0x7fff). The call is short: its overhead counts.
// INPUT RANGE (the C is defined): any newval (8 bits), any crc (16 bits).
//
//===----------------------------------------------------------------------===//
#include "crcu8.h"
#include "dynamatic/Integration.h"

ee_u16 crcu8(ee_u8 newval, ee_u16 crc)
{
    ee_u8 i = 0, x16 = 0, carry = 0;

    for (i = 0; i < 8; i++)
    {
        x16 = (ee_u8)((newval & 1) ^ ((ee_u8)crc & 1));
        newval >>= 1;

        if (x16 == 1)
        {
            crc ^= 0x4002;
            carry = 1;
        }
        else
            carry = 0;
        crc >>= 1;
        if (carry)
            crc |= 0x8000;
        else
            crc &= 0x7fff;
    }
    return crc;
}

int main(void) {
  ee_u8 newval = 0x5a;
  ee_u16 crc = 0x1234;
  CALL_KERNEL(crcu8, newval, crc);
  return 0;
}
